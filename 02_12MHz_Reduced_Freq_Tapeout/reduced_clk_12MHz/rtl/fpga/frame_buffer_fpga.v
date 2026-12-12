// ==============================================================================
// File: frame_buffer_fpga.v           (module name: frame_buffer)
// Project: SE-ASIC-001 reduced-area + DFT  /  RealDigital Boolean Board
// Standard: Verilog-2001
//
// FPGA TECHNOLOGY-MAPPING REPLACEMENT for rtl/asic/frame_buffer.v
// ------------------------------------------------------------------------------
// Why it exists:
//   The ASIC frame_buffer.v instantiates the SCL 0.8 um standard cell LTCH11
//   inside `ifdef SYNTHESIS. Vivado defines SYNTHESIS, so the ASIC file
//   elaborates to 16x17 = 272 black-box LTCH11 cells (no FPGA model exists).
//   Its simulation branch is a latch array whose gate is (~clk & we & addr==i),
//   a LUT-decoded gated clock - on an FPGA that produces glitch-prone gated
//   latch enables, so it is not safe to map it to LDCE primitives either.
//
// What it does (identical port list, identical parameters, identical
// cycle behaviour to the ASIC latch array):
//   ASIC latch array : word i is transparent while clk is LOW in a cycle where
//                      we=1 and wr_addr=i; the registered read at the next
//                      posedge therefore already sees the NEW data
//                      ("write-first" for read-during-write to same address).
//   This model       : synchronous-write LUTRAM + explicit write-first bypass
//                      on the registered read port, giving exactly that
//                      behaviour. Proven by tb/tb_fb_equiv.v (random +
//                      directed read-during-write vectors vs the ASIC model).
//
// Depth/width are taken from the same parameters (ADDR_WIDTH=4 -> 16 words,
// DATA_WIDTH=17) - the reduced-area sizes are preserved, nothing enlarged.
// This file is used ONLY in the FPGA build. The ASIC netlist continues to use
// rtl/asic/frame_buffer.v (unchanged).
// ==============================================================================
`timescale 1ns/1ps
`include "dsp_params.vh"

module frame_buffer #(
    parameter ADDR_WIDTH = `ADDR_WIDTH,
    parameter DATA_WIDTH = `DATAPATH_WIDTH,
    parameter REG_READ   = 1
)(
    input  wire                         clk,
    input  wire                         we,
    input  wire [ADDR_WIDTH-1:0]        wr_addr,
    input  wire signed [DATA_WIDTH-1:0] wr_data,
    input  wire [ADDR_WIDTH-1:0]        rd_addr,
    output wire signed [DATA_WIDTH-1:0] rd_data
);
    localparam DEPTH = (1 << ADDR_WIDTH);

    (* ram_style = "distributed" *) reg signed [DATA_WIDTH-1:0] mem [0:DEPTH-1];

    always @(posedge clk) begin
        if (we) mem[wr_addr] <= wr_data;
    end

    generate
        if (REG_READ != 0) begin : gen_reg_read
            reg signed [DATA_WIDTH-1:0] rd_data_q;
            always @(posedge clk) begin
                // write-first bypass == ASIC low-phase latch transparency
                rd_data_q <= (we && (wr_addr == rd_addr)) ? wr_data : mem[rd_addr];
            end
            assign rd_data = rd_data_q;
        end else begin : gen_comb_read
            // ASIC REG_READ=0 path is a transparent latch read; the core always
            // uses REG_READ=1. Kept for parameter completeness (read-old here).
            assign rd_data = mem[rd_addr];
        end
    endgenerate

endmodule
