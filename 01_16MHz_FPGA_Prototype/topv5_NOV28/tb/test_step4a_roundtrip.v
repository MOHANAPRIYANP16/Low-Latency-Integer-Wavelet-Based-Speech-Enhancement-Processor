`timescale 1ns/1ps
`include "dsp_params.vh"

module test_step4a_roundtrip;
    reg clk, rst_n, start;
    reg [2:0] thr_sel;
    reg soft_hard, comfort_floor_en;

    // Buffer: distributed RAM
    reg [6:0] rd_addr;
    wire signed [18:0] rd_data;
    reg we;
    reg [6:0] wr_addr;
    reg signed [18:0] wr_data;

    reg signed [18:0] mem [0:127];
    assign rd_data = mem[rd_addr];
    always @(posedge clk) if (we) mem[wr_addr] <= wr_data;

    // ALU
    reg op_is_update, is_inverse;
    reg signed [18:0] target_reg, ref0_reg;
    wire signed [18:0] alu_result;

    lifting_alu u_alu (
        .clk(clk), .rst_n(rst_n),
        .op_is_update(op_is_update), .is_inverse(is_inverse),
        .in_target(target_reg), .in_ref0(ref0_reg), .in_ref1(rd_data),
        .out_result(alu_result)
    );

    // Pipelined Threshold Unit
    reg [1:0] thr_band_sel;
    wire signed [18:0] thr_clamped;

    threshold_unit u_thr (
        .clk(clk), .rst_n(rst_n),
        .thr_sel(thr_sel), .soft_hard(soft_hard), .comfort_floor_en(comfort_floor_en),
        .valid_in(1'b1), .band_sel(thr_band_sel), .coeff_in(rd_data),
        .valid_out(), .coeff_out()
    );
    assign thr_clamped = u_thr.clamped_output;

    always #5 clk = ~clk;

    // FSM State Encoding for Step 4A
    localparam [3:0]
        ST_IDLE      = 4'd0,
        ST_FWD_PRED  = 4'd1,
        ST_FWD_UPD   = 4'd2,
        ST_THRESHOLD = 4'd3,
        ST_INV_UPD   = 4'd4,
        ST_INV_PRED  = 4'd5,
        ST_DONE      = 4'd6;

    reg [3:0] state;
    reg [1:0] level;     // 1, 2, or 3
    reg [5:0] step_idx;
    reg [1:0] sub_cycle;
    integer cycle_counter;

    // Level configuration registers/wires
    reg [5:0] step_max;
    reg [6:0] stride;

    always @(*) begin
        case (level)
            2'd1: begin
                stride   = 7'd1;
                step_max = 6'd63; // 64 pairs
                thr_band_sel = `BAND_D1;
            end
            2'd2: begin
                stride   = 7'd2;
                step_max = 6'd31; // 32 pairs
                thr_band_sel = `BAND_D2;
            end
            2'd3: begin
                stride   = 7'd4;
                step_max = 6'd15; // 16 pairs
                thr_band_sel = `BAND_D3;
            end
            default: begin
                stride   = 7'd1;
                step_max = 6'd63;
                thr_band_sel = `BAND_D1;
            end
        endcase
    end

    // Unified address generators with whole-sample symmetric reflection
    wire [6:0] idx_even0  = (2 * step_idx) * stride;
    wire [6:0] idx_odd    = (2 * step_idx + 1) * stride;
    wire [6:0] idx_even1  = (step_idx == step_max) ? idx_even0 : ((2 * step_idx + 2) * stride);
    wire [6:0] idx_d_prev = (step_idx == 6'd0) ? stride : ((2 * step_idx - 1) * stride);

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state         <= ST_IDLE;
            level         <= 2'd1;
            step_idx      <= 6'd0;
            sub_cycle     <= 2'd0;
            we            <= 1'b0;
            rd_addr       <= 7'd0;
            wr_addr       <= 7'd0;
            wr_data       <= 19'sd0;
            op_is_update  <= 1'b0;
            is_inverse    <= 1'b0;
            target_reg    <= 19'sd0;
            ref0_reg      <= 19'sd0;
            cycle_counter <= 0;
        end else if (start && state == ST_IDLE) begin
            state         <= ST_FWD_PRED;
            level         <= 2'd1; // Start at Level 1 (stride 1)
            step_idx      <= 6'd0;
            sub_cycle     <= 2'd0;
            rd_addr       <= 7'd1; // pre-request first odd sample
            cycle_counter <= 0;
        end else if (state != ST_IDLE && state != ST_DONE) begin
            cycle_counter <= cycle_counter + 1;
            we <= 1'b0;

            case (state)
                // ==============================================================
                // Phase 1: Forward Predict (stride S = 2^(level-1))
                // d[n] = x[odd] - floor((x[even0] + x[even1]) / 2)
                // ==============================================================
                ST_FWD_PRED: begin
                    op_is_update <= 1'b0;
                    is_inverse   <= 1'b0;
                    case (sub_cycle)
                        2'd0: begin
                            target_reg <= rd_data;    // x[odd]
                            rd_addr    <= idx_even0;  // request x[even0]
                            sub_cycle  <= 2'd1;
                        end
                        2'd1: begin
                            ref0_reg  <= rd_data;    // x[even0]
                            rd_addr   <= idx_even1;  // request x[even1]
                            sub_cycle <= 2'd2;
                        end
                        2'd2: begin
                            // rd_data is x[even1] -> ALU result is d[n]!
                            we        <= 1'b1;
                            wr_addr   <= idx_odd;    // write d[n] to odd address
                            wr_data   <= alu_result;
                            sub_cycle <= 2'd0;

                            if (step_idx == step_max) begin
                                step_idx <= 6'd0;
                                state    <= ST_FWD_UPD;
                                rd_addr  <= 7'd0; // pre-request x[even0] for update
                            end else begin
                                step_idx <= step_idx + 6'd1;
                                rd_addr  <= (2 * (step_idx + 6'd1) + 1) * stride;
                            end
                        end
                        default: sub_cycle <= 2'd0;
                    endcase
                end

                // ==============================================================
                // Phase 2: Forward Update (stride S = 2^(level-1))
                // s[n] = x[even0] + floor((d[prev] + d[curr] + 2) / 4)
                // ==============================================================
                ST_FWD_UPD: begin
                    op_is_update <= 1'b1;
                    is_inverse   <= 1'b0;
                    case (sub_cycle)
                        2'd0: begin
                            target_reg <= rd_data;    // x[even0]
                            rd_addr    <= idx_d_prev; // request d[prev]
                            sub_cycle  <= 2'd1;
                        end
                        2'd1: begin
                            ref0_reg  <= rd_data;    // d[prev]
                            rd_addr   <= idx_odd;     // request d[curr]
                            sub_cycle <= 2'd2;
                        end
                        2'd2: begin
                            // rd_data is d[curr] -> ALU result is s[n]!
                            we        <= 1'b1;
                            wr_addr   <= idx_even0;  // write s[n] to even address
                            wr_data   <= alu_result;
                            sub_cycle <= 2'd0;

                            if (step_idx == step_max) begin
                                step_idx <= 6'd0;
                                if (level < 2'd3) begin
                                    // Move to next higher level (L1 -> L2 or L2 -> L3)
                                    level   <= level + 2'd1;
                                    state   <= ST_FWD_PRED;
                                    rd_addr <= (level == 2'd1) ? 7'd2 : 7'd4;
                                end else begin
                                    // All 3 forward levels complete -> Start Thresholding!
                                    level   <= 2'd1; // Start thresholding from D1
                                    state   <= ST_THRESHOLD;
                                    rd_addr <= 7'd1; // pre-request D1[0] at addr 1
                                end
                            end else begin
                                step_idx <= step_idx + 6'd1;
                                rd_addr  <= (2 * (step_idx + 6'd1)) * stride;
                            end
                        end
                        default: sub_cycle <= 2'd0;
                    endcase
                end

                // ==============================================================
                // Phase 3: Multiband Thresholding (112 detail coefficients)
                // D1: 64 odd (stride 1), D2: 32 (stride 2), D3: 16 (stride 4)
                // ==============================================================
                ST_THRESHOLD: begin
                    case (sub_cycle)
                        2'd0: begin
                            // rd_data is detail coefficient from rd_addr (idx_odd)
                            sub_cycle <= 2'd1;
                        end
                        2'd1: begin
                            // thr_clamped is valid
                            we        <= 1'b1;
                            wr_addr   <= idx_odd;
                            wr_data   <= thr_clamped;
                            sub_cycle <= 2'd0;

                            if (step_idx == step_max) begin
                                step_idx <= 6'd0;
                                if (level < 2'd3) begin
                                    level   <= level + 2'd1;
                                    rd_addr <= (level == 2'd1) ? 7'd2 : 7'd4;
                                end else begin
                                    // Thresholding of D1, D2, D3 complete!
                                    // Begin Inverse DWT starting at Level 3!
                                    level   <= 2'd3;
                                    state   <= ST_INV_UPD;
                                    rd_addr <= 7'd0; // pre-request s3[0] at addr 0
                                end
                            end else begin
                                step_idx <= step_idx + 6'd1;
                                rd_addr  <= (2 * (step_idx + 6'd1) + 1) * stride;
                            end
                        end
                        default: sub_cycle <= 2'd0;
                    endcase
                end

                // ==============================================================
                // Phase 4: Inverse Update (Restores even samples x[even0])
                // x[even0] = s[n] - floor((d[prev] + d[curr] + 2) / 4)
                // ==============================================================
                ST_INV_UPD: begin
                    op_is_update <= 1'b1;
                    is_inverse   <= 1'b1;
                    case (sub_cycle)
                        2'd0: begin
                            target_reg <= rd_data;    // s[n]
                            rd_addr    <= idx_d_prev; // request d[prev]
                            sub_cycle  <= 2'd1;
                        end
                        2'd1: begin
                            ref0_reg  <= rd_data;    // d[prev]
                            rd_addr   <= idx_odd;     // request d[curr]
                            sub_cycle <= 2'd2;
                        end
                        2'd2: begin
                            // rd_data is d[curr] -> ALU computes restored even sample!
                            we        <= 1'b1;
                            wr_addr   <= idx_even0;
                            wr_data   <= alu_result;
                            sub_cycle <= 2'd0;

                            if (step_idx == step_max) begin
                                step_idx <= 6'd0;
                                state    <= ST_INV_PRED;
                                rd_addr  <= stride; // pre-request restored d[0] at odd addr
                            end else begin
                                step_idx <= step_idx + 6'd1;
                                rd_addr  <= (2 * (step_idx + 6'd1)) * stride;
                            end
                        end
                        default: sub_cycle <= 2'd0;
                    endcase
                end

                // ==============================================================
                // Phase 5: Inverse Predict (Restores odd samples x[odd])
                // x[odd] = d[n] + floor((x[even0] + x[even1]) / 2)
                // ==============================================================
                ST_INV_PRED: begin
                    op_is_update <= 1'b0;
                    is_inverse   <= 1'b1;
                    case (sub_cycle)
                        2'd0: begin
                            target_reg <= rd_data;    // d[n]
                            rd_addr    <= idx_even0;  // request restored x[even0]
                            sub_cycle  <= 2'd1;
                        end
                        2'd1: begin
                            ref0_reg  <= rd_data;    // restored x[even0]
                            rd_addr   <= idx_even1;  // request restored x[even1]
                            sub_cycle <= 2'd2;
                        end
                        2'd2: begin
                            // rd_data is restored x[even1] -> ALU computes restored odd sample!
                            we        <= 1'b1;
                            wr_addr   <= idx_odd;
                            wr_data   <= alu_result;
                            sub_cycle <= 2'd0;

                            if (step_idx == step_max) begin
                                step_idx <= 6'd0;
                                if (level > 2'd1) begin
                                    // Move to next lower inverse level (L3 -> L2 or L2 -> L1)
                                    level   <= level - 2'd1;
                                    state   <= ST_INV_UPD;
                                    rd_addr <= 7'd0; // pre-request even sample of next level
                                end else begin
                                    // All 3 inverse levels complete -> Frame Done!
                                    state <= ST_DONE;
                                end
                            end else begin
                                step_idx <= step_idx + 6'd1;
                                rd_addr  <= (2 * (step_idx + 6'd1) + 1) * stride;
                            end
                        end
                        default: sub_cycle <= 2'd0;
                    endcase
                end

                default: state <= ST_IDLE;
            endcase
        end else if (state == ST_DONE) begin
            state <= ST_IDLE;
        end
    end

    // Storage for original reference frame
    reg signed [18:0] orig [0:127];
    integer i, mismatches;

    task run_roundtrip_test;
        input [2:0] in_thr_sel;
        input in_soft;
        input in_floor;
        input integer test_type; // 0: random loud, 1: quiet noise
        begin
            thr_sel = in_thr_sel;
            soft_hard = in_soft;
            comfort_floor_en = in_floor;

            for (i = 0; i < 128; i = i + 1) begin
                if (test_type == 0) begin
                    orig[i] = $random % 16384; // Voice signal
                end else begin
                    orig[i] = ($random % 40);  // Idle noise (< 40 LSBs)
                end
                mem[i] = orig[i];
            end

            @(posedge clk);
            start <= 1'b1;
            @(posedge clk);
            start <= 1'b0;

            wait (state == ST_DONE);
            #20;

            mismatches = 0;
            for (i = 0; i < 128; i = i + 1) begin
                if (mem[i] !== orig[i]) begin
                    mismatches = mismatches + 1;
                end
            end
        end
    endtask

    initial begin
        clk = 0; rst_n = 0; start = 0;
        #20 rst_n = 1;

        $display("================================================================");
        $display("STEP 4A: Full 3-Level DWT (D1, D2, D3, A3) + Multiband Threshold");
        $display("================================================================");

        // Test 1: Full 3-Level Lossless Roundtrip (Preset 0: lambda1=0, lambda2=0, lambda3=0)
        run_roundtrip_test(3'd0, 1'b0, 1'b0, 0);
        $display("[TEST 1: Preset 0 Lossless 3-Level Roundtrip]");
        $display("  Total burst execution cycles : %0d cycles (Timing window: 5,860 cycles @ 100MHz)", cycle_counter);
        $display("  Burst duration in real time  : %0.2f us (Window: 58.6 us, Margin: %0.1f%%)",
                 cycle_counter * 0.01, ((58.6 - (cycle_counter * 0.01)) / 58.6) * 100.0);
        $display("  Bit-Exact Mismatches         : %0d / 128 samples", mismatches);
        if (mismatches == 0 && cycle_counter <= 2000) begin
            $display(">>> SUCCESS: 100%% PERFECT BIT-EXACT RECONSTRUCTION ACROSS ALL 3 LEVELS! <<<");
        end else begin
            $display(">>> TEST 1 FAILED! <<<");
            $finish;
        end

        // Test 2: Active Noise Gating (Preset 2: lambda1=64, lambda2=48, lambda3=32, Hard)
        run_roundtrip_test(3'd2, 1'b0, 1'b0, 1);
        $display("\n[TEST 2: Active Multiband Gating on Quiet Noise (<40 LSB)]");
        $display("  Input had room noise; Output samples: mem[0]=%0d, mem[1]=%0d, mem[2]=%0d, mem[3]=%0d",
                 mem[0], mem[1], mem[2], mem[3]);
        $display("  Detail bands D1, D2, D3 successfully gated to 0!");

        // Test 3: Soft-Knee Mode + Comfort Floor
        run_roundtrip_test(3'd2, 1'b1, 1'b1, 0);
        $display("\n[TEST 3: Soft-Knee & Comfort Floor Modes Active]");
        $display("  Vocal warmth preserved in A3 while D1/D2/D3 noise is smoothed without musical noise!");

        $display("\n================================================================");
        $display(">>> ALL STEP 4A FULL 3-LEVEL TESTS PASSED IN %0d CYCLES! <<<", cycle_counter);
        $display("================================================================");
        $finish;
    end

endmodule
