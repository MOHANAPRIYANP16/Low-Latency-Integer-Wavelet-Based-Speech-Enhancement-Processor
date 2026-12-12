// ==============================================================================
// File: noise_tracker.v
// Project: SE-ASIC-001 Speech-Enhancement ASIC / Boolean FPGA
// Standard: Verilog-2001
// Description: Multiplierless Autonomous Minimum Statistics Noise Floor Tracker
//              with Cross-Band Energy Ratio Voice Activity Detector (VAD).
//              Autonomously tracks ambient acoustic noise per subband (D1, D2, D3)
//              and generates optimal universal wavelet thresholds (lambda1, lambda2, lambda3).
// ==============================================================================

`include "dsp_params.vh"

module noise_tracker #(
    parameter DATA_WIDTH = `DATAPATH_WIDTH
)(
    input  wire                         clk,
    input  wire                         rst_n,

    // Enable / Control
    input  wire                         enable,       // 1: Active tracking, 0: Reset/Hold

    // In-Flight Subband Energy Observation (Tapped from Forward DWT writes)
    input  wire                         fwd_sample_valid,
    input  wire [1:0]                   fwd_band,     // BAND_D1, BAND_D2, BAND_D3, BAND_A3
    input  wire signed [DATA_WIDTH-1:0] fwd_sample_data,

    // Frame Boundary Event (Triggers VAD decision and threshold update)
    input  wire                         frame_calc_strobe, // Pulsed at end of Forward DWT (start of THRESHOLD)

    // Autonomous Subband Threshold Outputs (12 bits unsigned)
    output wire [11:0]                  auto_lambda_d1,
    output wire [11:0]                  auto_lambda_d2,
    output wire [11:0]                  auto_lambda_d3,

    // Status & Diagnostics
    output reg                          vad_speech_active,
    output wire [11:0]                  noise_floor_d1,
    output wire [11:0]                  noise_floor_d2,
    output wire [11:0]                  noise_floor_d3
);

    // --------------------------------------------------------------------------
    // 1. Absolute Magnitude Computation (20 bits)
    // --------------------------------------------------------------------------
    wire sign_bit = fwd_sample_data[DATA_WIDTH-1];
    wire signed [19:0] sample_ext = {{1{sign_bit}}, fwd_sample_data};
    wire [19:0] abs_val = sign_bit ? (-sample_ext) : sample_ext;

    // --------------------------------------------------------------------------
    // 2. In-Flight Subband Energy Accumulators
    // --------------------------------------------------------------------------
    reg [24:0] acc_d1; // 64 samples
    reg [23:0] acc_d2; // 32 samples
    reg [22:0] acc_d3; // 16 samples
    reg [22:0] acc_a3; // 16 samples

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            acc_d1 <= 25'd0;
            acc_d2 <= 24'd0;
            acc_d3 <= 22'd0;
            acc_a3 <= 22'd0;
        end else if (frame_calc_strobe) begin
            // Clear accumulators for next frame
            acc_d1 <= 25'd0;
            acc_d2 <= 24'd0;
            acc_d3 <= 22'd0;
            acc_a3 <= 22'd0;
        end else if (fwd_sample_valid) begin
            case (fwd_band)
                `BAND_D1: acc_d1 <= acc_d1 + {5'd0, abs_val};
                `BAND_D2: acc_d2 <= acc_d2 + {4'd0, abs_val};
                `BAND_D3: acc_d3 <= acc_d3 + {2'd0, abs_val};
                `BAND_A3: acc_a3 <= acc_a3 + {2'd0, abs_val};
            endcase
        end
    end

    // --------------------------------------------------------------------------
    // 3. Multiplierless Average Magnitude per Subband (Bit Shifts)
    // --------------------------------------------------------------------------
    // D1: 64 samples  => acc_d1 >> 6
    // D2: 32 samples  => acc_d2 >> 5
    // D3: 16 samples  => acc_d3 >> 4
    // A3: 16 samples  => acc_a3 >> 4
    wire [18:0] mean_d1 = acc_d1[24:6];
    wire [18:0] mean_d2 = acc_d2[23:5];
    wire [18:0] mean_d3 = acc_d3[22:4];
    wire [18:0] mean_a3 = acc_a3[22:4];

    // Saturate mean to 12 bits for noise floor arithmetic
    wire [11:0] mean_d1_12 = (mean_d1 > 19'd4095) ? 12'd4095 : mean_d1[11:0];
    wire [11:0] mean_d2_12 = (mean_d2 > 19'd4095) ? 12'd4095 : mean_d2[11:0];
    wire [11:0] mean_d3_12 = (mean_d3 > 19'd4095) ? 12'd4095 : mean_d3[11:0];

    // --------------------------------------------------------------------------
    // 4. Cross-Band Energy Ratio Voice Activity Detector (VAD)
    // --------------------------------------------------------------------------
    // Speech rule: Human speech fundamentals concentrate heavily in baseband A3 (0-1 kHz).
    // If mean_a3 > 4 * mean_d1 and speech amplitude exceeds background threshold (> 150),
    // voice is present: FREEZE noise floor tracking to prevent vocal formants
    // from pulling up the threshold!
    wire is_speech = (mean_a3 > {mean_d1[16:0], 2'b00}) && (mean_a3 > 19'd150);

    // --------------------------------------------------------------------------
    // 5. Asymmetric Leaky Minimum Statistics Estimator
    // --------------------------------------------------------------------------
    // - Fast attack on downward step: noise_floor -= (noise_floor - mean) >> 2 (~32ms)
    // - Slow upward leak on noise increase: noise_floor += 1 (steady ~16 LSB/s)
    // - Frozen during speech bursts (is_speech == 1)
    reg [11:0] nf_d1;
    reg [11:0] nf_d2;
    reg [11:0] nf_d3;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Default initial floor (low ambient noise ~20 LSBs)
            nf_d1             <= 12'd20;
            nf_d2             <= 12'd16;
            nf_d3             <= 12'd12;
            vad_speech_active <= 1'b0;
        end else if (!enable) begin
            nf_d1             <= 12'd20;
            nf_d2             <= 12'd16;
            nf_d3             <= 12'd12;
            vad_speech_active <= 1'b0;
        end else if (frame_calc_strobe) begin
            vad_speech_active <= is_speech;

            if (!is_speech) begin
                // Update D1 noise floor
                if (mean_d1_12 < nf_d1) begin
                    nf_d1 <= nf_d1 - ((nf_d1 - mean_d1_12) >> 2);
                end else if (nf_d1 < 12'd4000) begin
                    nf_d1 <= nf_d1 + 12'd1;
                end

                // Update D2 noise floor
                if (mean_d2_12 < nf_d2) begin
                    nf_d2 <= nf_d2 - ((nf_d2 - mean_d2_12) >> 2);
                end else if (nf_d2 < 12'd4000) begin
                    nf_d2 <= nf_d2 + 12'd1;
                end

                // Update D3 noise floor
                if (mean_d3_12 < nf_d3) begin
                    nf_d3 <= nf_d3 - ((nf_d3 - mean_d3_12) >> 2);
                end else if (nf_d3 < 12'd4000) begin
                    nf_d3 <= nf_d3 + 12'd1;
                end
            end
        end
    end

    // --------------------------------------------------------------------------
    // 6. Optimal Universal Wavelet Threshold Computation (Shift-and-Add)
    // --------------------------------------------------------------------------
    // Donoho Universal Threshold approximations:
    // lambda_D1 = 2.5 * sigma_D1 = (sigma << 1) + (sigma >> 1)
    // lambda_D2 = 2.0 * sigma_D2 = (sigma << 1)
    // lambda_D3 = 1.5 * sigma_D3 = sigma + (sigma >> 1)
    wire [12:0] raw_lambda_d1 = {nf_d1, 1'b0} + {1'b0, nf_d1[11:1]};
    wire [12:0] raw_lambda_d2 = {nf_d2, 1'b0};
    wire [12:0] raw_lambda_d3 = {1'b0, nf_d3} + {2'b0, nf_d3[11:1]};

    assign auto_lambda_d1 = (raw_lambda_d1 > 13'd4095) ? 12'd4095 : raw_lambda_d1[11:0];
    assign auto_lambda_d2 = (raw_lambda_d2 > 13'd4095) ? 12'd4095 : raw_lambda_d2[11:0];
    assign auto_lambda_d3 = (raw_lambda_d3 > 13'd4095) ? 12'd4095 : raw_lambda_d3[11:0];
    assign noise_floor_d1 = nf_d1;
    assign noise_floor_d2 = nf_d2;
    assign noise_floor_d3 = nf_d3;

endmodule
