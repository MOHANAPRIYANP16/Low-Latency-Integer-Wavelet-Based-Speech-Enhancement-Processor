// ==============================================================================
// File: clk_12m_mmcm.v
// Project: SE-ASIC-001 (OS0255 submission RTL) on the RealDigital Boolean Board
// Standard: Verilog-2001
// Description: FPGA-only clock generator. 100.000 MHz board oscillator ->
//              12.000 MHz core clock = the tape-out clock of the submission
//              (03_constraints_and_config/speechasic.sdc: period 83.333 ns).
//              Same structure as intergrated_testing_asic_dft/ip/clk_16m384
//              (BUFG in, MMCME2_BASE, BUFG feedback, BUFG out); only M/D/O change:
//                PFD      = 100 MHz / 1      = 100 MHz    (10..450 OK)
//                VCO      = 100 MHz * 9.000  = 900 MHz    (600..1200 OK, -1 grade)
//                CLKOUT0  = 900 MHz / 75.000 = 12.000 MHz (exact)
//                BCLK     = CLKOUT0 / 16     = 750 kHz
//                WS / Fs  = BCLK / 64        = 11.71875 kHz
// ==============================================================================
`timescale 1ns/1ps

module clk_12m_mmcm (
    input  wire clk_in_100m,   // board oscillator, pin F14
    output wire clk_out_12m,   // 12.000 MHz, on global buffer
    output wire locked         // MMCM LOCKED (asynchronous to clk_out_12m)
);
    wire clk_in_buf;
    wire clkfb_raw, clkfb_buf;
    wire clk12_raw;

    BUFG u_bufg_clkin (.I(clk_in_100m), .O(clk_in_buf));

    MMCME2_BASE #(
        .BANDWIDTH          ("OPTIMIZED"),
        .CLKFBOUT_MULT_F    (9.000),
        .CLKFBOUT_PHASE     (0.000),
        .CLKIN1_PERIOD      (10.000),
        .CLKOUT0_DIVIDE_F   (75.000),
        .CLKOUT0_DUTY_CYCLE (0.500),
        .CLKOUT0_PHASE      (0.000),
        .DIVCLK_DIVIDE      (1),
        .REF_JITTER1        (0.010),
        .STARTUP_WAIT       ("FALSE")
    ) u_mmcm_12m (
        .CLKIN1   (clk_in_buf),
        .CLKFBIN  (clkfb_buf),
        .PWRDWN   (1'b0),
        .RST      (1'b0),
        .CLKFBOUT (clkfb_raw),
        .CLKOUT0  (clk12_raw),
        .LOCKED   (locked)
    );

    BUFG u_bufg_clkfb (.I(clkfb_raw), .O(clkfb_buf));
    BUFG u_bufg_clk12 (.I(clk12_raw), .O(clk_out_12m));

endmodule
