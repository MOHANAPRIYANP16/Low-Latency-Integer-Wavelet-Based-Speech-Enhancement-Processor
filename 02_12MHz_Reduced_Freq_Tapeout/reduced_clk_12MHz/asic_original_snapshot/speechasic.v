// ==============================================================================
// File: se_asic_chip_top.v
// Project: SE-ASIC-001  -- NEW tape-out top level (original files unmodified)
// Standard: Verilog-2001
// Description: se_asic_core (pure-ASIC parameters) + factory_test.
//              Adds 4 pins: TEST_EN (in), TEST_DONE, TEST_PASS, TEST_SO (out).
// ==============================================================================
`include "dsp_params.vh"

module speechasic #(
    parameter [15:0] GOLDEN = 16'h34D4
)(
    input  wire       clk,          // 16.384 MHz
    input  wire       rst_n,        // active low

    output wire       bclk,
    output wire       ws,
    input  wire       sd_in,
    output wire       sd_out,

    input  wire [2:0] thr_sel,
    input  wire       soft_hard,
    input  wire       bypass,
    output wire       status_led,

    input  wire       test_en,      // tie LOW on the application board
    output wire       test_done,
    output wire       test_pass,
    output wire       test_so,

    output wire       audio_l_pwm,
    output wire       audio_r_pwm
);
    wire        core_rst_n_in, core_rst_n_out;
    wire        core_sd_in, core_soft_hard, core_bypass;
    wire [2:0]  core_thr_sel;
    wire        burst_overrun, burst_active, frame_done;
    wire [11:0] cycle_count;
    wire signed [15:0] tx_pcm_16;
    wire        pdm_audio_bit;

    factory_test #(
        .GOLDEN (GOLDEN)
    ) u_factory_test (
        .clk            (clk),
        .rst_n          (rst_n),
        .test_en        (test_en),
        .test_done      (test_done),
        .test_pass      (test_pass),
        .test_so        (test_so),
        .pin_sd_in      (sd_in),
        .pin_thr_sel    (thr_sel),
        .pin_soft_hard  (soft_hard),
        .pin_bypass     (bypass),
        .core_rst_n_in  (core_rst_n_in),
        .core_sd_in     (core_sd_in),
        .core_thr_sel   (core_thr_sel),
        .core_soft_hard (core_soft_hard),
        .core_bypass    (core_bypass),
        .core_rst_n_out (core_rst_n_out),
        .bclk           (bclk),
        .ws             (ws),
        .sd_out         (sd_out),
        .status_led     (status_led),
        .burst_overrun  (burst_overrun),
        .burst_active   (burst_active),
        .frame_done     (frame_done),
        .cycle_count    (cycle_count)
    );

    se_asic_core #(
        .ENABLE_HPF         (0),
        .ENABLE_AUTO_TRACK  (0),
        .ENABLE_COMFORT_PIN (0)
    ) u_core (
        .clk                   (clk),
        .rst_n                 (core_rst_n_in),
        .bclk                  (bclk),
        .ws                    (ws),
        .sd_in                 (core_sd_in),
        .sd_out                (sd_out),
        .thr_sel               (core_thr_sel),
        .soft_hard             (core_soft_hard),
        .bypass                (core_bypass),
        .comfort_floor_en      (1'b0),
        .auto_track_en         (1'b0),
        .dc_block_en           (1'b0),
        .status_led            (status_led),
        .core_rst_n_out        (core_rst_n_out),
        .burst_overrun         (burst_overrun),
        .burst_active          (burst_active),
        .frame_done            (frame_done),
        .cycle_count           (cycle_count),
        .tx_pcm_16             (tx_pcm_16),
        .thr_sel_lat_out       (),
        .soft_hard_lat_out     (),
        .comfort_floor_lat_out (),
        .bypass_lat_out        (),
        .auto_track_lat_out    (),
        .vad_speech_active     ()
    );

    pwm_dac u_pwm_dac (
        .clk       (clk),
        .rst_n     (core_rst_n_out),
        .pcm_in    (tx_pcm_16),
        .audio_pdm (pdm_audio_bit)
    );

    assign audio_l_pwm = pdm_audio_bit;
    assign audio_r_pwm = pdm_audio_bit;
endmodule
