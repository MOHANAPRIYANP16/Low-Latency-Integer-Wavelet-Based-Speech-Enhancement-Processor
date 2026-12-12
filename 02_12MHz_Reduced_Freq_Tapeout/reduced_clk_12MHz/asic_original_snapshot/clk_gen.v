// ==============================================================================
// File: clk_gen.v
// Project: SE-ASIC-001 Rev 1.1 (Portable ASIC RTL)
// Standard: Verilog-2001
// Description: Synchronous I2S clock strobe and timing generator for 16.384 MHz
//              ASIC core clock. Pure 4-bit /16 counter generates 1.024 MHz BCLK
//              (exact 50% duty cycle) and 16.000 kHz WS (64 ticks/frame).
//              All FPGA 100 MHz NCO logic removed for ASIC synthesis.
// ==============================================================================
`timescale 1ns/1ps
`include "dsp_params.vh"

module clk_gen (
    input  wire        clk_core,       // 16.384 MHz ASIC core clock
    input  wire        rst_n,          // Active-low reset (async assert, sync de-assert)

    output reg         bclk_out,       // 1.024 MHz registered I2S bit clock
    output reg         ws_out,         // 16 kHz registered I2S Word Select (Low = Left)
    output reg         bclk_rise,      // 1-cycle enable on BCLK rising edge
    output reg         bclk_fall,      // 1-cycle enable on BCLK falling edge
    output reg  [5:0]  tick_cnt,       // 0..63 BCLK tick index within audio frame
    output reg         sample_start    // 1-cycle strobe at tick 0 (frame boundary)
);

    // 4-bit counter: 16 core cycles per BCLK period (Spec Sec 6.1)
    //   count 7  -> bclk_rise & bclk_out <= 1 (cycles 8..15 high)
    //   count 15 -> bclk_fall & bclk_out <= 0 (cycles 0..7  low)
    reg [3:0] div_cnt;

    always @(posedge clk_core or negedge rst_n) begin
        if (!rst_n) begin
            div_cnt      <= 4'd0;
            bclk_out     <= 1'b0;
            bclk_rise    <= 1'b0;
            bclk_fall    <= 1'b0;
            tick_cnt     <= 6'd0;
            ws_out       <= 1'b0;
            sample_start <= 1'b0;
        end else begin
            div_cnt      <= div_cnt + 4'd1;
            bclk_rise    <= 1'b0;
            bclk_fall    <= 1'b0;
            sample_start <= 1'b0;

            if (div_cnt == 4'd7) begin
                bclk_out  <= 1'b1;
                bclk_rise <= 1'b1;
            end else if (div_cnt == 4'd15) begin
                bclk_out  <= 1'b0;
                bclk_fall <= 1'b1;

                if (tick_cnt == `TICK_MAX) begin
                    tick_cnt     <= 6'd0;
                    sample_start <= 1'b1;
                    ws_out       <= 1'b0; // Left slot starts
                end else begin
                    tick_cnt <= tick_cnt + 6'd1;
                    if (tick_cnt == 6'd31) begin
                        ws_out <= 1'b1;   // Right slot starts
                    end
                end
            end
        end
    end

endmodule
