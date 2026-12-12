// ==============================================================================
// File: dsp_sequencer.v
// Project: SE-ASIC-001 Speech-Enhancement ASIC / Boolean FPGA
// Standard: Verilog-2001
// Description: Master Sequencer executing Full 3-Level LeGall 5/3 Lifting
//              Forward DWT (D1, D2, D3, A3), Multiband Thresholding (112 detail
//              coefficients with protected A3 band), and 3-Level Inverse DWT
//              in 609 core clock cycles (<= 800 spec limit, <= 960 hard limit).
//              Features:
//                - 9-state One-Hot FSM with illegal-state recovery (Sec 6.7)
//                - 2-cycle/pair overlapped Predict+Update pipeline (Sec 6.4)
//                - 960-cycle burst_overrun watchdog (Sec 6.7)
//                - Optional FPGA-only Autonomous Noise Tracker (ENABLE_AUTO_TRACK)
// ==============================================================================

`timescale 1ns/1ps
`include "dsp_params.vh"

module dsp_sequencer #(
    parameter ADDR_WIDTH        = `ADDR_WIDTH,     // 7 -> 128 words
    parameter DATA_WIDTH        = `DATAPATH_WIDTH, // 19 bits
    parameter ENABLE_AUTO_TRACK = 1                // 1: Boolean FPGA mode, 0: ASIC Rev 1.1
)(
    input  wire                         clk,
    input  wire                         rst_n,

    // Audio Frame Events
    input  wire                         frame_full,   // Pulse at sample 127 @ tick 17
    input  wire                         bypass_mode,  // 1: Skip burst, preserve latency

    // Threshold Configuration (latched per frame in top / synchronizer)
    input  wire [2:0]                   thr_sel,
    input  wire                         soft_hard,
    input  wire                         comfort_floor_en,

    // Optional Autonomous Noise Tracker (FPGA SW[6])
    input  wire                         auto_track_en,
    output wire                         vad_speech_active,
    output wire [11:0]                  auto_lambda_d1,
    output wire [11:0]                  auto_lambda_d2,
    output wire [11:0]                  auto_lambda_d3,
    output wire [11:0]                  noise_floor_d1,

    // Frame Buffer Interface (Registered read, single write port)
    output reg                          buf_we,
    output reg  [ADDR_WIDTH-1:0]        buf_wr_addr,
    output reg  signed [DATA_WIDTH-1:0] buf_wr_data,

    output reg  [ADDR_WIDTH-1:0]        buf_rd_addr,
    input  wire signed [DATA_WIDTH-1:0] buf_rd_data,

    // Status / Completion / Watchdog
    output wire                         burst_active,
    output reg                          frame_done,
    output reg                          burst_overrun,
    output reg  [11:0]                  cycle_count
);

    // --------------------------------------------------------------------------
    // 1. 9-State One-Hot FSM Encoding (Spec Section 6.7)
    // --------------------------------------------------------------------------
    localparam [8:0]
        ST_IDLE      = 9'b000000001,
        ST_CAPTURE   = 9'b000000010,
        ST_FWD_L1    = 9'b000000100,
        ST_FWD_L2    = 9'b000001000,
        ST_FWD_L3    = 9'b000010000,
        ST_THRESHOLD = 9'b000100000,
        ST_INV_L3    = 9'b001000000,
        ST_INV_L2    = 9'b010000000,
        ST_INV_L1    = 9'b100000000;

    reg [8:0] state;
    reg [7:0] cyc; // Per-phase cycle counter (max 135)

    // --------------------------------------------------------------------------
    // 2. Dual-Engine 2-Stage Pipelined Lifting ALU
    // --------------------------------------------------------------------------
    reg                         is_inverse;
    reg                         pred_en;
    reg  signed [DATA_WIDTH-1:0] pred_target;
    reg  signed [DATA_WIDTH-1:0] pred_ref0;
    reg  signed [DATA_WIDTH-1:0] pred_ref1;
    wire signed [DATA_WIDTH-1:0] pred_out;

    reg                         upd_en;
    reg  signed [DATA_WIDTH-1:0] upd_target;
    reg  signed [DATA_WIDTH-1:0] upd_ref0;
    reg  signed [DATA_WIDTH-1:0] upd_ref1;
    wire signed [DATA_WIDTH-1:0] upd_out;

    lifting_alu #(
        .DATA_WIDTH(DATA_WIDTH)
    ) u_lifting_alu (
        .clk         (clk),
        .rst_n       (rst_n),
        .is_inverse  (is_inverse),
        .pred_en     (pred_en),
        .pred_target (pred_target),
        .pred_ref0   (pred_ref0),
        .pred_ref1   (pred_ref1),
        .pred_out    (pred_out),
        .upd_en      (upd_en),
        .upd_target  (upd_target),
        .upd_ref0    (upd_ref0),
        .upd_ref1    (upd_ref1),
        .upd_out     (upd_out)
    );

    // --------------------------------------------------------------------------
    // 3. Phase Parameters (N_pairs, Stride, End Cycle)
    // --------------------------------------------------------------------------
    wire is_fwd = (state == ST_FWD_L1) || (state == ST_FWD_L2) || (state == ST_FWD_L3);
    wire is_inv = (state == ST_INV_L3) || (state == ST_INV_L2) || (state == ST_INV_L1);

    localparam [6:0] N_L1 = (`FRAME_LENGTH >> 1);
    localparam [6:0] N_L2 = (`FRAME_LENGTH >> 2);
    localparam [6:0] N_L3 = (`FRAME_LENGTH >> 3);

    reg [2:0] stride;    // 1, 2, or 4
    reg [6:0] n_pairs;   // 32, 16, or 8 (for FRAME_LENGTH=64)
    reg [7:0] last_cyc;  // Forward: 2*N + 6 | Inverse: 2*N + 7

    always @(*) begin
        case (state)
            ST_FWD_L1: begin stride = 3'd1; n_pairs = N_L1; last_cyc = {N_L1, 1'b0} + 8'd6; end
            ST_FWD_L2: begin stride = 3'd2; n_pairs = N_L2; last_cyc = {N_L2, 1'b0} + 8'd6; end
            ST_FWD_L3: begin stride = 3'd4; n_pairs = N_L3; last_cyc = {N_L3, 1'b0} + 8'd6; end
            ST_INV_L3: begin stride = 3'd4; n_pairs = N_L3; last_cyc = {N_L3, 1'b0} + 8'd7; end
            ST_INV_L2: begin stride = 3'd2; n_pairs = N_L2; last_cyc = {N_L2, 1'b0} + 8'd7; end
            ST_INV_L1: begin stride = 3'd1; n_pairs = N_L1; last_cyc = {N_L1, 1'b0} + 8'd7; end
            default:   begin stride = 3'd1; n_pairs = N_L1; last_cyc = {N_L1, 1'b0} + 8'd6; end
        endcase
    end

    // Read address helper: next_rd_idx = cyc + 1 (valid for cyc <= 2*n_pairs - 2)
    wire [7:0] next_rd_idx     = cyc + 8'd1;
    wire [7:0] last_rd_cyc     = {n_pairs, 1'b0} - 8'd2; // 2*N - 2

    // Strided address helper (stride is 1, 2, or 4 -> pure bit-shift)
    function [ADDR_WIDTH-1:0] mul_stride;
        input [ADDR_WIDTH-1:0] idx;
        input [2:0] st;
        begin
            case (st)
                3'd1:    mul_stride = idx;
                3'd2:    mul_stride = {idx[ADDR_WIDTH-2:0], 1'b0};
                default: mul_stride = {idx[ADDR_WIDTH-3:0], 2'b00};
            endcase
        end
    endfunction

    // --------------------------------------------------------------------------
    // 4. Sliding-Window & Pipeline Tracking Registers
    // --------------------------------------------------------------------------
    reg signed [DATA_WIDTH-1:0] x_e0;
    reg signed [DATA_WIDTH-1:0] x_e_save;
    reg signed [DATA_WIDTH-1:0] x_odd;
    reg signed [DATA_WIDTH-1:0] d_prev;
    reg signed [DATA_WIDTH-1:0] hold_reg;
    reg signed [DATA_WIDTH-1:0] hold_reg_even;
    reg signed [DATA_WIDTH-1:0] s_reg;
    reg signed [DATA_WIDTH-1:0] d_pipe0;
    reg signed [DATA_WIDTH-1:0] d_pipe1;

    // Write pair indices derived from cyc
    // Forward:
    //   d[n] written at odd cyc >= 5:  n = (cyc - 5) >> 1
    //   s[n] written at even cyc >= 8: n = (cyc - 8) >> 1
    wire [6:0] fwd_d_wr_idx = {cyc[7:1] - 7'd2, 1'b1};       // 2*((cyc-5)/2) + 1
    wire [6:0] fwd_s_wr_idx = {cyc[7:1] - 7'd4, 1'b0};       // 2*((cyc-8)/2)

    // Inverse:
    //   x[2n]   written at even cyc >= 4: n = (cyc - 4) >> 1
    //   x[2n+1] written at odd  cyc >= 9: n = (cyc - 9) >> 1
    wire [6:0] inv_e_wr_idx = {cyc[7:1] - 7'd2, 1'b0};       // 2*((cyc-4)/2)
    wire [6:0] inv_o_wr_idx = {cyc[7:1] - 7'd4, 1'b1};       // 2*((cyc-9)/2) + 1

    // --------------------------------------------------------------------------
    // 5. Threshold Unit (3-Stage Pipeline for 16.384 MHz / SCL 0.8um Timing)
    // --------------------------------------------------------------------------
    // Coefficient address and band map for idx = 0..TOTAL_DETAIL_COEFFS-1
    function [ADDR_WIDTH-1:0] thr_addr_map;
        input [ADDR_WIDTH-1:0] idx;
        begin
            if (`FRAME_LENGTH == 16) begin
                if (!idx[3])
                    thr_addr_map = {idx[2:0], 1'b1};       // D1: 0..7 -> 1,3,..,15
                else if (!idx[2])
                    thr_addr_map = {idx[1:0], 2'b10};      // D2: 8..11 -> 2,6,10,14
                else
                    thr_addr_map = {idx[0], 3'b100};       // D3: 12..13 -> 4,12
            end else if (`FRAME_LENGTH == 32) begin
                if (!idx[4])
                    thr_addr_map = {idx[3:0], 1'b1};       // D1: 0..15 -> 1,3,..,31
                else if (!idx[3])
                    thr_addr_map = {idx[2:0], 2'b10};      // D2: 16..23 -> 2,6,..,30
                else
                    thr_addr_map = {idx[1:0], 3'b100};     // D3: 24..27 -> 4,12,20,28
            end else if (`FRAME_LENGTH == 64) begin
                if (!idx[5])
                    thr_addr_map = {idx[4:0], 1'b1};       // D1: 0..31 -> 1,3,..,63
                else if (!idx[4])
                    thr_addr_map = {idx[3:0], 2'b10};      // D2: 32..47 -> 2,6,..,62
                else
                    thr_addr_map = {idx[2:0], 3'b100};     // D3: 48..55 -> 4,12,..,60
            end else begin
                if (!idx[6])
                    thr_addr_map = {idx[5:0], 1'b1};       // D1: 0..63 -> 1,3,..,127
                else if (!idx[5])
                    thr_addr_map = {idx[4:0], 2'b10};      // D2: 64..95 -> 2,6,..,126
                else
                    thr_addr_map = {idx[3:0], 3'b100};     // D3: 96..111 -> 4,12,..,124
            end
        end
    endfunction

    function [1:0] thr_band_map;
        input [ADDR_WIDTH-1:0] idx;
        begin
            if (`FRAME_LENGTH == 16) begin
                if (!idx[3])      thr_band_map = `BAND_D1;
                else if (!idx[2]) thr_band_map = `BAND_D2;
                else              thr_band_map = `BAND_D3;
            end else if (`FRAME_LENGTH == 32) begin
                if (!idx[4])      thr_band_map = `BAND_D1;
                else if (!idx[3]) thr_band_map = `BAND_D2;
                else              thr_band_map = `BAND_D3;
            end else if (`FRAME_LENGTH == 64) begin
                if (!idx[5])      thr_band_map = `BAND_D1;
                else if (!idx[4]) thr_band_map = `BAND_D2;
                else              thr_band_map = `BAND_D3;
            end else begin
                if (!idx[6])      thr_band_map = `BAND_D1;
                else if (!idx[5]) thr_band_map = `BAND_D2;
                else              thr_band_map = `BAND_D3;
            end
        end
    endfunction

    wire                  thr_valid_in = (state == ST_THRESHOLD) && (cyc >= 8'd2) && (cyc <= (`TOTAL_DETAIL_COEFFS + 8'd1));
    wire [ADDR_WIDTH-1:0] thr_in_idx   = (cyc >= 8'd2) ? (cyc[ADDR_WIDTH-1:0] - {{(ADDR_WIDTH-2){1'b0}}, 2'd2}) : {ADDR_WIDTH{1'b0}};
    wire [1:0]            thr_band_sel = thr_band_map(thr_in_idx);
    wire                  thr_valid_out;
    wire signed [DATA_WIDTH-1:0] thr_coeff_out;

    // 1-stage address delay matching threshold_unit PIPELINED=0 (1 cycle)
    reg [ADDR_WIDTH-1:0] thr_wr_addr_p1;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            thr_wr_addr_p1 <= {ADDR_WIDTH{1'b0}};
        end else begin
            thr_wr_addr_p1 <= thr_addr_map(thr_in_idx);
        end
    end

    threshold_unit #(
        .DATA_WIDTH(DATA_WIDTH),
        .PIPELINED (0)
    ) u_threshold_unit (
        .clk              (clk),
        .rst_n            (rst_n),
        .thr_sel          (thr_sel),
        .soft_hard        (soft_hard),
        .comfort_floor_en (comfort_floor_en),
        .auto_track_en    ((ENABLE_AUTO_TRACK != 0) ? auto_track_en : 1'b0),
        .auto_lambda_d1   (auto_lambda_d1),
        .auto_lambda_d2   (auto_lambda_d2),
        .auto_lambda_d3   (auto_lambda_d3),
        .valid_in         (thr_valid_in),
        .band_sel         (thr_band_sel),
        .coeff_in         (buf_rd_data),
        .valid_out        (thr_valid_out),
        .coeff_out        (thr_coeff_out)
    );

    // --------------------------------------------------------------------------
    // 6. Optional FPGA-Only Autonomous Noise Tracker (Deferred in ASIC Rev 1.1)
    // --------------------------------------------------------------------------
    // Taps registered buf_we outputs:
    //   - d writes occur on even cycle write-backs -> visible on buf_we at even cyc >= 6
    //   - A3 s writes in ST_FWD_L3 occur on odd cycle write-backs -> visible at odd cyc >= 9
    //     and final s[15] is visible on buf_we at ST_THRESHOLD cyc == 0!
    reg       nt_wr_is_d;
    reg [1:0] nt_wr_band;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            nt_wr_is_d <= 1'b0;
            nt_wr_band <= `BAND_D1;
        end else begin
            nt_wr_is_d <= 1'b0;
            if (is_fwd) begin
                if (cyc[0] && (cyc >= 8'd5) && (cyc <= ({n_pairs, 1'b0} + 8'd3))) begin
                    nt_wr_is_d <= 1'b1;
                    nt_wr_band <= (state == ST_FWD_L1) ? `BAND_D1 :
                                  (state == ST_FWD_L2) ? `BAND_D2 : `BAND_D3;
                end else if ((state == ST_FWD_L3) &&
                             ((!cyc[0] && (cyc >= 8'd8)) || (cyc == ({N_L3, 1'b0} + 8'd6)))) begin
                    nt_wr_is_d <= 1'b1;
                    nt_wr_band <= `BAND_A3;
                end
            end
        end
    end

    generate
        if (ENABLE_AUTO_TRACK) begin : gen_noise_tracker
            wire nt_sample_valid = buf_we && nt_wr_is_d;
            // Pulsed at ST_THRESHOLD cyc == 1 (1 cycle AFTER s[15] is accumulated!)
            wire nt_calc_strobe  = (state == ST_THRESHOLD) && (cyc == 8'd1);

            noise_tracker #(
                .DATA_WIDTH(DATA_WIDTH)
            ) u_noise_tracker (
                .clk               (clk),
                .rst_n             (rst_n),
                .enable            (auto_track_en),
                .fwd_sample_valid  (nt_sample_valid),
                .fwd_band          (nt_wr_band),
                .fwd_sample_data   (buf_wr_data),
                .frame_calc_strobe (nt_calc_strobe),
                .auto_lambda_d1    (auto_lambda_d1),
                .auto_lambda_d2    (auto_lambda_d2),
                .auto_lambda_d3    (auto_lambda_d3),
                .vad_speech_active (vad_speech_active),
                .noise_floor_d1    (noise_floor_d1),
                .noise_floor_d2    (),
                .noise_floor_d3    ()
            );
        end else begin : gen_no_noise_tracker
            assign auto_lambda_d1    = 12'd0;
            assign auto_lambda_d2    = 12'd0;
            assign auto_lambda_d3    = 12'd0;
            assign vad_speech_active = 1'b0;
            assign noise_floor_d1    = 12'd0;
        end
    endgenerate

    // --------------------------------------------------------------------------
    // 7. Burst Status & Watchdog (Sec 6.7: 960-cycle hard limit)
    // --------------------------------------------------------------------------
    assign burst_active = (state != ST_IDLE) && (state != ST_CAPTURE);

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            cycle_count <= 12'd0;
        end else if (!burst_active) begin
            cycle_count <= 12'd0;
        end else begin
            cycle_count <= cycle_count + 12'd1;
        end
    end

    // --------------------------------------------------------------------------
    // 8. Combinational ALU Control Drive (Registered inside lifting_alu)
    // --------------------------------------------------------------------------
    always @(*) begin
        is_inverse  = is_inv;
        pred_en     = 1'b0;
        pred_target = {DATA_WIDTH{1'b0}};
        pred_ref0   = {DATA_WIDTH{1'b0}};
        pred_ref1   = {DATA_WIDTH{1'b0}};
        upd_en      = 1'b0;
        upd_target  = {DATA_WIDTH{1'b0}};
        upd_ref0    = {DATA_WIDTH{1'b0}};
        upd_ref1    = {DATA_WIDTH{1'b0}};

        if (is_fwd) begin
            // Predict P1 runs on odd cycles: cyc = 3, 5, ..., 2*N + 1
            if (cyc[0] && (cyc >= 8'd3) && (cyc <= ({n_pairs, 1'b0} + 8'd1))) begin
                pred_en     = 1'b1;
                pred_target = x_odd;
                pred_ref0   = x_e0;
                // Boundary reflection: x[M] = x[M-2] = x_e0 on last pair (cyc == 2*N+1)
                pred_ref1   = (cyc == ({n_pairs, 1'b0} + 8'd1)) ? x_e0 : buf_rd_data;
            end

            // Update U1 runs on odd cycles: cyc = 5, 7, ..., 2*N + 3
            if (cyc[0] && (cyc >= 8'd5) && (cyc <= ({n_pairs, 1'b0} + 8'd3))) begin
                upd_en     = 1'b1;
                upd_target = x_e_save;
                // Boundary reflection: d[-1] = d[0] on first pair (cyc == 5)
                upd_ref0   = (cyc == 8'd5) ? pred_out : d_prev;
                upd_ref1   = pred_out;
            end
        end else if (is_inv) begin
            // Update U1 runs on even cycles: cyc = 2, 4, ..., 2*N
            if (!cyc[0] && (cyc >= 8'd2) && (cyc <= {n_pairs, 1'b0})) begin
                upd_en     = 1'b1;
                upd_target = s_reg;
                // Boundary reflection: d[-1] = d[0] on first pair (cyc == 2)
                upd_ref0   = (cyc == 8'd2) ? buf_rd_data : d_prev;
                upd_ref1   = buf_rd_data;
            end

            // Predict P1 runs on even cycles: cyc = 6, 8, ..., 2*N + 4
            if (!cyc[0] && (cyc >= 8'd6) && (cyc <= ({n_pairs, 1'b0} + 8'd4))) begin
                pred_en     = 1'b1;
                pred_target = d_pipe1;
                pred_ref0   = hold_reg_even;
                // Boundary reflection: x[M] = x[M-2] = hold_reg_even on last pair (cyc == 2*N+4)
                pred_ref1   = (cyc == ({n_pairs, 1'b0} + 8'd4)) ? hold_reg_even : upd_out;
            end
        end
    end

    // --------------------------------------------------------------------------
    // 9. Master FSM Sequencer
    // --------------------------------------------------------------------------
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state         <= ST_IDLE;
            cyc           <= 8'd0;
            buf_we        <= 1'b0;
            buf_wr_addr   <= {ADDR_WIDTH{1'b0}};
            buf_wr_data   <= {DATA_WIDTH{1'b0}};
            buf_rd_addr   <= {ADDR_WIDTH{1'b0}};
            frame_done    <= 1'b0;
            burst_overrun <= 1'b0;
            x_e0          <= {DATA_WIDTH{1'b0}};
            x_e_save      <= {DATA_WIDTH{1'b0}};
            x_odd         <= {DATA_WIDTH{1'b0}};
            d_prev        <= {DATA_WIDTH{1'b0}};
            hold_reg      <= {DATA_WIDTH{1'b0}};
            hold_reg_even <= {DATA_WIDTH{1'b0}};
            s_reg         <= {DATA_WIDTH{1'b0}};
            d_pipe0       <= {DATA_WIDTH{1'b0}};
            d_pipe1       <= {DATA_WIDTH{1'b0}};
        end else begin
            buf_we        <= 1'b0;
            frame_done    <= 1'b0;
            burst_overrun <= 1'b0;

            // Watchdog check: force safe return to ST_CAPTURE if burst > 960 cycles
            if (burst_active && (cycle_count >= `BURST_HARD_LIMIT)) begin
                state         <= ST_CAPTURE;
                cyc           <= 8'd0;
                burst_overrun <= 1'b1;
            end else begin
                case (state)
                    ST_IDLE: begin
                        state <= ST_CAPTURE;
                        cyc   <= 8'd0;
                    end

                    ST_CAPTURE: begin
                        cyc <= 8'd0;
                        if (frame_full) begin
                            if (bypass_mode) begin
                                // Sec 6.7: In BYPASS, CAPTURE -> CAPTURE directly
                                state      <= ST_CAPTURE;
                                frame_done <= 1'b1;
                            end else begin
                                state       <= ST_FWD_L1;
                                buf_rd_addr <= 7'd0; // Pre-request x[0]
                            end
                        end
                    end

                    // ==========================================================
                    // Forward Lifting Phases (2 cycles per pair + pipeline fill)
                    // ==========================================================
                    ST_FWD_L1, ST_FWD_L2, ST_FWD_L3: begin
                        cyc <= cyc + 8'd1;

                        // Read addressing: request 1..2N-1 during cyc 0..2N-2
                        if (cyc <= last_rd_cyc) begin
                            buf_rd_addr <= mul_stride(next_rd_idx[ADDR_WIDTH-1:0], stride);
                        end

                        // Capture read data into sliding window
                        if (cyc == 8'd1) begin
                            x_e0 <= buf_rd_data;
                        end else if (!cyc[0] && (cyc >= 8'd2) && (cyc <= {n_pairs, 1'b0})) begin
                            x_odd <= buf_rd_data;
                        end else if (cyc[0] && (cyc >= 8'd3) && (cyc <= ({n_pairs, 1'b0} + 8'd1))) begin
                            x_e_save <= x_e0;
                            if (cyc <= ({n_pairs, 1'b0} - 8'd1)) begin
                                x_e0 <= buf_rd_data;
                            end
                        end

                        // Latch d_prev & hold_reg (for s[n])
                        if (cyc[0] && (cyc >= 8'd5) && (cyc <= ({n_pairs, 1'b0} + 8'd3))) begin
                            d_prev <= pred_out;
                            if (cyc >= 8'd7) begin
                                hold_reg <= upd_out;
                            end
                        end
                        if (cyc == ({n_pairs, 1'b0} + 8'd5)) begin
                            hold_reg <= upd_out; // Final s[N-1]
                        end

                        // Single Write Port Scheduling:
                        //   Odd cycles >= 5 (up to 2N+3): write d[n]
                        //   Even cycles >= 8 (up to 2N+6): write s[n]
                        if (cyc[0] && (cyc >= 8'd5) && (cyc <= ({n_pairs, 1'b0} + 8'd3))) begin
                            buf_we      <= 1'b1;
                            buf_wr_addr <= mul_stride(fwd_d_wr_idx, stride);
                            buf_wr_data <= pred_out;
                        end else if (!cyc[0] && (cyc >= 8'd8) && (cyc <= last_cyc)) begin
                            buf_we      <= 1'b1;
                            buf_wr_addr <= mul_stride(fwd_s_wr_idx, stride);
                            buf_wr_data <= hold_reg;
                        end

                        // Phase Transition
                        if (cyc == last_cyc) begin
                            cyc <= 8'd0;
                            case (state)
                                ST_FWD_L1: begin
                                    state       <= ST_FWD_L2;
                                    buf_rd_addr <= 7'd0;
                                end
                                ST_FWD_L2: begin
                                    state       <= ST_FWD_L3;
                                    buf_rd_addr <= 7'd0;
                                end
                                default: begin
                                    state       <= ST_THRESHOLD;
                                    buf_rd_addr <= 7'd1; // Pre-request D1[0]
                                end
                            endcase
                        end
                    end

                    // ==========================================================
                    // Streaming Multiband Thresholding (112 coeffs, 117 cycles)
                    // cyc 0: NT accumulates final A3[15], read req D1[0]
                    // cyc 1: NT updates nf_d1/2/3 & auto_lambda, read req D1[1]
                    // cyc 2..113: Feed 112 coeffs into 3-stage threshold_unit
                    // cyc 5..116: Write back 112 thresholded coeffs
                    // ==========================================================
                    ST_THRESHOLD: begin
                        cyc <= cyc + 8'd1;

                        if (cyc <= (`TOTAL_DETAIL_COEFFS - 8'd1)) begin
                            buf_rd_addr <= thr_addr_map(cyc[ADDR_WIDTH-1:0]);
                        end

                        if (thr_valid_out) begin
                            buf_we      <= 1'b1;
                            buf_wr_addr <= thr_wr_addr_p1;
                            buf_wr_data <= thr_coeff_out;
                        end

                        if (cyc == (`TOTAL_DETAIL_COEFFS + 8'd2)) begin
                            cyc         <= 8'd0;
                            state       <= ST_INV_L3;
                            buf_rd_addr <= {ADDR_WIDTH{1'b0}}; // Pre-request s3[0]
                        end
                    end

                    // ==========================================================
                    // Inverse Lifting Phases (2 cycles per pair + pipeline fill)
                    // ==========================================================
                    ST_INV_L3, ST_INV_L2, ST_INV_L1: begin
                        cyc <= cyc + 8'd1;

                        // Read addressing: request 1..2N-1 during cyc 0..2N-2
                        if (cyc <= last_rd_cyc) begin
                            buf_rd_addr <= mul_stride(next_rd_idx[ADDR_WIDTH-1:0], stride);
                        end

                        // Capture s[n] on odd cycles (1..2N-1)
                        if (cyc[0] && (cyc >= 8'd1) && (cyc <= ({n_pairs, 1'b0} - 8'd1))) begin
                            s_reg <= buf_rd_data;
                        end

                        // Capture d[n] on even cycles (2..2N) and advance d_pipe
                        if (!cyc[0] && (cyc >= 8'd2) && (cyc <= {n_pairs, 1'b0})) begin
                            d_prev  <= buf_rd_data;
                            d_pipe0 <= buf_rd_data;
                            d_pipe1 <= d_pipe0;
                        end else if (cyc == ({n_pairs, 1'b0} + 8'd2)) begin
                            d_pipe1 <= d_pipe0; // Push final d[N-1] for last Predict
                        end

                        // Capture x[2n] sliding window & hold_reg (for x[2n+1])
                        if (!cyc[0] && (cyc >= 8'd4) && (cyc <= ({n_pairs, 1'b0} + 8'd2))) begin
                            hold_reg_even <= upd_out;
                        end
                        if (!cyc[0] && (cyc >= 8'd8) && (cyc <= ({n_pairs, 1'b0} + 8'd6))) begin
                            hold_reg <= pred_out;
                        end

                        // Single Write Port Scheduling:
                        //   Even cycles >= 4 (up to 2N+2): write x[2n]
                        //   Odd  cycles >= 9 (up to 2N+7): write x[2n+1]
                        if (!cyc[0] && (cyc >= 8'd4) && (cyc <= ({n_pairs, 1'b0} + 8'd2))) begin
                            buf_we      <= 1'b1;
                            buf_wr_addr <= mul_stride(inv_e_wr_idx, stride);
                            buf_wr_data <= upd_out;
                        end else if (cyc[0] && (cyc >= 8'd9) && (cyc <= last_cyc)) begin
                            buf_we      <= 1'b1;
                            buf_wr_addr <= mul_stride(inv_o_wr_idx, stride);
                            buf_wr_data <= hold_reg;
                        end

                        // Phase Transition
                        // Note: In ST_INV_L1, wait 1 extra cycle (cyc == last_cyc + 1 = 136)
                        // so registered buf_we for x[127] commits while burst_active == 1.
                        if ((state != ST_INV_L1) && (cyc == last_cyc)) begin
                            cyc <= 8'd0;
                            if (state == ST_INV_L3) begin
                                state       <= ST_INV_L2;
                                buf_rd_addr <= 7'd0;
                            end else begin
                                state       <= ST_INV_L1;
                                buf_rd_addr <= 7'd0;
                            end
                        end else if ((state == ST_INV_L1) && (cyc == (last_cyc + 8'd1))) begin
                            cyc        <= 8'd0;
                            state      <= ST_CAPTURE;
                            frame_done <= 1'b1;
                        end
                    end

                    // Illegal-state recovery (Sec 6.7)
                    default: begin
                        state <= ST_IDLE;
                        cyc   <= 8'd0;
                    end
                endcase
            end
        end
    end

endmodule
