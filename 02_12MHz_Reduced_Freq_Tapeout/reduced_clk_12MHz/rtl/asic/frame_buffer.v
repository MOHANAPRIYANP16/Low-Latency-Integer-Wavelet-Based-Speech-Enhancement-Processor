// ==============================================================================
// File: frame_buffer.v
// Project: SE-ASIC-001 Rev 1.1 (Portable ASIC RTL)
// Standard: Verilog-2001
// Description: 128 x 19-bit Single-Write / Single-Read Register File Buffer.
//              Uses a glitch-free low-phase-clocked latch array (LTCH11 under
//              SYNTHESIS) with registered read output stage (Spec Sec 6.3).
//              Eliminates per-bit write-enable feedback muxes and shrinks
//              storage cells from DFFL11 (5.33) to LTCH11 (3.33).
// ==============================================================================
`timescale 1ns/1ps
`include "dsp_params.vh"

module frame_buffer #(
    parameter ADDR_WIDTH = `ADDR_WIDTH,     // 2^7 = 128 words
    parameter DATA_WIDTH = `DATAPATH_WIDTH, // 19 bits
    parameter REG_READ   = 1                // 1: Registered read output (Spec Sec 6.3)
)(
    input  wire                         clk,

    // Write Port (Port A)
    input  wire                         we,
    input  wire [ADDR_WIDTH-1:0]        wr_addr,
    input  wire signed [DATA_WIDTH-1:0] wr_data,

    // Read Port (Port B)
    input  wire [ADDR_WIDTH-1:0]        rd_addr,
    output wire signed [DATA_WIDTH-1:0] rd_data
);

    localparam DEPTH = (1 << ADDR_WIDTH);

    // Low-phase word-gated latch array: we, wr_addr, and wr_data are driven by
    // posedge-clk flops, so they are stable before clk falls; (~clk) gates the
    // write pulse cleanly during the low half-cycle and closes before posedge clk.
    wire [DEPTH-1:0] wclk;
    wire signed [DATA_WIDTH-1:0] mem_q [0:DEPTH-1];

    genvar i, b;
    generate
        for (i = 0; i < DEPTH; i = i + 1) begin : gen_word
            localparam [ADDR_WIDTH-1:0] WORD_ADDR = i;
            assign wclk[i] = (~clk) & we & (wr_addr == WORD_ADDR);
`ifdef SYNTHESIS
            for (b = 0; b < DATA_WIDTH; b = b + 1) begin : gen_bit
                LTCH11 u_latch (
                    .D  (wr_data[b]),
                    .C  (wclk[i]),
                    .Q  (mem_q[i][b]),
                    .QB ()
                );
            end
`else
            reg signed [DATA_WIDTH-1:0] mem_word;
            always @(*) begin
                if (wclk[i]) begin
                    mem_word = wr_data;
                end
            end
            assign mem_q[i] = mem_word;
`endif
        end
    endgenerate

    generate
        if (REG_READ != 0) begin : gen_reg_read
            reg signed [DATA_WIDTH-1:0] rd_data_q;
            always @(posedge clk) begin
                rd_data_q <= mem_q[rd_addr];
            end
            assign rd_data = rd_data_q;
        end else begin : gen_comb_read
            assign rd_data = mem_q[rd_addr];
        end
    endgenerate

endmodule
