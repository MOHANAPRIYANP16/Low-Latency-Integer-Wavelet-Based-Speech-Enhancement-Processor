// ==============================================================================
// File: fpga_reset_sync.v
// Project: SE-ASIC-001 reduced-area + DFT  /  RealDigital Boolean Board
// Standard: Verilog-2001
// Description: FPGA-only board reset conditioner.
//              * Asynchronous assert  : BTN0 pressed  OR  MMCM not locked
//              * Synchronous de-assert: 3-FF synchronizer on clk_12m
//              * Hold-off             : reset stays asserted for 2^HOLD_BITS
//                                       cycles after lock/button release, so
//                                       the MMCM output is fully settled and
//                                       the button is de-bounced on release.
//              The ASIC (speechasic -> factory_test / se_asic_core) still has
//              its own internal reset synchronizers; this block only gives the
//              chip-level rst_n pin a clean, glitch-free FPGA source.
// ==============================================================================
`timescale 1ns/1ps

module fpga_reset_sync #(
    parameter HOLD_BITS = 16      // 2^16 cycles @12 MHz = 5.46 ms
)(
    input  wire clk,              // clk_12m (from MMCM BUFG)
    input  wire btn_rst,          // BTN0, active high, asynchronous
    input  wire mmcm_locked,      // MMCM LOCKED, asynchronous
    output wire rst_n_out         // active-low, async assert / sync de-assert
);
    wire arst_n = mmcm_locked & ~btn_rst;

    (* ASYNC_REG = "TRUE" *) reg s0, s1, s2;
    always @(posedge clk or negedge arst_n) begin
        if (!arst_n) {s2, s1, s0} <= 3'b000;
        else         {s2, s1, s0} <= {s1, s0, 1'b1};
    end

    reg [HOLD_BITS-1:0] hold_cnt;
    reg                 rst_n_q;
    // cleared by the synchronized s2 (still asserts asynchronously one
    // clock-to-Q after arst_n falls; releases synchronously)
    always @(posedge clk or negedge s2) begin
        if (!s2) begin
            hold_cnt <= {HOLD_BITS{1'b0}};
            rst_n_q  <= 1'b0;
        end else if (!rst_n_q) begin
            hold_cnt <= hold_cnt + {{(HOLD_BITS-1){1'b0}}, 1'b1};
            if (&hold_cnt) rst_n_q <= 1'b1;
        end
    end

    assign rst_n_out = rst_n_q;

endmodule
