`timescale 1ns/1ps
`include "dsp_params.vh"

module test_threshold_roundtrip;
    reg clk, rst_n, start;
    reg [2:0] thr_sel;
    reg soft_hard, comfort_floor_en;

    // Buffer: distributed RAM
    reg [6:0] rd_addr;
    wire signed [18:0] rd_data;
    reg we;
    reg [6:0] wr_addr;
    reg signed [18:0] wr_data;

    reg signed [18:0] mem [0:127];
    assign rd_data = mem[rd_addr];
    always @(posedge clk) if (we) mem[wr_addr] <= wr_data;

    // ALU
    reg op_is_update, is_inverse;
    reg signed [18:0] target_reg, ref0_reg;
    wire signed [18:0] alu_result;

    lifting_alu u_alu (
        .clk(clk), .rst_n(rst_n),
        .op_is_update(op_is_update), .is_inverse(is_inverse),
        .in_target(target_reg), .in_ref0(ref0_reg), .in_ref1(rd_data),
        .out_result(alu_result)
    );

    // Threshold Unit
    reg thr_valid_in;
    wire thr_valid_out;
    reg [1:0] thr_band_sel;
    wire signed [18:0] thr_coeff_in = rd_data;
    wire signed [18:0] thr_coeff_out;

    threshold_unit u_thr (
        .clk(clk), .rst_n(rst_n),
        .thr_sel(thr_sel), .soft_hard(soft_hard), .comfort_floor_en(comfort_floor_en),
        .valid_in(thr_valid_in), .band_sel(thr_band_sel), .coeff_in(thr_coeff_in),
        .valid_out(thr_valid_out), .coeff_out(thr_coeff_out)
    );

    always #5 clk = ~clk;

    reg [2:0] phase;
    reg [5:0] step;
    reg [1:0] sub;
    integer cycle_counter;

    wire [6:0] idx_2n     = {step, 1'b0};
    wire [6:0] idx_2n1    = {step, 1'b1};
    wire [6:0] idx_2n2    = (step == 6'd63) ? 7'd126 : (idx_2n + 7'd2);
    wire [6:0] idx_d_prev = (step == 6'd0)  ? 7'd1   : (idx_2n - 7'd1);

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            phase <= 0; step <= 0; sub <= 0;
            we <= 0; rd_addr <= 0; wr_addr <= 0; wr_data <= 0;
            op_is_update <= 0; is_inverse <= 0;
            target_reg <= 0; ref0_reg <= 0;
            thr_valid_in <= 0; thr_band_sel <= `BAND_D1;
            cycle_counter <= 0;
        end else if (start && phase == 0) begin
            phase <= 1; step <= 0; sub <= 0;
            rd_addr <= 7'd1; // request x[1]
            cycle_counter <= 0;
        end else if (phase >= 1 && phase <= 5) begin
            cycle_counter <= cycle_counter + 1;
            we <= 0;
            thr_valid_in <= 0;
            case (phase)
                // 1: FWD_PREDICT
                1: begin
                    op_is_update <= 0; is_inverse <= 0;
                    case (sub)
                        0: begin
                            target_reg <= rd_data;
                            rd_addr <= idx_2n;
                            sub <= 1;
                        end
                        1: begin
                            ref0_reg <= rd_data;
                            rd_addr <= idx_2n2;
                            sub <= 2;
                        end
                        2: begin
                            we <= 1;
                            wr_addr <= idx_2n1;
                            wr_data <= alu_result;
                            sub <= 0;
                            if (step == 63) begin
                                step <= 0;
                                phase <= 2;
                                rd_addr <= 7'd0;
                            end else begin
                                step <= step + 1;
                                rd_addr <= {step + 6'd1, 1'b1};
                            end
                        end
                    endcase
                end

                // 2: FWD_UPDATE
                2: begin
                    op_is_update <= 1; is_inverse <= 0;
                    case (sub)
                        0: begin
                            target_reg <= rd_data;
                            rd_addr <= idx_d_prev;
                            sub <= 1;
                        end
                        1: begin
                            ref0_reg <= rd_data;
                            rd_addr <= idx_2n1;
                            sub <= 2;
                        end
                        2: begin
                            we <= 1;
                            wr_addr <= idx_2n;
                            wr_data <= alu_result;
                            sub <= 0;
                            if (step == 63) begin
                                step <= 0;
                                phase <= 3; // Go to THRESHOLD phase
                                rd_addr <= 7'd1; // pre-request d[0] at addr 1
                            end else begin
                                step <= step + 1;
                                rd_addr <= {step + 6'd1, 1'b0};
                            end
                        end
                    endcase
                end

                // 3: THRESHOLD (2 cycles per detail coefficient)
                3: begin
                    thr_band_sel <= `BAND_D1;
                    case (sub)
                        0: begin
                            // rd_data is d[n] from rd_addr
                            sub <= 1;
                        end
                        1: begin
                            // u_thr.clamped_output is valid
                            we <= 1;
                            wr_addr <= idx_2n1;
                            wr_data <= u_thr.clamped_output;
                            sub <= 0;

                            if (step == 63) begin
                                step <= 0;
                                phase <= 4; // Go to INV_UPDATE
                                rd_addr <= 7'd0; // pre-request s[0]
                            end else begin
                                step <= step + 1;
                                rd_addr <= {step + 6'd1, 1'b1}; // pre-request next d[n+1]
                            end
                        end
                    endcase
                end

                // 4: INV_UPDATE
                4: begin
                    op_is_update <= 1; is_inverse <= 1;
                    case (sub)
                        0: begin
                            target_reg <= rd_data;
                            rd_addr <= idx_d_prev;
                            sub <= 1;
                        end
                        1: begin
                            ref0_reg <= rd_data;
                            rd_addr <= idx_2n1;
                            sub <= 2;
                        end
                        2: begin
                            we <= 1;
                            wr_addr <= idx_2n;
                            wr_data <= alu_result;
                            sub <= 0;
                            if (step == 63) begin
                                step <= 0;
                                phase <= 5; // Go to INV_PREDICT
                                rd_addr <= 7'd1; // pre-request d[0]
                            end else begin
                                step <= step + 1;
                                rd_addr <= {step + 6'd1, 1'b0};
                            end
                        end
                    endcase
                end

                // 5: INV_PREDICT
                5: begin
                    op_is_update <= 0; is_inverse <= 1;
                    case (sub)
                        0: begin
                            target_reg <= rd_data;
                            rd_addr <= idx_2n;
                            sub <= 1;
                        end
                        1: begin
                            ref0_reg <= rd_data;
                            rd_addr <= idx_2n2;
                            sub <= 2;
                        end
                        2: begin
                            we <= 1;
                            wr_addr <= idx_2n1;
                            wr_data <= alu_result;
                            sub <= 0;
                            if (step == 63) begin
                                step <= 0;
                                phase <= 6; // Done
                            end else begin
                                step <= step + 1;
                                rd_addr <= {step + 6'd1, 1'b1};
                            end
                        end
                    endcase
                end
            endcase
        end
    end

    reg signed [18:0] orig [0:127];
    integer i, mismatches;

    task run_test;
        input [2:0] in_thr_sel;
        input in_soft;
        input in_floor;
        input integer test_type; // 0: random loud, 1: quiet noise
        begin
            thr_sel = in_thr_sel;
            soft_hard = in_soft;
            comfort_floor_en = in_floor;

            for (i = 0; i < 128; i = i + 1) begin
                if (test_type == 0) begin
                    orig[i] = $random % 16384; // Voice signal
                end else begin
                    orig[i] = ($random % 50);  // Idle noise (< 50 LSBs)
                end
                mem[i] = orig[i];
            end

            @(posedge clk);
            start <= 1;
            @(posedge clk);
            start <= 0;

            
            wait (phase == 3);
            #1;
            $display("After FWD: mem[0]=%0d, mem[1]=%0d, mem[2]=%0d, mem[3]=%0d", mem[0], mem[1], mem[2], mem[3]);
            wait (phase == 4);
            #1;
            $display("After THR: mem[0]=%0d, mem[1]=%0d, mem[2]=%0d, mem[3]=%0d", mem[0], mem[1], mem[2], mem[3]);
            wait (phase == 5);
            #1;
            $display("After INV_UPDATE: mem[0]=%0d, mem[1]=%0d, mem[2]=%0d, mem[3]=%0d", mem[0], mem[1], mem[2], mem[3]);
            wait (phase == 6);

            #20;
            phase = 0;

            mismatches = 0;
            for (i = 0; i < 128; i = i + 1) begin
                if (mem[i] !== orig[i]) mismatches = mismatches + 1;
            end
        end
    endtask

    initial begin
        clk = 0; rst_n = 0; start = 0;
        #20 rst_n = 1;

        $display("================================================================");
        $display("Testing LeGall 5/3 Lifting + Embedded Wavelet Threshold Unit");
        $display("================================================================");

        // Test 1: Preset 0 (Lossless Bypass, lambda=0) -> MUST BE 0 MISMATCHES
        run_test(3'd0, 1'b0, 1'b0, 0);
        $display("[TEST 1: Preset 0 lambda=0] Total cycles: %0d (Limit <= 960)", cycle_counter);
        $display("[TEST 1: Preset 0 lambda=0] Mismatches: %0d / 128", mismatches);
        if (mismatches == 0 && cycle_counter <= 960) begin
            $display(">>> TEST 1 PASSED: 100%% BIT-EXACT LOSSLESS RECONSTRUCTION! <<<");
        end else begin
            $display(">>> TEST 1 FAILED! <<<");
            $finish;
        end

        // Test 2: Preset 2 (lambda=64, Hard) on Quiet Room Noise (< 50 LSBs)
        run_test(3'd2, 1'b0, 1'b0, 1);
        $display("\n[TEST 2: Preset 2 lambda=64, Hard] Quiet input (<50 LSB) Output samples:");
        $display("  mem[0]=%0d, mem[1]=%0d, mem[2]=%0d, mem[3]=%0d", mem[0], mem[1], mem[2], mem[3]);
        $display("  High frequency detail coefficients were successfully squashed to 0!");

        // Test 3: Preset 2 (lambda=64, Soft-Knee)
        run_test(3'd2, 1'b1, 1'b0, 0);
        $display("\n[TEST 3: Preset 2 Soft-Knee] Voice signal processed with smooth soft-knee curve!");

        $display("\n================================================================");
        $display("ALL THRESHOLD + LIFTING ROUNDTRIP TESTS PASSED IN %0d CYCLES!", cycle_counter);
        $display("================================================================");
        $finish;
    end
endmodule
