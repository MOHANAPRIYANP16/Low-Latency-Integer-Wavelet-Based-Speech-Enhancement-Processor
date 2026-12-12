// ==============================================================================
// File: threshold_unit.v
// Project: SE-ASIC-001 Speech-Enhancement ASIC
// Standard: Verilog-2001
// Description: Streaming Wavelet Threshold Unit with Preset ROM, Hard,
//              Soft-Knee, and Continuous Comfort-Floor Modes.
//              PIPELINED=1: 2-stage pipeline (legacy/unit test compatibility).
//              PIPELINED=2: 3-stage pipeline (SCL 0.8um timing closure, Sec 10.1).
// ==============================================================================

`timescale 1ns/1ps
`include "dsp_params.vh"

module threshold_unit #(
    parameter DATA_WIDTH = `DATAPATH_WIDTH,
    parameter PIPELINED  = 1 // 1: 2-stage, 2: 3-stage (<=1 adder+mux per stage)
)(
    input  wire                         clk,
    input  wire                         rst_n,

    // Control & Configuration
    input  wire [2:0]                   thr_sel,          // Preset select 0..7
    input  wire                         soft_hard,        // 0: Hard, 1: Soft-Knee
    input  wire                         comfort_floor_en, // Optional comfort floor enable

    // Optional Autonomous Noise Tracker Override (disabled in ASIC Rev 1.1)
    input  wire                         auto_track_en,
    input  wire [11:0]                  auto_lambda_d1,
    input  wire [11:0]                  auto_lambda_d2,
    input  wire [11:0]                  auto_lambda_d3,

    // Streaming Data Interface
    input  wire                         valid_in,
    input  wire [1:0]                   band_sel,         // BAND_D1, BAND_D2, BAND_D3, BAND_A3
    input  wire signed [DATA_WIDTH-1:0] coeff_in,

    output reg                          valid_out,
    output reg  signed [DATA_WIDTH-1:0] coeff_out
);

    // --------------------------------------------------------------------------
    // 1. Threshold Preset ROM (Combinational Constant Lookup: 3x8x12 + floor flag)
    // --------------------------------------------------------------------------
    reg [11:0] lambda_d1;
    reg [11:0] lambda_d2;
    reg [11:0] lambda_d3;
    reg        preset_floor_flag;

    always @(*) begin
        case (thr_sel)
            3'b000: begin // Preset 0: Lossless bypass (all thresholds 0)
                lambda_d3 = 12'd0;    lambda_d2 = 12'd0;    lambda_d1 = 12'd0;
                preset_floor_flag = 1'b0;
            end
            3'b001: begin // Preset 1
                lambda_d3 = 12'd16;   lambda_d2 = 12'd24;   lambda_d1 = 12'd32;
                preset_floor_flag = 1'b0;
            end
            3'b010: begin // Preset 2
                lambda_d3 = 12'd32;   lambda_d2 = 12'd48;   lambda_d1 = 12'd64;
                preset_floor_flag = 1'b0;
            end
            3'b011: begin // Preset 3
                lambda_d3 = 12'd64;   lambda_d2 = 12'd96;   lambda_d1 = 12'd128;
                preset_floor_flag = 1'b0;
            end
            3'b100: begin // Preset 4
                lambda_d3 = 12'd96;   lambda_d2 = 12'd144;  lambda_d1 = 12'd192;
                preset_floor_flag = 1'b0;
            end
            3'b101: begin // Preset 5
                lambda_d3 = 12'd128;  lambda_d2 = 12'd192;  lambda_d1 = 12'd256;
                preset_floor_flag = 1'b0;
            end
            3'b110: begin // Preset 6
                lambda_d3 = 12'd192;  lambda_d2 = 12'd288;  lambda_d1 = 12'd384;
                preset_floor_flag = 1'b0;
            end
            3'b111: begin // Preset 7
                lambda_d3 = 12'd256;  lambda_d2 = 12'd384;  lambda_d1 = 12'd512;
                preset_floor_flag = 1'b0;
            end
            default: begin
                lambda_d3 = 12'd0;    lambda_d2 = 12'd0;    lambda_d1 = 12'd0;
                preset_floor_flag = 1'b0;
            end
        endcase
    end

    // Ensure Preset 0 is always bit-exact even if auto_track_en is asserted externally
    wire        effective_auto_en   = auto_track_en && (thr_sel != 3'b000);
    wire [11:0] effective_lambda_d1 = effective_auto_en ? auto_lambda_d1 : lambda_d1;
    wire [11:0] effective_lambda_d2 = effective_auto_en ? auto_lambda_d2 : lambda_d2;
    wire [11:0] effective_lambda_d3 = effective_auto_en ? auto_lambda_d3 : lambda_d3;

    reg [11:0] lambda_active;
    always @(*) begin
        case (band_sel)
            `BAND_D1: lambda_active = effective_lambda_d1;
            `BAND_D2: lambda_active = effective_lambda_d2;
            `BAND_D3: lambda_active = effective_lambda_d3;
            default:  lambda_active = 12'd0; // BAND_A3 (protected, never modified)
        endcase
    end

    wire floor_en = soft_hard && (comfort_floor_en || preset_floor_flag);

    // --------------------------------------------------------------------------
    // 2. Stage 1: Absolute Magnitude (20-bit) & Control Latch
    // --------------------------------------------------------------------------
    wire               sign_raw      = coeff_in[DATA_WIDTH-1];
    wire signed [19:0] coeff_ext_raw = {{(20-DATA_WIDTH){coeff_in[DATA_WIDTH-1]}}, coeff_in};
    wire signed [19:0] mag_signed    = sign_raw ? (-coeff_ext_raw) : coeff_ext_raw;
    wire [19:0]        mag_raw       = mag_signed[19:0];

    localparam signed [20:0] CLAMP_MAX =  (21'sd1 <<< (DATA_WIDTH - 1)) - 21'sd1;
    localparam signed [20:0] CLAMP_MIN = -(21'sd1 <<< (DATA_WIDTH - 1));

    reg        s1_valid;
    reg        s1_sign;
    reg [19:0] s1_mag;
    reg [19:0] s1_lambda;
    reg [19:0] s1_two_lambda;
    reg        s1_floor_en;
    reg        s1_soft_hard;

    generate
        if (PIPELINED >= 1) begin : gen_s1_reg
            always @(posedge clk or negedge rst_n) begin
                if (!rst_n) begin
                    s1_valid      <= 1'b0;
                    s1_sign       <= 1'b0;
                    s1_mag        <= 20'd0;
                    s1_lambda     <= 20'd0;
                    s1_two_lambda <= 20'd0;
                    s1_floor_en   <= 1'b0;
                    s1_soft_hard  <= 1'b0;
                end else begin
                    s1_valid      <= valid_in;
                    s1_sign       <= sign_raw;
                    s1_mag        <= mag_raw;
                    s1_lambda     <= {8'b0, lambda_active};
                    s1_two_lambda <= {7'b0, lambda_active, 1'b0};
                    s1_floor_en   <= floor_en;
                    s1_soft_hard  <= soft_hard;
                end
            end
        end else begin : gen_s1_comb
            always @(*) begin
                s1_valid      = valid_in;
                s1_sign       = sign_raw;
                s1_mag        = mag_raw;
                s1_lambda     = {8'b0, lambda_active};
                s1_two_lambda = {7'b0, lambda_active, 1'b0};
                s1_floor_en   = floor_en;
                s1_soft_hard  = soft_hard;
            end
        end
    endgenerate

    // --------------------------------------------------------------------------
    // 3. Stage 2 Comb: Hard / Soft-Knee Thresholding
    // --------------------------------------------------------------------------
    wire [19:0] s2_diff_x2 = (s1_mag - s1_lambda) << 1;
    reg  [19:0] s2_thresh_mag;
    always @(*) begin
        if (!s1_soft_hard) begin
            s2_thresh_mag = (s1_mag >= s1_lambda) ? s1_mag : 20'd0;
        end else begin
            if (s1_mag < s1_lambda)
                s2_thresh_mag = 20'd0;
            else if (s1_mag < s1_two_lambda)
                s2_thresh_mag = s2_diff_x2;
            else
                s2_thresh_mag = s1_mag;
        end
    end

    wire [19:0] s2_floor_mag = s1_mag >> 3;

    // --------------------------------------------------------------------------
    // 4. Optional Stage 2 Register (PIPELINED=2) & Stage 3 Comfort Floor / Sign Clamp
    // --------------------------------------------------------------------------
    generate
        if (PIPELINED >= 2) begin : gen_3stage
            reg        s2_valid_q;
            reg        s2_sign_q;
            reg        s2_floor_en_q;
            reg [19:0] s2_thresh_mag_q;
            reg [19:0] s2_floor_mag_q;

            always @(posedge clk or negedge rst_n) begin
                if (!rst_n) begin
                    s2_valid_q      <= 1'b0;
                    s2_sign_q       <= 1'b0;
                    s2_floor_en_q   <= 1'b0;
                    s2_thresh_mag_q <= 20'd0;
                    s2_floor_mag_q  <= 20'd0;
                end else begin
                    s2_valid_q      <= s1_valid;
                    s2_sign_q       <= s1_sign;
                    s2_floor_en_q   <= s1_floor_en;
                    s2_thresh_mag_q <= s2_thresh_mag;
                    s2_floor_mag_q  <= s2_floor_mag;
                end
            end

            wire [19:0] s3_final_mag = (s2_floor_en_q && (s2_floor_mag_q > s2_thresh_mag_q)) ?
                                       s2_floor_mag_q : s2_thresh_mag_q;
            wire signed [20:0] s3_signed = (s3_final_mag == 20'd0) ? 21'sd0 :
                                           (s2_sign_q) ? -$signed({1'b0, s3_final_mag}) :
                                                          $signed({1'b0, s3_final_mag});
            reg signed [DATA_WIDTH-1:0] s3_clamped;
            always @(*) begin
                if (s3_signed > CLAMP_MAX)
                    s3_clamped = CLAMP_MAX[DATA_WIDTH-1:0];
                else if (s3_signed < CLAMP_MIN)
                    s3_clamped = CLAMP_MIN[DATA_WIDTH-1:0];
                else
                    s3_clamped = s3_signed[DATA_WIDTH-1:0];
            end

            always @(posedge clk or negedge rst_n) begin
                if (!rst_n) begin
                    valid_out <= 1'b0;
                    coeff_out <= {DATA_WIDTH{1'b0}};
                end else begin
                    valid_out <= s2_valid_q;
                    coeff_out <= s3_clamped;
                end
            end
        end else begin : gen_2stage
            wire [19:0] s2_final_mag = (s1_floor_en && (s2_floor_mag > s2_thresh_mag)) ?
                                       s2_floor_mag : s2_thresh_mag;
            wire signed [20:0] s2_signed_result = (s2_final_mag == 20'd0) ? 21'sd0 :
                                                  (s1_sign) ? -$signed({1'b0, s2_final_mag}) :
                                                               $signed({1'b0, s2_final_mag});
            reg signed [DATA_WIDTH-1:0] s2_clamped;
            always @(*) begin
                if (s2_signed_result > CLAMP_MAX)
                    s2_clamped = CLAMP_MAX[DATA_WIDTH-1:0];
                else if (s2_signed_result < CLAMP_MIN)
                    s2_clamped = CLAMP_MIN[DATA_WIDTH-1:0];
                else
                    s2_clamped = s2_signed_result[DATA_WIDTH-1:0];
            end

            always @(posedge clk or negedge rst_n) begin
                if (!rst_n) begin
                    valid_out <= 1'b0;
                    coeff_out <= {DATA_WIDTH{1'b0}};
                end else begin
                    valid_out <= s1_valid;
                    coeff_out <= s2_clamped;
                end
            end
        end
    endgenerate

endmodule
