// ==============================================================================
// File: hpf_dc_blocker.v
// Project: SE-ASIC-001 / Boolean FPGA
// Standard: Verilog-2001
// Description: 1st-order High-Pass DC-Blocking filter for I2S MEMS Microphones.
//              Eliminates microphone hardware DC bias and low-frequency rumble
//              (< 20 Hz) so that quiet pauses settle to TRUE ZERO.
// ==============================================================================

module hpf_dc_blocker #(
    parameter DATA_WIDTH = 19
)(
    input  wire                         clk,
    input  wire                         rst_n,
    input  wire                         valid_in,
    input  wire signed [DATA_WIDTH-1:0] data_in,

    output reg                          valid_out,
    output reg  signed [DATA_WIDTH-1:0] data_out
);

    // Internal 24-bit extended precision for accumulator
    reg signed [23:0] x_prev;
    reg signed [23:0] y_acc;

    wire signed [23:0] x_ext = {{ (24-DATA_WIDTH){data_in[DATA_WIDTH-1]} }, data_in};

    // Alpha decay: y_acc - (y_acc >>> 7) corresponds to a ~20 Hz corner at 16 kHz
    wire signed [23:0] y_decay = y_acc - (y_acc >>> 7);
    wire signed [23:0] y_next  = x_ext - x_prev + y_decay;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            x_prev    <= 24'sd0;
            y_acc     <= 24'sd0;
            valid_out <= 1'b0;
            data_out  <= {DATA_WIDTH{1'b0}};
        end else begin
            valid_out <= valid_in;
            if (valid_in) begin
                x_prev <= x_ext;
                y_acc  <= y_next;

                // Clamp to DATA_WIDTH signed bounds
                if (y_next > 24'sd262143) begin
                    data_out <= 19'sd262143;
                end else if (y_next < -24'sd262144) begin
                    data_out <= -19'sd262144;
                end else begin
                    data_out <= y_next[DATA_WIDTH-1:0];
                end
            end
        end
    end

endmodule
