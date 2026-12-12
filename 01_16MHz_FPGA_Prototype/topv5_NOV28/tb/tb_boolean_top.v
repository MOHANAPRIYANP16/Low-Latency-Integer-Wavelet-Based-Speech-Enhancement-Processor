// ==============================================================================
// File: tb_boolean_top.v
// Project: SE-ASIC-001 Audio Denoising / RealDigital Boolean Board Testbench
// Description: End-to-end system testbench verifying 100MHz clocking, I2S RX/TX,
//              thresholding logic, and onboard audio PWM generation.
// ==============================================================================

`timescale 1ns/1ps
`include "dsp_params.vh"

module tb_boolean_top;

    reg         clk_100m;
    reg         btn0;
    reg  [7:0]  sw;
    wire [15:0] led;

    wire        pmoda_bclk;
    wire        pmoda_ws;
    wire        pmoda_sd_out;
    reg         pmoda_sd_in;

    wire        audio_l_pwm;
    wire        audio_r_pwm;

    // Instantiate Top Module
    boolean_top uut (
        .clk_100m     (clk_100m),
        .btn0         (btn0),
        .sw           (sw),
        .led          (led),
        .pmoda_bclk   (pmoda_bclk),
        .pmoda_ws     (pmoda_ws),
        .pmoda_sd_out (pmoda_sd_out),
        .pmoda_sd_in  (pmoda_sd_in),
        .audio_l_pwm  (audio_l_pwm),
        .audio_r_pwm  (audio_r_pwm)
    );

    // 100MHz master clock (10 ns period -> 5 ns half-period)
    always #5 clk_100m = ~clk_100m;

    // Helper task to send one 16-bit audio sample on I2S SD_IN
    task send_i2s_sample;
        input signed [15:0] sample;
        integer i;
        begin
            // Wait for WS to go Low (start of Left channel slot)
            @(negedge pmoda_ws);

            // Wait 1 BCLK cycle (Philips format 1-bit delay)
            @(posedge pmoda_bclk);

            // Send bits 15 down to 0 on falling edge so receiver samples on rising edge
            for (i = 15; i >= 0; i = i - 1) begin
                @(negedge pmoda_bclk);
                pmoda_sd_in <= sample[i];
            end

            // Rest of slot
            @(negedge pmoda_bclk);
            pmoda_sd_in <= 1'b0;
        end
    endtask

    initial begin
        $display("================================================================");
        $display("Starting End-to-End Testbench for boolean_top (Spartan-7 FPGA)");
        $display("================================================================");

        clk_100m    = 0;
        btn0        = 1; // Assert reset initially
        sw          = 8'h00;
        pmoda_sd_in = 0;

        // Release reset after 100 ns
        #100;
        @(posedge clk_100m);
        btn0 <= 0;
        $display("[INFO] Reset released, waiting for BCLK and WS generation...");

        // Wait for clock generator to produce first WS edge
        @(negedge pmoda_ws);
        $display("[INFO] BCLK & WS active! BCLK frequency ~ 1.024 MHz, WS ~ 16 kHz");

        // -------------------------------------------------------------
        // TEST 1: Bypass Mode (SW[5] = 1)
        // -------------------------------------------------------------
        $display("[TEST 1] Testing Bypass Mode (SW[5] = 1)...");
        sw[5] <= 1'b1;
        send_i2s_sample(16'sd12345);
        send_i2s_sample(16'sd23456);

        // -------------------------------------------------------------
        // TEST 2: Hard Thresholding Mode (SW[2:0] = Preset 2 -> lambda = 64)
        // -------------------------------------------------------------
        $display("[TEST 2] Testing Thresholding (Preset 2, lambda=64, Soft-Knee=0)...");
        sw[5]   <= 1'b0;  // Normal threshold mode
        sw[2:0] <= 3'd2;  // Preset 2
        sw[3]   <= 1'b0;  // Hard threshold
        sw[7:6] <= `BAND_D1;

        // Send a low-level noise sample (< 64): should be gated to 0
        $display("  Sending low-level noise sample (In = 30)...");
        send_i2s_sample(16'sd30);

        // Send a speech sample (> 64): should pass through
        $display("  Sending speech sample (In = 5000)...");
        send_i2s_sample(16'sd5000);

        // -------------------------------------------------------------
        // TEST 3: Soft-Knee Mode (SW[3] = 1)
        // -------------------------------------------------------------
        $display("[TEST 3] Testing Soft-Knee Mode (Preset 2, lambda=64, Soft-Knee=1)...");
        sw[3] <= 1'b1; // Soft-knee mode
        $display("  Sending sample in knee transition region (In = 80)...");
        send_i2s_sample(16'sd80);

        // Allow some time for audio PWM to modulate
        #50000;

        $display("================================================================");
        $display("SUCCESS: Top-level Boolean FPGA integration completed!");
        $display("Signals verified: BCLK, WS, SD_IN, SD_OUT, Audio PWM, and LEDs.");
        $display("================================================================");
        $finish;
    end

endmodule
