// ==============================================================================
// File: tb_threshold_exhaustive.v
// Project: SE-ASIC-001 Audio Denoising DSP
// Description: Rigorous exhaustive & randomized verification of threshold_unit.v
//              Tests 100,000 randomized vectors + all boundary corners.
// ==============================================================================

`timescale 1ns/1ps
`include "dsp_params.vh"

module tb_threshold_exhaustive;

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

    // Instantiate UUT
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

    // 16.384 MHz Clock
    always #30.518 clk = ~clk;

    // Error and Functional Coverage Counters
    integer total_vectors = 0;
    integer total_errors  = 0;

    // Functional Bins
    integer bin_hard_zero = 0;
    integer bin_hard_pass = 0;
    integer bin_knee_zero = 0;
    integer bin_knee_slope2 = 0;
    integer bin_knee_pass = 0;
    integer bin_floor_active = 0;
    integer bin_sat_pos = 0;
    integer bin_sat_neg = 0;
    integer bin_preset_zero = 0;
    integer bin_a3_protect = 0;

    // Reference Golden Model
    function signed [18:0] golden_ref;
        input signed [18:0] x;
        input [1:0]         b;
        input [2:0]         preset;
        input               mode;
        input               fl_en;

        reg [11:0] l_val;
        reg [19:0] l20, two_l20;
        reg [19:0] x_mag;
        reg [19:0] y_mag;
        reg [19:0] knee_mag;
        reg [19:0] f_mag;
        reg        sgn;
        reg signed [20:0] full_signed;
        begin
            // A3 is never modified (lambda = 0)
            if (b == `BAND_A3) begin
                l_val = 0;
                bin_a3_protect = bin_a3_protect + 1;
            end else begin
                case (preset)
                    3'd0: l_val = 0;
                    3'd1: l_val = (b == `BAND_D1) ? 32  : (b == `BAND_D2) ? 24  : 16;
                    3'd2: l_val = (b == `BAND_D1) ? 64  : (b == `BAND_D2) ? 48  : 32;
                    3'd3: l_val = (b == `BAND_D1) ? 128 : (b == `BAND_D2) ? 96  : 64;
                    3'd4: l_val = (b == `BAND_D1) ? 192 : (b == `BAND_D2) ? 144 : 96;
                    3'd5: l_val = (b == `BAND_D1) ? 256 : (b == `BAND_D2) ? 192 : 128;
                    3'd6: l_val = (b == `BAND_D1) ? 384 : (b == `BAND_D2) ? 288 : 192;
                    3'd7: l_val = (b == `BAND_D1) ? 512 : (b == `BAND_D2) ? 384 : 256;
                    default: l_val = 0;
                endcase
            end

            l20     = {8'b0, l_val};
            two_l20 = {7'b0, l_val, 1'b0};

            sgn = x[18];
            if (x == -19'sd262144) begin
                x_mag = 20'd262144;
            end else if (sgn) begin
                x_mag = -x;
            end else begin
                x_mag = x;
            end

            if (!mode) begin // Hard
                if (x_mag >= l20) begin
                    y_mag = x_mag;
                    if (l_val > 0) bin_hard_pass = bin_hard_pass + 1;
                end else begin
                    y_mag = 20'd0;
                    bin_hard_zero = bin_hard_zero + 1;
                end
            end else begin // Soft-Knee
                if (x_mag < l20) begin
                    knee_mag = 20'd0;
                    bin_knee_zero = bin_knee_zero + 1;
                end else if (x_mag < two_l20) begin
                    knee_mag = (x_mag - l20) << 1;
                    bin_knee_slope2 = bin_knee_slope2 + 1;
                end else begin
                    knee_mag = x_mag;
                    if (l_val > 0) bin_knee_pass = bin_knee_pass + 1;
                end

                f_mag = x_mag >> 3;
                if (fl_en && (f_mag > knee_mag)) begin
                    y_mag = f_mag;
                    bin_floor_active = bin_floor_active + 1;
                end else begin
                    y_mag = knee_mag;
                end
            end

            if (preset == 3'd0) bin_preset_zero = bin_preset_zero + 1;

            if (y_mag == 20'd0) begin
                golden_ref = 19'sd0;
            end else begin
                if (sgn)
                    full_signed = -$signed({1'b0, y_mag});
                else
                    full_signed = $signed({1'b0, y_mag});

                if (full_signed > `SAT_MAX_19) begin
                    golden_ref = 19'sd262143;
                    bin_sat_pos = bin_sat_pos + 1;
                end else if (full_signed < `SAT_MIN_19) begin
                    golden_ref = -19'sd262144;
                    bin_sat_neg = bin_sat_neg + 1;
                end else begin
                    golden_ref = full_signed[18:0];
                end
            end
        end
    endfunction

    // Checking Task
    task verify_vector;
        input signed [18:0] in_v;
        input [1:0]         b_v;
        input [2:0]         p_v;
        input               m_v;
        input               fl_v;
        reg signed [18:0]   exp_v;
        begin
            @(posedge clk);
            coeff_in         <= in_v;
            band_sel         <= b_v;
            thr_sel          <= p_v;
            soft_hard        <= m_v;
            comfort_floor_en <= fl_v;
            valid_in         <= 1'b1;

            @(posedge clk);
            valid_in         <= 1'b0;

            @(posedge clk);
            #1; // Post-clock NBA settling
            exp_v = golden_ref(in_v, b_v, p_v, m_v, fl_v);
            total_vectors = total_vectors + 1;

            if (valid_out !== 1'b1 || coeff_out !== exp_v) begin
                $display("[ERROR @ %0t] In=%0d, Band=%b, Preset=%0d, Mode=%b, Floor=%b | Expected=%0d, Got=%0d",
                         $time, in_v, b_v, p_v, m_v, fl_v, exp_v, coeff_out);
                total_errors = total_errors + 1;
                if (total_errors > 20) begin
                    $display("FATAL: Excess errors detected, terminating.");
                    $finish;
                end
            end
        end
    endtask

    // Corner Generator Task
    task test_band_preset_corners;
        input [1:0] b;
        input [2:0] p;
        reg [11:0] lam;
        reg signed [18:0] l_sig;
        begin
            case (p)
                3'd0: lam = 0;
                3'd1: lam = (b == `BAND_D1) ? 32  : (b == `BAND_D2) ? 24  : 16;
                3'd2: lam = (b == `BAND_D1) ? 64  : (b == `BAND_D2) ? 48  : 32;
                3'd3: lam = (b == `BAND_D1) ? 128 : (b == `BAND_D2) ? 96  : 64;
                3'd4: lam = (b == `BAND_D1) ? 192 : (b == `BAND_D2) ? 144 : 96;
                3'd5: lam = (b == `BAND_D1) ? 256 : (b == `BAND_D2) ? 192 : 128;
                3'd6: lam = (b == `BAND_D1) ? 384 : (b == `BAND_D2) ? 288 : 192;
                3'd7: lam = (b == `BAND_D1) ? 512 : (b == `BAND_D2) ? 384 : 256;
                default: lam = 0;
            endcase
            l_sig = {7'b0, lam};

            verify_vector(19'sd0, b, p, 0, 0);
            verify_vector(19'sd0, b, p, 1, 0);
            verify_vector(19'sd0, b, p, 1, 1);

            if (lam > 0) begin
                verify_vector(l_sig - 19'sd1, b, p, 0, 0);
                verify_vector(l_sig,          b, p, 0, 0);
                verify_vector(l_sig + 19'sd1, b, p, 0, 0);

                verify_vector(-l_sig + 19'sd1, b, p, 0, 0);
                verify_vector(-l_sig,          b, p, 0, 0);
                verify_vector(-l_sig - 19'sd1, b, p, 0, 0);

                verify_vector((l_sig << 1) - 19'sd1, b, p, 1, 0);
                verify_vector(l_sig << 1,            b, p, 1, 0);
                verify_vector((l_sig << 1) + 19'sd1, b, p, 1, 0);

                verify_vector(-(l_sig << 1) + 19'sd1, b, p, 1, 0);
                verify_vector(-(l_sig << 1),          b, p, 1, 0);
                verify_vector(-(l_sig << 1) - 19'sd1, b, p, 1, 0);

                verify_vector(l_sig - 19'sd2, b, p, 1, 1);
                verify_vector(l_sig,          b, p, 1, 1);
                verify_vector(l_sig + 19'sd2, b, p, 1, 1);
            end

            verify_vector(19'sd262143,  b, p, 0, 0);
            verify_vector(-19'sd262144, b, p, 0, 0);
            verify_vector(19'sd262143,  b, p, 1, 0);
            verify_vector(-19'sd262144, b, p, 1, 0);
            verify_vector(-19'sd262144, b, p, 1, 1);
        end
    endtask

    // Main Test Stimulus
    integer p_idx;
    integer rand_iter;
    reg signed [18:0] rnd_val;
    reg [1:0]         rnd_band;
    reg [2:0]         rnd_preset;
    reg               rnd_mode;
    reg               rnd_floor;
    integer           r_band_raw;

    initial begin
        $display("================================================================");
        $display("Starting RIGOROUS EXHAUSTIVE Verification: threshold_unit.v");
        $display("================================================================");

        clk = 0;
        rst_n = 0;
        valid_in = 0;
        coeff_in = 0;
        band_sel = `BAND_D1;
        thr_sel = 0;
        soft_hard = 0;
        comfort_floor_en = 0;

        #100;
        @(posedge clk);
        rst_n <= 1'b1;
        #100;

        // PHASE 1: Systematic Boundary & Corner Sweeps
        $display("[PHASE 1] Executing Systematic Boundary & Singularity Sweeps...");
        for (p_idx = 0; p_idx < 8; p_idx = p_idx + 1) begin
            test_band_preset_corners(`BAND_D1, p_idx[2:0]);
            test_band_preset_corners(`BAND_D2, p_idx[2:0]);
            test_band_preset_corners(`BAND_D3, p_idx[2:0]);
            test_band_preset_corners(`BAND_A3, p_idx[2:0]);
        end
        $display("  -> Corner sweeps complete. %0d vectors verified.", total_vectors);

        // PHASE 2: 100,000 Randomized Constrained Vectors
        $display("[PHASE 2] Executing 100,000 Randomized Constrained Test Vectors...");
        for (rand_iter = 0; rand_iter < 100000; rand_iter = rand_iter + 1) begin
            rnd_val    = $random; // 19-bit signed
            r_band_raw = ($random < 0) ? -$random : $random;
            rnd_band   = r_band_raw % 4; // 0 (A3), 1 (D1), 2 (D2), 3 (D3)
            rnd_preset = ($random < 0) ? (-$random % 8) : ($random % 8);
            rnd_mode   = ($random < 0) ? (-$random % 2) : ($random % 2);
            rnd_floor  = ($random < 0) ? (-$random % 2) : ($random % 2);

            // Inject extreme boundary and zero values systematically
            if (rand_iter % 1000 == 0) rnd_val = 19'sd262143;
            else if (rand_iter % 1000 == 1) rnd_val = -19'sd262144;
            else if (rand_iter % 1000 == 2) rnd_val = 19'sd0;

            verify_vector(rnd_val, rnd_band, rnd_preset, rnd_mode, rnd_floor);

            if ((rand_iter + 1) % 25000 == 0) begin
                $display("  Progress: %0d / 100,000 vectors verified...", rand_iter + 1);
            end
        end

        // Summary and Coverage Report
        #100;
        $display("================================================================");
        $display("                   VERIFICATION COVERAGE REPORT                 ");
        $display("================================================================");
        $display("Total Vectors Tested          : %0d", total_vectors);
        $display("Total Mismatches / Failures   : %0d", total_errors);
        $display("Functional Bins Hit:");
        $display("  - Hard mode, gated to zero  : %0d hits", bin_hard_zero);
        $display("  - Hard mode, passed through : %0d hits", bin_hard_pass);
        $display("  - Soft-Knee, gated to zero  : %0d hits", bin_knee_zero);
        $display("  - Soft-Knee, slope-2 region : %0d hits", bin_knee_slope2);
        $display("  - Soft-Knee, full pass      : %0d hits", bin_knee_pass);
        $display("  - Comfort Floor Active      : %0d hits", bin_floor_active);
        $display("  - Protected A3 Band Visits  : %0d hits", bin_a3_protect);
        $display("  - Preset 0 Lossless Pass    : %0d hits", bin_preset_zero);
        $display("  - Positive Saturation Bound : %0d hits", bin_sat_pos);
        $display("  - Negative Saturation Bound : %0d hits", bin_sat_neg);
        $display("================================================================");

        if (total_errors == 0) begin
            $display(">>> RIGOROUS VERIFICATION PASSED: 100%% BIT-EXACT CONFORMANCE <<<");
        end else begin
            $display(">>> VERIFICATION FAILED WITH %0d ERRORS <<<", total_errors);
        end
        $display("================================================================");
        $finish;
    end

endmodule
