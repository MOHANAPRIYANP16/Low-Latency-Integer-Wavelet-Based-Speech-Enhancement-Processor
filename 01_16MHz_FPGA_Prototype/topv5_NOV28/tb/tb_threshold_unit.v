// ==============================================================================
// File: tb_threshold_unit.v
// Project: SE-ASIC-001 Speech-Enhancement ASIC
// Description: Comprehensive self-checking testbench for threshold_unit.v
// ==============================================================================

`timescale 1ns/1ps
`include "dsp_params.vh"

module tb_threshold_unit;

    reg                     clk;
    reg                     rst_n;
    reg  [2:0]              thr_sel;
    reg                     soft_hard;
    reg                     comfort_floor_en;
    reg                     valid_in;
    reg  [1:0]              band_sel;
    reg  signed [18:0]      coeff_in;

    wire                    valid_out;
    wire signed [18:0]      coeff_out;

    // Instantiate Unit Under Test (UUT)
    threshold_unit #(
        .DATA_WIDTH(19)
    ) uut (
        .clk(clk),
        .rst_n(rst_n),
        .thr_sel(thr_sel),
        .soft_hard(soft_hard),
        .comfort_floor_en(comfort_floor_en),
        .auto_track_en(1'b0),
        .auto_lambda_d1(12'd0),
        .auto_lambda_d2(12'd0),
        .auto_lambda_d3(12'd0),
        .valid_in(valid_in),
        .band_sel(band_sel),
        .coeff_in(coeff_in),
        .valid_out(valid_out),
        .coeff_out(coeff_out)
    );

    // Clock generation: 16.384 MHz (61.035 ns period -> 30.518 ns half-period)
    always #30.518 clk = ~clk;

    // Error tracking
    integer errors = 0;
    integer test_count = 0;

    // Expected value calculation function
    function signed [18:0] golden_model;
        input signed [18:0] x;
        input [1:0]         b;
        input [2:0]         preset;
        input               mode;      // 0: hard, 1: soft-knee
        input               floor_flag;

        reg [11:0] l_val;
        reg [19:0] l20, two_l20;
        reg [19:0] x_mag;
        reg [19:0] y_mag;
        reg [19:0] knee_mag;
        reg [19:0] f_mag;
        reg        sgn;
        reg signed [20:0] full_signed;
        begin
            // 1. Lookup lambda
            case (preset)
                3'd0: begin l_val = 0; end
                3'd1: begin
                    if (b == `BAND_D1) l_val = 32;
                    else if (b == `BAND_D2) l_val = 24;
                    else l_val = 16;
                end
                3'd2: begin
                    if (b == `BAND_D1) l_val = 64;
                    else if (b == `BAND_D2) l_val = 48;
                    else l_val = 32;
                end
                3'd3: begin
                    if (b == `BAND_D1) l_val = 128;
                    else if (b == `BAND_D2) l_val = 96;
                    else l_val = 64;
                end
                3'd4: begin
                    if (b == `BAND_D1) l_val = 192;
                    else if (b == `BAND_D2) l_val = 144;
                    else l_val = 96;
                end
                3'd5: begin
                    if (b == `BAND_D1) l_val = 256;
                    else if (b == `BAND_D2) l_val = 192;
                    else l_val = 128;
                end
                3'd6: begin
                    if (b == `BAND_D1) l_val = 384;
                    else if (b == `BAND_D2) l_val = 288;
                    else l_val = 192;
                end
                3'd7: begin
                    if (b == `BAND_D1) l_val = 512;
                    else if (b == `BAND_D2) l_val = 384;
                    else l_val = 256;
                end
                default: l_val = 0;
            endcase

            l20     = {8'b0, l_val};
            two_l20 = {7'b0, l_val, 1'b0};

            // 2. 20-bit absolute magnitude
            sgn = x[18];
            if (x == -19'sd262144) begin
                x_mag = 20'd262144;
            end else if (sgn) begin
                x_mag = -x;
            end else begin
                x_mag = x;
            end

            // 3. Thresholding
            if (!mode) begin // Hard
                if (x_mag >= l20)
                    y_mag = x_mag;
                else
                    y_mag = 20'd0;
            end else begin // Soft-Knee
                if (x_mag < l20)
                    knee_mag = 20'd0;
                else if (x_mag < two_l20)
                    knee_mag = (x_mag - l20) << 1;
                else
                    knee_mag = x_mag;

                // Comfort Floor
                f_mag = x_mag >> 3;
                if (floor_flag && (f_mag > knee_mag))
                    y_mag = f_mag;
                else
                    y_mag = knee_mag;
            end

            // 4. Sign and Clamp
            if (y_mag == 20'd0) begin
                golden_model = 19'sd0;
            end else begin
                if (sgn)
                    full_signed = -$signed({1'b0, y_mag});
                else
                    full_signed = $signed({1'b0, y_mag});

                if (full_signed > `SAT_MAX_19)
                    golden_model = 19'sd262143;
                else if (full_signed < `SAT_MIN_19)
                    golden_model = -19'sd262144;
                else
                    golden_model = full_signed[18:0];
            end
        end
    endfunction

    // Verification checking task
    task check_sample;
        input signed [18:0] in_val;
        input [1:0]         b;
        input [2:0]         preset;
        input               mode;
        input               floor_flag;
        reg signed [18:0]   expected;
        begin
            @(posedge clk);
            coeff_in         <= in_val;
            band_sel         <= b;
            thr_sel          <= preset;
            soft_hard        <= mode;
            comfort_floor_en <= floor_flag;
            valid_in         <= 1'b1;

            @(posedge clk);
            valid_in         <= 1'b0;

            @(posedge clk);
            #1; // Allow registered output flip-flop to settle
            expected = golden_model(in_val, b, preset, mode, floor_flag);
            test_count = test_count + 1;

            if (valid_out !== 1'b1 || coeff_out !== expected) begin
                $display("FAIL [Test %0d]: In=%0d, Band=%b, Preset=%0d, Mode=%b, Floor=%b | Expected=%0d, Got=%0d",
                         test_count, in_val, b, preset, mode, floor_flag, expected, coeff_out);
                errors = errors + 1;
            end
        end
    endtask

    // Main Test Stimulus
    integer p, m, bd;
    initial begin
        $display("----------------------------------------------------------------");
        $display("Starting Self-Checking Testbench for threshold_unit.v");
        $display("----------------------------------------------------------------");

        clk = 0;
        rst_n = 0;
        valid_in = 0;
        coeff_in = 0;
        band_sel = `BAND_D1;
        thr_sel = 0;
        soft_hard = 0;
        comfort_floor_en = 0;

        // Apply Reset
        #100;
        @(posedge clk);
        rst_n <= 1;
        #100;

        // -------------------------------------------------------------
        // TEST 1: Preset 0 (Lossless Bypass / REQ-F-05 bit-exactness)
        // -------------------------------------------------------------
        $display("[TEST 1] Testing Preset 0 (Lossless bit-exact reconstruction)...");
        check_sample(19'sd0,        `BAND_D1, 3'd0, 0, 0);
        check_sample(19'sd100,      `BAND_D1, 3'd0, 0, 0);
        check_sample(-19'sd100,     `BAND_D1, 3'd0, 0, 0);
        check_sample(19'sd32767,    `BAND_D2, 3'd0, 0, 0);
        check_sample(-19'sd32768,   `BAND_D2, 3'd0, 0, 0);
        check_sample(19'sd262143,   `BAND_D3, 3'd0, 0, 0); // Max positive
        check_sample(-19'sd262144,  `BAND_D3, 3'd0, 0, 0); // Max negative (corner case)

        // -------------------------------------------------------------
        // TEST 2: Hard Thresholding (Preset 2, Band D1: lambda = 64)
        // -------------------------------------------------------------
        $display("[TEST 2] Testing Hard Thresholding curve (Band D1, lambda=64)...");
        check_sample(19'sd0,    `BAND_D1, 3'd2, 0, 0); // Below: 0
        check_sample(19'sd30,   `BAND_D1, 3'd2, 0, 0); // Below: 0
        check_sample(-19'sd30,  `BAND_D1, 3'd2, 0, 0); // Below: 0
        check_sample(19'sd63,   `BAND_D1, 3'd2, 0, 0); // Boundary - 1: 0
        check_sample(19'sd64,   `BAND_D1, 3'd2, 0, 0); // Boundary exact: 64
        check_sample(-19'sd64,  `BAND_D1, 3'd2, 0, 0); // Boundary exact: -64
        check_sample(19'sd65,   `BAND_D1, 3'd2, 0, 0); // Above: 65
        check_sample(19'sd1000, `BAND_D1, 3'd2, 0, 0); // Well above: 1000

        // -------------------------------------------------------------
        // TEST 3: Soft-Knee Thresholding (Preset 2, Band D1: lambda = 64, 2*lambda = 128)
        // -------------------------------------------------------------
        $display("[TEST 3] Testing Soft-Knee continuous curve (lambda=64, 2*lambda=128)...");
        check_sample(19'sd0,    `BAND_D1, 3'd2, 1, 0); // < lambda: 0
        check_sample(19'sd50,   `BAND_D1, 3'd2, 1, 0); // < lambda: 0
        check_sample(19'sd64,   `BAND_D1, 3'd2, 1, 0); // = lambda: 0 (Continuous!)
        check_sample(-19'sd64,  `BAND_D1, 3'd2, 1, 0); // = -lambda: 0
        check_sample(19'sd80,   `BAND_D1, 3'd2, 1, 0); // Knee region: 2*(80 - 64) = 32
        check_sample(-19'sd80,  `BAND_D1, 3'd2, 1, 0); // Knee region negative: -32
        check_sample(19'sd128,  `BAND_D1, 3'd2, 1, 0); // = 2*lambda: 128 (Continuous!)
        check_sample(-19'sd128, `BAND_D1, 3'd2, 1, 0); // = -2*lambda: -128
        check_sample(19'sd200,  `BAND_D1, 3'd2, 1, 0); // >= 2*lambda: 200

        // -------------------------------------------------------------
        // TEST 4: Continuous Comfort Noise Floor
        // -------------------------------------------------------------
        $display("[TEST 4] Testing Continuous Comfort Noise Floor...");
        // Below lambda: floor = 40 >> 3 = 5
        check_sample(19'sd40,   `BAND_D1, 3'd2, 1, 1);
        check_sample(-19'sd40,  `BAND_D1, 3'd2, 1, 1);
        // At lambda (64): knee = 0, floor = 64 >> 3 = 8 -> output = 8
        check_sample(19'sd64,   `BAND_D1, 3'd2, 1, 1);

        // -------------------------------------------------------------
        // TEST 5: Corner Case - Negation of -262144 (20-bit guard)
        // -------------------------------------------------------------
        $display("[TEST 5] Testing extreme boundary conditions and saturation...");
        check_sample(-19'sd262144, `BAND_D1, 3'd7, 0, 0); // Hard
        check_sample(-19'sd262144, `BAND_D1, 3'd7, 1, 0); // Soft-Knee
        check_sample(-19'sd262144, `BAND_D1, 3'd7, 1, 1); // Soft-Knee + Floor
        check_sample(19'sd262143,  `BAND_D1, 3'd7, 1, 0);

        // -------------------------------------------------------------
        // TEST 6: Exhaustive Sweep across Presets, Bands, and Values
        // -------------------------------------------------------------
        $display("[TEST 6] Sweeping all Presets (0..7) and Bands (D1, D2, D3)...");
        for (p = 0; p < 8; p = p + 1) begin
            for (bd = 1; bd <= 3; bd = bd + 1) begin
                for (m = 0; m <= 1; m = m + 1) begin
                    check_sample(19'sd0,    bd[1:0], p[2:0], m[0], 0);
                    check_sample(19'sd25,   bd[1:0], p[2:0], m[0], 0);
                    check_sample(-19'sd25,  bd[1:0], p[2:0], m[0], 0);
                    check_sample(19'sd75,   bd[1:0], p[2:0], m[0], 0);
                    check_sample(19'sd300,  bd[1:0], p[2:0], m[0], 0);
                    check_sample(-19'sd300, bd[1:0], p[2:0], m[0], 0);
                    check_sample(19'sd1024, bd[1:0], p[2:0], m[0], 0);
                end
            end
        end

        // -------------------------------------------------------------
        // Final Summary
        // -------------------------------------------------------------
        #100;
        $display("----------------------------------------------------------------");
        if (errors == 0) begin
            $display(">>> ALL TESTS PASSED! (%0d vectors verified successfully) <<<", test_count);
        end else begin
            $display("TEST FAILED with %0d errors out of %0d tests.", errors, test_count);
        end
        $display("----------------------------------------------------------------");
        $finish;
    end

endmodule
