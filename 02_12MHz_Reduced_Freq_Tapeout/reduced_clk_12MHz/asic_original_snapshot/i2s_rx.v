// ==============================================================================
// File: i2s_rx.v
// Project: SE-ASIC-001 / Boolean FPGA
// Standard: Verilog-2001
// Description: Philips I2S Receiver (16-bit mono, Left channel WS=0, MSB first).
//              2-FF synchronizer on SD_IN; samples on BCLK rising during ticks 1..16;
//              sign-extends to 19 bits and emits rx_valid at tick 17.
//              Right slot is ignored per REQ-F-01 and Spec Sec 6.2.
// ==============================================================================

`timescale 1ns/1ps
`include "dsp_params.vh"

module i2s_rx #(
    parameter DATA_WIDTH = `DATAPATH_WIDTH
)(
    input  wire                         clk,       // Core system clock (16.384 MHz)
    input  wire                         rst_n,     // Active-low reset
    input  wire                         bclk_rise, // 1-cycle strobe on BCLK rising edge
    input  wire [5:0]                   tick_cnt,  // 0..63 BCLK tick index
    input  wire                         sd_in,     // Asynchronous serial data from mic

    output reg                          rx_valid,  // 1-cycle strobe when sample ready (tick 17)
    output reg  signed [DATA_WIDTH-1:0] rx_data    // 16-bit sample sign-extended to 19 bits
);

    // 2-FF Synchronizer on asynchronous serial input SD_IN (Spec Sec 6.1)
    reg sd_sync_0, sd_sync_1;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            sd_sync_0 <= 1'b0;
            sd_sync_1 <= 1'b0;
        end else begin
            sd_sync_0 <= sd_in;
            sd_sync_1 <= sd_sync_0;
        end
    end

    // 16-bit Serial Shift Register (Left slot only: ticks 1..16)
    reg [15:0] shift_reg;
    wire signed [DATA_WIDTH-1:0] rx_data_ext;
    generate
        if (DATA_WIDTH > 16) begin : gen_ext
            assign rx_data_ext = {{(DATA_WIDTH-16){shift_reg[15]}}, shift_reg};
        end else begin : gen_no_ext
            assign rx_data_ext = shift_reg[15:0];
        end
    endgenerate

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            shift_reg <= 16'd0;
            rx_valid  <= 1'b0;
            rx_data   <= {DATA_WIDTH{1'b0}};
        end else begin
            rx_valid <= 1'b0;

            if (bclk_rise) begin
                if (tick_cnt >= 6'd1 && tick_cnt <= 6'd16) begin
                    shift_reg <= {shift_reg[14:0], sd_sync_1};
                end else if (tick_cnt == 6'd17) begin
                    rx_data  <= rx_data_ext;
                    rx_valid <= 1'b1;
                end
            end
        end
    end

endmodule
