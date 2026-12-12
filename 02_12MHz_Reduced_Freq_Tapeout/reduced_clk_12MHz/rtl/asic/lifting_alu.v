// ==============================================================================
// File: lifting_alu.v
// Project: SE-ASIC-001 Speech-Enhancement ASIC
// Standard: Verilog-2001
// Description: Dual-Engine 2-Stage Pipelined Forward/Inverse Integer LeGall 5/3
//              Lifting ALU (Predict + Update units) with 19-bit saturation clamps.
//              Each pipeline stage has at most one 19-bit adder and one mux level
//              per SE-ASIC-001 Rev 1.1 Section 6.4 and Section 10.1.
// ==============================================================================

`timescale 1ns/1ps
`include "dsp_params.vh"

module lifting_alu #(
    parameter DATA_WIDTH = `DATAPATH_WIDTH
)(
    input  wire                         clk,
    input  wire                         rst_n,

    // Shared transform direction (0: Forward, 1: Inverse)
    input  wire                         is_inverse,

    // Predict Engine (d[n] in Forward, x[2n+1] in Inverse) - 2-cycle latency
    input  wire                         pred_en,
    input  wire signed [DATA_WIDTH-1:0] pred_target, // Forward: x[2n+1] | Inverse: d[n]
    input  wire signed [DATA_WIDTH-1:0] pred_ref0,   // x[2n]
    input  wire signed [DATA_WIDTH-1:0] pred_ref1,   // x[2n+2]
    output reg  signed [DATA_WIDTH-1:0] pred_out,

    // Update Engine (s[n] in Forward, x[2n] in Inverse) - 2-cycle latency
    input  wire                         upd_en,
    input  wire signed [DATA_WIDTH-1:0] upd_target,  // Forward: x[2n]   | Inverse: s[n]
    input  wire signed [DATA_WIDTH-1:0] upd_ref0,    // d[n-1]
    input  wire signed [DATA_WIDTH-1:0] upd_ref1,    // d[n]
    output reg  signed [DATA_WIDTH-1:0] upd_out
);

    localparam signed [DATA_WIDTH-1:0] SAT_MAX = {1'b0, {(DATA_WIDTH-1){1'b1}}};
    localparam signed [DATA_WIDTH-1:0] SAT_MIN = {1'b1, {(DATA_WIDTH-1){1'b0}}};

    // ==========================================================================
    // Predict Engine:
    //   Stage P1: sum_even = e0 + e1
    //   Stage P2: target +/- (sum_even >>> 1), clamped to 19 bits
    // ==========================================================================
    reg signed [DATA_WIDTH:0]   p1_sum_even;
    reg signed [DATA_WIDTH-1:0] p1_target;
    reg                         p1_is_inv;
    reg                         p1_valid;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            p1_sum_even <= {(DATA_WIDTH+1){1'b0}};
            p1_target   <= {DATA_WIDTH{1'b0}};
            p1_is_inv   <= 1'b0;
            p1_valid    <= 1'b0;
        end else begin
            p1_valid <= pred_en;
            if (pred_en) begin
                p1_sum_even <= {pred_ref0[DATA_WIDTH-1], pred_ref0} +
                               {pred_ref1[DATA_WIDTH-1], pred_ref1};
                p1_target   <= pred_target;
                p1_is_inv   <= is_inverse;
            end
        end
    end

    wire signed [DATA_WIDTH-1:0] p1_avg_even = $signed(p1_sum_even[DATA_WIDTH:1]);
    wire signed [DATA_WIDTH:0]   p2_raw = p1_is_inv ?
        ({p1_target[DATA_WIDTH-1], p1_target} + {p1_avg_even[DATA_WIDTH-1], p1_avg_even}) :
        ({p1_target[DATA_WIDTH-1], p1_target} - {p1_avg_even[DATA_WIDTH-1], p1_avg_even});

    wire [1:0] p2_ovf = p2_raw[DATA_WIDTH:DATA_WIDTH-1];
    wire signed [DATA_WIDTH-1:0] p2_clamped = (p2_ovf == 2'b01) ? SAT_MAX :
                                              (p2_ovf == 2'b10) ? SAT_MIN :
                                                                  p2_raw[DATA_WIDTH-1:0];

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            pred_out <= {DATA_WIDTH{1'b0}};
        end else if (p1_valid) begin
            pred_out <= p2_clamped;
        end
    end

    // ==========================================================================
    // Update Engine:
    //   Stage U1: sum_d = d0 + d1 + 2
    //   Stage U2: target +/- (sum_d >>> 2), clamped to 19 bits
    // ==========================================================================
    reg signed [DATA_WIDTH+1:0] u1_sum_d;
    reg signed [DATA_WIDTH-1:0] u1_target;
    reg                         u1_is_inv;
    reg                         u1_valid;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            u1_sum_d  <= {(DATA_WIDTH+2){1'b0}};
            u1_target <= {DATA_WIDTH{1'b0}};
            u1_is_inv <= 1'b0;
            u1_valid  <= 1'b0;
        end else begin
            u1_valid <= upd_en;
            if (upd_en) begin
                u1_sum_d  <= {{2{upd_ref0[DATA_WIDTH-1]}}, upd_ref0} +
                             {{2{upd_ref1[DATA_WIDTH-1]}}, upd_ref1} +
                             21'sd2;
                u1_target <= upd_target;
                u1_is_inv <= is_inverse;
            end
        end
    end

    wire signed [DATA_WIDTH-1:0] u1_avg_d = $signed(u1_sum_d[DATA_WIDTH+1:2]);
    wire signed [DATA_WIDTH:0]   u2_raw = u1_is_inv ?
        ({u1_target[DATA_WIDTH-1], u1_target} - {u1_avg_d[DATA_WIDTH-1], u1_avg_d}) :
        ({u1_target[DATA_WIDTH-1], u1_target} + {u1_avg_d[DATA_WIDTH-1], u1_avg_d});

    wire [1:0] u2_ovf = u2_raw[DATA_WIDTH:DATA_WIDTH-1];
    wire signed [DATA_WIDTH-1:0] u2_clamped = (u2_ovf == 2'b01) ? SAT_MAX :
                                              (u2_ovf == 2'b10) ? SAT_MIN :
                                                                  u2_raw[DATA_WIDTH-1:0];

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            upd_out <= {DATA_WIDTH{1'b0}};
        end else if (u1_valid) begin
            upd_out <= u2_clamped;
        end
    end

endmodule
