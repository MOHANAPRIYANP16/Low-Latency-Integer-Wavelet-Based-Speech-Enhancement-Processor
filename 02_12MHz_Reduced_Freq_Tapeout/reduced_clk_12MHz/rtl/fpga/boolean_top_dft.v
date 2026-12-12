// ==============================================================================
// File: boolean_top_dft.v
// Project: SE-ASIC-001 reduced-area ASIC + factory self-test (DFT)
//          on the RealDigital Boolean Board (Spartan-7 XC7S50-CSGA324-1)
// Standard: Verilog-2001
// Description: FPGA prototyping wrapper around the UNMODIFIED tape-out top
//              `speechasic` (factory_test + se_asic_core with ASIC parameters
//              ENABLE_HPF=0, ENABLE_AUTO_TRACK=0, ENABLE_COMFORT_PIN=0 +
//              pwm_dac). Only board logic lives here:
//                * MMCM 100 MHz -> 12.000 MHz (ip/clk_12m, tape-out clock)
//                * BTN0 / MMCM-lock reset conditioner (fpga_reset_sync)
//                * pin mapping of switches, LEDs, PmodA I2S and audio jack
//
// Switch map (positions kept identical to the working topv6 design where the
// function still exists in the reduced ASIC):
//   SW[2:0] THR_SEL    preset 0..7                 (same as topv6)
//   SW[3]   SOFT_HARD  0 hard / 1 soft-knee        (same as topv6)
//   SW[5]   BYPASS     1 = 17-frame bit-exact pass (same as topv6)
//   SW[7]   TEST_EN    1 = run factory self-test   (NEW; was DC_BLOCK_EN,
//                                                   HPF removed in ASIC)
//   SW[4], SW[6]       no function: COMFORT_FLOOR pin and AUTO_TRACK were
//                      removed from the ASIC (ENABLE_*=0) - not re-created.
//
// LED map:
//   LED[0]  TEST_DONE                (ASIC pin)
//   LED[1]  TEST_PASS                (ASIC pin)
//   LED[2]  TEST_DONE & ~TEST_PASS   (FPGA convenience: self-test FAIL)
//   LED[3]  TEST_SO                  (ASIC pin, serial signature; scope/ILA)
//   LED[6:4] off (the latched-config/VAD/burst LEDs of topv6 were driven by
//            se_asic_core debug ports that the tape-out top leaves unconnected)
//   LED[7]  MMCM LOCKED              (FPGA clock health)
//   LED15   STATUS_LED               (ASIC pin, frame_done / 64)
// ==============================================================================
`timescale 1ns/1ps
`include "dsp_params.vh"

module boolean_top_dft #(
    // GOLDEN is NOT overridden here: the board uses speechasic's own value
    parameter        RST_HOLD_BITS  = 16        // 4 ms reset hold-off (sim may shorten)
)(
    input  wire        clk_100m,       // F14
    input  wire        btn0,           // J2, active-high reset
    input  wire [7:0]  sw,
    output wire [7:0]  led,
    output wire        led15,

    output wire        pmoda_bclk,     // A14
    output wire        pmoda_ws,       // B14
    input  wire        pmoda_sd_in,    // A13
    output wire        pmoda_sd_out,   // B13

    output wire        audio_l_pwm,    // N13
    output wire        audio_r_pwm     // N14
);
    // ---------------------------------------------------------------- clocking
    wire clk_12m;
    wire mmcm_locked;

    clk_12m_mmcm u_clk (
        .clk_in_100m (clk_100m),
        .clk_out_12m (clk_12m),
        .locked      (mmcm_locked)
    );

    // ------------------------------------------------------------------- reset
    wire chip_rst_n;

    fpga_reset_sync #(
        .HOLD_BITS (RST_HOLD_BITS)
    ) u_rst (
        .clk         (clk_12m),
        .btn_rst     (btn0),
        .mmcm_locked (mmcm_locked),
        .rst_n_out   (chip_rst_n)
    );

    // ------------------------------------------- tape-out top, instantiated as-is
    wire test_done, test_pass, test_so, status_led;

    speechasic u_chip (
        .clk         (clk_12m),
        .rst_n       (chip_rst_n),
        .bclk        (pmoda_bclk),
        .ws          (pmoda_ws),
        .sd_in       (pmoda_sd_in),
        .sd_out      (pmoda_sd_out),
        .thr_sel     (sw[2:0]),
        .soft_hard   (sw[3]),
        .bypass      (sw[5]),
        .status_led  (status_led),
        .test_en     (sw[7]),
        .test_done   (test_done),
        .test_pass   (test_pass),
        .test_so     (test_so),
        .audio_l_pwm (audio_l_pwm),
        .audio_r_pwm (audio_r_pwm)
    );

    // -------------------------------------------------------------------- LEDs
    assign led[0]   = test_done;
    assign led[1]   = test_pass;
    assign led[2]   = test_done & ~test_pass;
    assign led[3]   = test_so;
    assign led[6:4] = 3'b000;
    assign led[7]   = mmcm_locked;
    assign led15    = status_led;

endmodule
