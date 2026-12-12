// ==============================================================================
// File: sim_fpga_prims.v
// Description: Behavioral Xilinx Spartan-7 primitive models (MMCME2_BASE, BUFG)
//              used ONLY by Icarus Verilog simulation of boolean_top.v.
//              Vivado synthesis uses native silicon primitives.
// ==============================================================================
`timescale 1ns/1ps

module BUFG (
    input  wire I,
    output wire O
);
    assign O = I;
endmodule

module MMCME2_BASE #(
    parameter BANDWIDTH          = "OPTIMIZED",
    parameter CLKFBOUT_MULT_F    = 29.000,
    parameter CLKFBOUT_PHASE     = 0.000,
    parameter CLKIN1_PERIOD      = 10.000,
    parameter CLKOUT0_DIVIDE_F   = 59.000,
    parameter CLKOUT0_DUTY_CYCLE = 0.500,
    parameter CLKOUT0_PHASE      = 0.000,
    parameter DIVCLK_DIVIDE      = 3,
    parameter REF_JITTER1        = 0.010,
    parameter STARTUP_WAIT       = "FALSE"
)(
    input  wire CLKIN1,
    input  wire CLKFBIN,
    input  wire PWRDWN,
    input  wire RST,
    output wire CLKFBOUT,
    output reg  CLKOUT0,
    output reg  LOCKED
);
    // Output period from the instance parameters (this build: 100 * 9 / (1 * 75) = 12 MHz)
    localparam real HALF_PER_NS = (CLKIN1_PERIOD * DIVCLK_DIVIDE * CLKOUT0_DIVIDE_F) / (2.0 * CLKFBOUT_MULT_F);

    assign CLKFBOUT = CLKIN1;

    initial begin
        CLKOUT0 = 1'b0;
        LOCKED  = 1'b0;
        #200;
        LOCKED  = 1'b1;
    end

    always begin
        if (RST || PWRDWN) begin
            CLKOUT0 = 1'b0;
            LOCKED  = 1'b0;
            @(negedge (RST || PWRDWN));
            #200;
            LOCKED  = 1'b1;
        end else begin
            #(HALF_PER_NS) CLKOUT0 = ~CLKOUT0;
        end
    end
endmodule
