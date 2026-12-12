// ==============================================================================
// File: tb_noise_tracker.v
// Project: SE-ASIC-001 Speech-Enhancement ASIC
// Description: Comprehensive testbench verifying Step 4B Autonomous Minimum
//              Statistics Noise Floor Tracker & Cross-Band VAD Freeze Lock.
// ==============================================================================

`timescale 1ns/1ps
`include "dsp_params.vh"

module tb_noise_tracker;

    reg clk;
    reg rst_n;
    reg enable;

    reg        fwd_sample_valid;
    reg [1:0]  fwd_band;
    reg signed [18:0] fwd_sample_data;
    reg        frame_calc_strobe;

    wire [11:0] auto_lambda_d1;
    wire [11:0] auto_lambda_d2;
    wire [11:0] auto_lambda_d3;
    wire        vad_speech_active;
    wire [11:0] noise_floor_d1;
    wire [11:0] noise_floor_d2;
    wire [11:0] noise_floor_d3;

    // Instantiate Unit Under Test
    noise_tracker #(
        .DATA_WIDTH(19)
    ) uut (
        .clk               (clk),
        .rst_n             (rst_n),
        .enable            (enable),
        .fwd_sample_valid  (fwd_sample_valid),
        .fwd_band          (fwd_band),
        .fwd_sample_data   (fwd_sample_data),
        .frame_calc_strobe (frame_calc_strobe),
        .auto_lambda_d1    (auto_lambda_d1),
        .auto_lambda_d2    (auto_lambda_d2),
        .auto_lambda_d3    (auto_lambda_d3),
        .vad_speech_active (vad_speech_active),
        .noise_floor_d1    (noise_floor_d1),
        .noise_floor_d2    (noise_floor_d2),
        .noise_floor_d3    (noise_floor_d3)
    );

    always #5 clk = ~clk;

    integer errors = 0;
    integer f;

    // Task to simulate forward DWT streaming for one 128-sample frame
    task send_synthetic_frame;
        input integer d1_amp;
        input integer d2_amp;
        input integer d3_amp;
        input integer a3_amp;
        integer k;
        begin
            // 64 D1 coefficients
            for (k = 0; k < 64; k = k + 1) begin
                @(posedge clk);
                fwd_sample_valid <= 1'b1;
                fwd_band         <= `BAND_D1;
                fwd_sample_data  <= (k % 2 == 0) ? d1_amp : -d1_amp;
            end

            // 32 D2 coefficients
            for (k = 0; k < 32; k = k + 1) begin
                @(posedge clk);
                fwd_sample_valid <= 1'b1;
                fwd_band         <= `BAND_D2;
                fwd_sample_data  <= (k % 2 == 0) ? d2_amp : -d2_amp;
            end

            // 16 D3 coefficients
            for (k = 0; k < 16; k = k + 1) begin
                @(posedge clk);
                fwd_sample_valid <= 1'b1;
                fwd_band         <= `BAND_D3;
                fwd_sample_data  <= (k % 2 == 0) ? d3_amp : -d3_amp;
            end

            // 16 A3 coefficients
            for (k = 0; k < 16; k = k + 1) begin
                @(posedge clk);
                fwd_sample_valid <= 1'b1;
                fwd_band         <= `BAND_A3;
                fwd_sample_data  <= (k % 2 == 0) ? a3_amp : -a3_amp;
            end

            @(posedge clk);
            fwd_sample_valid <= 1'b0;

            // Trigger frame calculation strobe (entering ST_THRESHOLD)
            @(posedge clk);
            frame_calc_strobe <= 1'b1;
            @(posedge clk);
            frame_calc_strobe <= 1'b0;
            @(posedge clk);
        end
    endtask

    reg [11:0] saved_nf_d1;

    initial begin
        clk = 0; rst_n = 0; enable = 1;
        fwd_sample_valid = 0; fwd_band = 0; fwd_sample_data = 0; frame_calc_strobe = 0;

        $display("================================================================");
        $display("TESTING STEP 4B: AUTONOMOUS NOISE TRACKER & CROSS-BAND VAD");
        $display("================================================================");

        #30 rst_n = 1;
        #20;

        // ----------------------------------------------------------------------
        // Test 1: Ambient Quiet Room Noise Tracking (D1=25, D2=20, D3=15, A3=25)
        // ----------------------------------------------------------------------
        $display("[SCENARIO 1] Tracking Ambient Room Noise (~25 LSBs)...");
        for (f = 0; f < 10; f = f + 1) begin
            send_synthetic_frame(25, 20, 15, 25);
        end

        $display("  Measured Noise Floor: D1=%0d, D2=%0d, D3=%0d",
                 noise_floor_d1, noise_floor_d2, noise_floor_d3);
        $display("  Auto-Computed Thresholds: lambda_D1=%0d, lambda_D2=%0d, lambda_D3=%0d",
                 auto_lambda_d1, auto_lambda_d2, auto_lambda_d3);

        if (vad_speech_active !== 1'b0) begin
            $display("[FAIL] VAD falsely flagged speech on ambient noise!");
            errors = errors + 1;
        end else begin
            $display("  [PASS] VAD correctly reports idle background noise (VAD=0).");
        end

        if (auto_lambda_d1 < 40 || auto_lambda_d1 > 75) begin
            $display("[FAIL] auto_lambda_d1 out of expected range!");
            errors = errors + 1;
        end else begin
            $display("  [PASS] Auto universal threshold lambda_D1 successfully generated.");
        end

        // ----------------------------------------------------------------------
        // Test 2: Voice Activity Lock (Loud speech vowel: A3=4000, D1=50)
        // ----------------------------------------------------------------------
        $display("\n[SCENARIO 2] Sudden Loud Speech Burst (Vocal Formant in A3=4000)...");
        saved_nf_d1 = noise_floor_d1;

        for (f = 0; f < 5; f = f + 1) begin
            send_synthetic_frame(50, 40, 30, 4000);
        end

        $display("  VAD Speech Status: %b", vad_speech_active);
        $display("  Noise Floor during speech: D1=%0d (Before speech was: %0d)",
                 noise_floor_d1, saved_nf_d1);

        if (vad_speech_active !== 1'b1) begin
            $display("[FAIL] VAD failed to detect loud speech!");
            errors = errors + 1;
        end else begin
            $display("  [PASS] Cross-band VAD instantaneously triggered voice lock (VAD=1).");
        end

        if (noise_floor_d1 !== saved_nf_d1) begin
            $display("[FAIL] Noise floor leaked upward during speech! Anti-leak lock failed.");
            errors = errors + 1;
        end else begin
            $display("  [PASS] Anti-leak lock 100%% effective: Noise floor FROZEN during speech.");
        end

        // ----------------------------------------------------------------------
        // Test 3: Fast Attack Recovery on Noise Drop (Noise drops from 25 to 4 LSBs)
        // ----------------------------------------------------------------------
        $display("\n[SCENARIO 3] Fast Attack Recovery on Background Noise Drop (Drop to 4 LSBs)...");
        for (f = 0; f < 8; f = f + 1) begin
            send_synthetic_frame(4, 4, 4, 10);
        end

        $display("  Noise Floor after fast attack: D1=%0d, D2=%0d, D3=%0d",
                 noise_floor_d1, noise_floor_d2, noise_floor_d3);
        $display("  New Auto Thresholds: lambda_D1=%0d, lambda_D2=%0d, lambda_D3=%0d",
                 auto_lambda_d1, auto_lambda_d2, auto_lambda_d3);

        if (noise_floor_d1 > 10) begin
            $display("[FAIL] Fast attack too sluggish; did not track downward quickly.");
            errors = errors + 1;
        end else begin
            $display("  [PASS] Fast attack adapted downward in under 8 frames (~64ms).");
        end

        // ----------------------------------------------------------------------
        // Final Summary
        // ----------------------------------------------------------------------
        #50;
        $display("\n================================================================");
        $display("             STEP 4B NOISE TRACKER VERIFICATION SUMMARY        ");
        $display("================================================================");
        $display("Total Test Failures: %0d", errors);
        if (errors == 0) begin
            $display(">>> SUCCESS: STEP 4B AUTONOMOUS NOISE TRACKER FULLY VERIFIED! <<<");
        end else begin
            $display(">>> FAILED WITH %0d ERRORS <<<", errors);
        end
        $display("================================================================");
        $finish;
    end

endmodule
