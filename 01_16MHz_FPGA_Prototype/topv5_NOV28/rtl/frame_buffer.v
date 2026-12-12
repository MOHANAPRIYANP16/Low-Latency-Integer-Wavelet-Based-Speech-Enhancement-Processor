// ==============================================================================
// File: frame_buffer.v
// Project: SE-ASIC-001 Speech-Enhancement ASIC / Boolean FPGA
// Standard: Verilog-2001
// Description: 128 x 19-bit Simple Dual-Port Frame Buffer with Distributed RAM.
//              Synchronous write, asynchronous combinational read.
// ==============================================================================

`include "dsp_params.vh"

module frame_buffer #(
    parameter ADDR_WIDTH = `ADDR_WIDTH,     // 2^7 = 128 words
    parameter DATA_WIDTH = `DATAPATH_WIDTH, // 19 bits
    parameter REG_READ   = 1                // 1: Registered read output (Spec Sec 6.3 Pipeline Stage 1)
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

    // 128 x 19-bit memory array (Maps to LUTRAM on Spartan-7, flop array in 0.8um ASIC)
    (* ram_style = "distributed" *) reg signed [DATA_WIDTH-1:0] mem [0:(1<<ADDR_WIDTH)-1];

    always @(posedge clk) begin
        if (we) begin
            mem[wr_addr] <= wr_data;
        end
    end

    generate
        if (REG_READ) begin : gen_reg_read
            reg signed [DATA_WIDTH-1:0] rd_data_q;
            always @(posedge clk) begin
                rd_data_q <= mem[rd_addr];
            end
            assign rd_data = rd_data_q;
        end else begin : gen_comb_read
            assign rd_data = mem[rd_addr];
        end
    endgenerate

endmodule
