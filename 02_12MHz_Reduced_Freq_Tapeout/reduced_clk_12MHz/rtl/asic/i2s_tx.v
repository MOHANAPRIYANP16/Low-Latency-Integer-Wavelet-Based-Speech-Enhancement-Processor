// ==============================================================================
// File: i2s_tx.v
// Project: SE-ASIC-001 / Boolean FPGA
// Standard: Verilog-2001
// Description: Philips I2S Transmitter (16-bit mono, Left slot, 1-bit delay).
//              Loads holding register at tick 13 with 19-to-16 saturation clamp
//              and REQ-F-09 output_valid zero-gating.
//              Loads shift register on tick 63 falling edge (when WS falls),
//              leaves 1-bit delay during tick 0, and shifts bits 15..0 on
//              BCLK falling edges at ticks 0..15 (sampled on ticks 1..16 rising).
// ==============================================================================

`timescale 1ns/1ps
`include "dsp_params.vh"

module i2s_tx #(
    parameter DATA_WIDTH = `DATAPATH_WIDTH
)(
    input  wire                         clk,           // Core system clock (16.384 MHz)
    input  wire                         rst_n,         // Active-low reset
    input  wire                         bclk_fall,     // 1-cycle strobe on BCLK falling edge
    input  wire [5:0]                   tick_cnt,      // 0..63 BCLK tick index
    input  wire                         output_valid,  // REQ-F-09: 0 until first processed frame ready
    input  wire signed [DATA_WIDTH-1:0] tx_data_19,    // 19-bit signed sample from Frame Buffer

    output reg                          sd_out,        // Serial data to DAC
    output reg  signed [15:0]           sample_out_16  // 16-bit clamped sample (for onboard PWM)
);

    // 19-bit to 16-bit Saturation Clamp (Spec Sec 4.5)
    reg signed [15:0] clamped_val;
    always @(*) begin
        if (tx_data_19 > `SAT_MAX_16) begin
            clamped_val = `SAT_MAX_16;
        end else if (tx_data_19 < `SAT_MIN_16) begin
            clamped_val = `SAT_MIN_16;
        end else begin
            clamped_val = tx_data_19[15:0];
        end
    end

    reg [15:0] tx_shift_reg;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            sd_out        <= 1'b0;
            tx_shift_reg  <= 16'd0;
            sample_out_16 <= 16'sd0;
        end else if (bclk_fall) begin
            // Load holding register at tick 13 read-ahead slot (REQ-F-09 zero-gate)
            if (tick_cnt == 6'd13) begin
                sample_out_16 <= output_valid ? clamped_val : 16'sd0;
            end

            if (tick_cnt == 6'd0) begin
                // End of tick 63 (WS just fell -> tick_cnt==0): 1-bit Philips delay during tick 0
                tx_shift_reg <= sample_out_16;
                sd_out       <= 1'b0;
            end else if (tick_cnt >= 6'd1 && tick_cnt <= 6'd16) begin
                // Ticks 1..16 falling edges drive MSB..LSB for rising-edge capture at ticks 1..16
                sd_out       <= tx_shift_reg[15];
                tx_shift_reg <= {tx_shift_reg[14:0], 1'b0};
            end else begin
                sd_out <= 1'b0;
            end
        end
    end

endmodule
