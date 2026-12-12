// ==============================================================================
// File: se_asic_core.v
// Project: SE-ASIC-001 Speech-Enhancement ASIC (SCL 0.8 um)
// Standard: Verilog-2001
// Description: Lockable ASIC Core Module implementing SE-ASIC-001 Rev 1.1.
//              Single 16.384 MHz clock domain, async-assert/sync-deassert reset,
//              2-FF synchronizers + per-frame config latching, 128x19 in-place
//              frame buffer, 610-cycle 3-level DWT+Threshold+IDWT burst,
//              REQ-F-09 startup zero-gating, and divide-by-64 STATUS_LED.
//              Optional FPGA extensions (HPF, Auto Tracker, Comfort Pin) are
//              parameter-disabled when building pure ASIC (ENABLE_* = 0).
// ==============================================================================

`timescale 1ns/1ps
`include "dsp_params.vh"

module se_asic_core #(
    parameter ENABLE_HPF         = 0, // 0: ASIC bit-exact input, 1: Optional DC blocker
    parameter ENABLE_AUTO_TRACK  = 0, // 0: ASIC Rev 1.1 (deferred), 1: Auto noise tracker
    parameter ENABLE_COMFORT_PIN = 0  // 0: Per-preset ROM flag only, 1: External comfort pin
)(
    input  wire        clk,              // 16.384 MHz core clock
    input  wire        rst_n,            // Active-low async-assert reset

    // I2S Master Audio Interface (Philips, 16-bit mono @ 16 kHz)
    output wire        bclk,
    output wire        ws,
    input  wire        sd_in,
    output wire        sd_out,

    // Configuration Pins (2-FF synced + latched per frame)
    input  wire [2:0]  thr_sel,
    input  wire        soft_hard,
    input  wire        bypass,

    // Optional FPGA Runtime Extensions (tie 0 for ASIC)
    input  wire        comfort_floor_en,
    input  wire        auto_track_en,
    input  wire        dc_block_en,

    // Status & Diagnostics
    output wire        status_led,       // Divide-by-64 of frame_done (~1.95 Hz)
    output wire        core_rst_n_out,   // Synchronized reset for board peripherals
    output wire        burst_overrun,    // Watchdog > 960 cycles flag
    output wire        burst_active,
    output wire        frame_done,
    output wire [11:0] cycle_count,
    output wire signed [15:0] tx_pcm_16,
    output wire [2:0]  thr_sel_lat_out,
    output wire        soft_hard_lat_out,
    output wire        comfort_floor_lat_out,
    output wire        bypass_lat_out,
    output wire        auto_track_lat_out,
    output wire        vad_speech_active
);

    // --------------------------------------------------------------------------
    // 1. Reset Synchronizer (Async Assert, Sync De-assert - Spec Sec 6.1)
    // --------------------------------------------------------------------------
    reg rst_sync_0, rst_sync_1;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            rst_sync_0 <= 1'b0;
            rst_sync_1 <= 1'b0;
        end else begin
            rst_sync_0 <= 1'b1;
            rst_sync_1 <= rst_sync_0;
        end
    end
    wire core_rst_n = rst_sync_1;
    assign core_rst_n_out = core_rst_n;

    // --------------------------------------------------------------------------
    // 2. 2-FF Asynchronous Input Synchronizers (Spec Sec 6.1)
    // --------------------------------------------------------------------------
    reg [2:0] thr_sync_0, thr_sync_1, thr_sync_2, thr_stable;
    reg       sh_sync_0, sh_sync_1;
    reg       byp_sync_0, byp_sync_1;
    reg       cf_sync_0, cf_sync_1;
    reg       at_sync_0, at_sync_1;
    reg       dc_sync_0, dc_sync_1;

    always @(posedge clk or negedge core_rst_n) begin
        if (!core_rst_n) begin
            thr_sync_0 <= 3'd0; thr_sync_1 <= 3'd0; thr_sync_2 <= 3'd0; thr_stable <= 3'd0;
            sh_sync_0  <= 1'b0; sh_sync_1  <= 1'b0;
            byp_sync_0 <= 1'b0; byp_sync_1 <= 1'b0;
            cf_sync_0  <= 1'b0; cf_sync_1  <= 1'b0;
            at_sync_0  <= 1'b0; at_sync_1  <= 1'b0;
            dc_sync_0  <= 1'b0; dc_sync_1  <= 1'b0;
        end else begin
            thr_sync_0 <= thr_sel;          thr_sync_1 <= thr_sync_0;
            thr_sync_2 <= thr_sync_1;
            if (thr_sync_1 == thr_sync_2) begin
                thr_stable <= thr_sync_1;
            end
            sh_sync_0  <= soft_hard;        sh_sync_1  <= sh_sync_0;
            byp_sync_0 <= bypass;           byp_sync_1 <= byp_sync_0;
            cf_sync_0  <= comfort_floor_en; cf_sync_1  <= cf_sync_0;
            at_sync_0  <= auto_track_en;    at_sync_1  <= at_sync_0;
            dc_sync_0  <= dc_block_en;      dc_sync_1  <= dc_sync_0;
        end
    end

    // Per-frame latched configuration (updated at burst start / sample 0 boundary)
    reg [2:0] thr_sel_lat;
    reg       soft_hard_lat;
    reg       bypass_lat;
    reg       comfort_floor_lat;
    reg       auto_track_lat;
    reg       dc_block_lat;
    reg [1:0] cfg_sync_cnt;

    assign thr_sel_lat_out       = thr_sel_lat;
    assign soft_hard_lat_out     = soft_hard_lat;
    assign comfort_floor_lat_out = comfort_floor_lat;
    assign bypass_lat_out        = bypass_lat;
    assign auto_track_lat_out    = auto_track_lat;

    // --------------------------------------------------------------------------
    // 3. Clock, Strobe, and I2S Timing Generator (16.384 MHz -> 1.024 MHz BCLK)
    // --------------------------------------------------------------------------
    wire       bclk_rise;
    wire       bclk_fall;
    wire [5:0] tick_cnt;
    wire       sample_start;

    clk_gen u_clk_gen (
        .clk_core     (clk),
        .rst_n        (core_rst_n),
        .bclk_out     (bclk),
        .ws_out       (ws),
        .bclk_rise    (bclk_rise),
        .bclk_fall    (bclk_fall),
        .tick_cnt     (tick_cnt),
        .sample_start (sample_start)
    );

    // --------------------------------------------------------------------------
    // 4. I2S Receiver (Philips Left Slot)
    // --------------------------------------------------------------------------
    wire                          rx_raw_valid;
    wire signed [`DATAPATH_WIDTH-1:0] rx_raw_sample_19;

    i2s_rx #(
        .DATA_WIDTH(`DATAPATH_WIDTH)
    ) u_i2s_rx (
        .clk       (clk),
        .rst_n     (core_rst_n),
        .bclk_rise (bclk_rise),
        .tick_cnt  (tick_cnt),
        .sd_in     (sd_in),
        .rx_valid  (rx_raw_valid),
        .rx_data   (rx_raw_sample_19)
    );

    // --------------------------------------------------------------------------
    // 5. Optional FPGA DC-Blocking HPF (Bypassed when dc_block=0 or bypass=1)
    // --------------------------------------------------------------------------
    wire                          sample_in_valid;
    wire signed [`DATAPATH_WIDTH-1:0] sample_in_data;

    generate
        if (ENABLE_HPF) begin : gen_hpf
            wire                          dc_clean_valid;
            wire signed [`DATAPATH_WIDTH-1:0] dc_clean_sample_19;
            reg                           rx_raw_valid_d1;
            reg  signed [`DATAPATH_WIDTH-1:0] rx_raw_sample_d1;

            hpf_dc_blocker #(
                .DATA_WIDTH(`DATAPATH_WIDTH)
            ) u_dc_blocker (
                .clk       (clk),
                .rst_n     (core_rst_n),
                .valid_in  (rx_raw_valid),
                .data_in   (rx_raw_sample_19),
                .valid_out (dc_clean_valid),
                .data_out  (dc_clean_sample_19)
            );

            always @(posedge clk or negedge core_rst_n) begin
                if (!core_rst_n) begin
                    rx_raw_valid_d1  <= 1'b0;
                    rx_raw_sample_d1 <= {`DATAPATH_WIDTH{1'b0}};
                end else begin
                    rx_raw_valid_d1  <= rx_raw_valid;
                    rx_raw_sample_d1 <= rx_raw_sample_19;
                end
            end

            // Preserve bit-exact REQ-F-06 (BYPASS=1) and default REQ-P-03 when dc_block_lat=0
            wire use_hpf = dc_block_lat && !bypass_lat && (thr_sel_lat != 3'd0);
            assign sample_in_valid = use_hpf ? dc_clean_valid     : rx_raw_valid_d1;
            assign sample_in_data  = use_hpf ? dc_clean_sample_19 : rx_raw_sample_d1;
        end else begin : gen_no_hpf
            assign sample_in_valid = rx_raw_valid;
            assign sample_in_data  = rx_raw_sample_19;
        end
    endgenerate

    // --------------------------------------------------------------------------
    // 6. Frame Buffer (128 x 19, Registered Read) & In-Place Capture Schedule
    // --------------------------------------------------------------------------
    reg  [`ADDR_WIDTH-1:0]        sample_idx;
    reg                           sample_wr_en;
    reg  [`ADDR_WIDTH-1:0]        sample_wr_addr;
    reg  signed [`DATAPATH_WIDTH-1:0] sample_wr_data;
    reg                           frame_full_pulse;
    reg                           first_frame_ready; // REQ-F-09 zero-gate

    wire                          seq_buf_we;
    wire [`ADDR_WIDTH-1:0]        seq_buf_wr_addr;
    wire signed [`DATAPATH_WIDTH-1:0] seq_buf_wr_data;
    wire [`ADDR_WIDTH-1:0]        seq_buf_rd_addr;

    wire                          mux_buf_we      = burst_active ? seq_buf_we      : sample_wr_en;
    wire [`ADDR_WIDTH-1:0]        mux_buf_wr_addr = burst_active ? seq_buf_wr_addr : sample_wr_addr;
    wire signed [`DATAPATH_WIDTH-1:0] mux_buf_wr_data = burst_active ? seq_buf_wr_data : sample_wr_data;
    wire [`ADDR_WIDTH-1:0]        mux_buf_rd_addr = burst_active ? seq_buf_rd_addr : sample_idx;
    wire signed [`DATAPATH_WIDTH-1:0] buf_rd_data;

    frame_buffer #(
        .ADDR_WIDTH(`ADDR_WIDTH),
        .DATA_WIDTH(`DATAPATH_WIDTH),
        .REG_READ  (1)
    ) u_frame_buffer (
        .clk     (clk),
        .we      (mux_buf_we),
        .wr_addr (mux_buf_wr_addr),
        .wr_data (mux_buf_wr_data),
        .rd_addr (mux_buf_rd_addr),
        .rd_data (buf_rd_data)
    );

    always @(posedge clk or negedge core_rst_n) begin
        if (!core_rst_n) begin
            sample_idx        <= {`ADDR_WIDTH{1'b0}};
            sample_wr_en      <= 1'b0;
            sample_wr_addr    <= {`ADDR_WIDTH{1'b0}};
            sample_wr_data    <= {`DATAPATH_WIDTH{1'b0}};
            frame_full_pulse  <= 1'b0;
            first_frame_ready <= 1'b0;
            thr_sel_lat       <= 3'd0;
            soft_hard_lat     <= 1'b0;
            bypass_lat        <= 1'b0;
            comfort_floor_lat <= 1'b0;
            auto_track_lat    <= 1'b0;
            dc_block_lat      <= 1'b0;
            cfg_sync_cnt      <= 2'd0;
        end else begin
            sample_wr_en     <= 1'b0;
            frame_full_pulse <= 1'b0;

            // Wait 3 cycles for 2-FF synchronizers + thr_stable to settle before initial latch
            if (cfg_sync_cnt < 2'd3) begin
                cfg_sync_cnt <= cfg_sync_cnt + 2'd1;
                if (cfg_sync_cnt == 2'd2) begin
                    thr_sel_lat       <= thr_stable;
                    soft_hard_lat     <= sh_sync_1;
                    bypass_lat        <= byp_sync_1;
                    comfort_floor_lat <= ENABLE_COMFORT_PIN ? cf_sync_1 : 1'b0;
                    auto_track_lat    <= ENABLE_AUTO_TRACK  ? at_sync_1 : 1'b0;
                    dc_block_lat      <= ENABLE_HPF         ? dc_sync_1 : 1'b0;
                end
            end

            if (frame_done) begin
                first_frame_ready <= 1'b1;
            end

            if (sample_in_valid) begin
                sample_wr_en   <= 1'b1;
                sample_wr_addr <= sample_idx;
                sample_wr_data <= sample_in_data;

                if (sample_idx == (`FRAME_LENGTH - 1)) begin
                    sample_idx        <= {`ADDR_WIDTH{1'b0}};
                    frame_full_pulse  <= 1'b1;
                    // Latch frame config cleanly at burst start (Sec 6.1)
                    thr_sel_lat       <= thr_stable;
                    soft_hard_lat     <= sh_sync_1;
                    bypass_lat        <= byp_sync_1;
                    comfort_floor_lat <= ENABLE_COMFORT_PIN ? cf_sync_1 : 1'b0;
                    auto_track_lat    <= ENABLE_AUTO_TRACK  ? at_sync_1 : 1'b0;
                    dc_block_lat      <= ENABLE_HPF         ? dc_sync_1 : 1'b0;
                end else begin
                    sample_idx <= sample_idx + {{(`ADDR_WIDTH-1){1'b0}}, 1'b1};
                end
            end
        end
    end

    // --------------------------------------------------------------------------
    // 7. Master DSP Sequencer (609-Cycle Burst, 1-Hot FSM, 960-Cycle Watchdog)
    // --------------------------------------------------------------------------
    dsp_sequencer #(
        .ADDR_WIDTH       (`ADDR_WIDTH),
        .DATA_WIDTH       (`DATAPATH_WIDTH),
        .ENABLE_AUTO_TRACK(ENABLE_AUTO_TRACK)
    ) u_dsp_sequencer (
        .clk               (clk),
        .rst_n             (core_rst_n),
        .frame_full        (frame_full_pulse),
        .bypass_mode       (bypass_lat),
        .thr_sel           (thr_sel_lat),
        .soft_hard         (soft_hard_lat),
        .comfort_floor_en  (comfort_floor_lat),
        .auto_track_en     (auto_track_lat),
        .vad_speech_active (vad_speech_active),
        .auto_lambda_d1    (),
        .auto_lambda_d2    (),
        .auto_lambda_d3    (),
        .noise_floor_d1    (),
        .buf_we            (seq_buf_we),
        .buf_wr_addr       (seq_buf_wr_addr),
        .buf_wr_data       (seq_buf_wr_data),
        .buf_rd_addr       (seq_buf_rd_addr),
        .buf_rd_data       (buf_rd_data),
        .burst_active      (burst_active),
        .frame_done        (frame_done),
        .burst_overrun     (burst_overrun),
        .cycle_count       (cycle_count)
    );

    // --------------------------------------------------------------------------
    // 8. I2S Transmitter (Philips 1-bit delay, REQ-F-09 Zero-Gate)
    // --------------------------------------------------------------------------
    i2s_tx #(
        .DATA_WIDTH(`DATAPATH_WIDTH)
    ) u_i2s_tx (
        .clk           (clk),
        .rst_n         (core_rst_n),
        .bclk_fall     (bclk_fall),
        .tick_cnt      (tick_cnt),
        .output_valid  (first_frame_ready),
        .tx_data_19    (buf_rd_data),
        .sd_out        (sd_out),
        .sample_out_16 (tx_pcm_16)
    );

    // --------------------------------------------------------------------------
    // 9. STATUS_LED: Divide-by-64 of frame_done (~1.95 Hz heartbeat, Sec 6.7)
    // --------------------------------------------------------------------------
    reg [5:0] status_div;
    always @(posedge clk or negedge core_rst_n) begin
        if (!core_rst_n) begin
            status_div <= 6'd0;
        end else if (frame_done) begin
            status_div <= status_div + 6'd1;
        end
    end
    assign status_led = status_div[5];

endmodule
