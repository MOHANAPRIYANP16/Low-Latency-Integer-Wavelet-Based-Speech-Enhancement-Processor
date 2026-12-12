
`timescale 1ns/1ps
`include "dsp_params.vh"

module test_3cycle_opt;
    reg clk, rst_n, start;
    reg [6:0] rd_addr;
    wire signed [18:0] rd_data;
    reg we;
    reg [6:0] wr_addr;
    reg signed [18:0] wr_data;

    reg signed [18:0] mem [0:127];
    assign rd_data = mem[rd_addr];
    always @(posedge clk) if (we) mem[wr_addr] <= wr_data;

    reg op_is_update, is_inverse;
    reg signed [18:0] target_reg, ref0_reg;
    wire signed [18:0] alu_result;

    lifting_alu u_alu (
        .clk(clk), .rst_n(rst_n),
        .op_is_update(op_is_update), .is_inverse(is_inverse),
        .in_target(target_reg), .in_ref0(ref0_reg), .in_ref1(rd_data),
        .out_result(alu_result)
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
            cycle_counter <= 0;
        end else if (start && phase == 0) begin
            phase <= 1; step <= 0; sub <= 0;
            rd_addr <= 7'd1; // request x[1]
            cycle_counter <= 0;
        end else if (phase >= 1 && phase <= 4) begin
            cycle_counter <= cycle_counter + 1;
            we <= 0;
            case (phase)
                // 1: FWD_PREDICT (3 cycles/step)
                1: begin
                    op_is_update <= 0; is_inverse <= 0;
                    case (sub)
                        0: begin
                            target_reg <= rd_data; // x[2n+1]
                            rd_addr <= idx_2n;     // request x[2n]
                            sub <= 1;
                        end
                        1: begin
                            ref0_reg <= rd_data;   // x[2n]
                            rd_addr <= idx_2n2;    // request x[2n+2]
                            sub <= 2;
                        end
                        2: begin
                            // rd_data is x[2n+2] -> alu_result valid now!
                            we <= 1;
                            wr_addr <= idx_2n1;
                            wr_data <= alu_result; // write d[n] to 2n+1

                            sub <= 0;
                            if (step == 63) begin
                                step <= 0;
                                phase <= 2;
                                rd_addr <= 7'd0; // pre-request x[0]
                            end else begin
                                step <= step + 1;
                                rd_addr <= {step + 6'd1, 1'b1}; // pre-request next x[2n+1]
                            end
                        end
                    endcase
                end

                // 2: FWD_UPDATE (3 cycles/step)
                2: begin
                    op_is_update <= 1; is_inverse <= 0;
                    case (sub)
                        0: begin
                            target_reg <= rd_data; // x[2n]
                            rd_addr <= idx_d_prev;  // request d[n-1]
                            sub <= 1;
                        end
                        1: begin
                            ref0_reg <= rd_data;   // d[n-1]
                            rd_addr <= idx_2n1;    // request d[n]
                            sub <= 2;
                        end
                        2: begin
                            we <= 1;
                            wr_addr <= idx_2n;
                            wr_data <= alu_result; // write s[n] to 2n

                            sub <= 0;
                            if (step == 63) begin
                                step <= 0;
                                phase <= 3;
                                rd_addr <= 7'd0; // pre-request s[0]
                            end else begin
                                step <= step + 1;
                                rd_addr <= {step + 6'd1, 1'b0}; // pre-request next x[2n]
                            end
                        end
                    endcase
                end

                // 3: INV_UPDATE (3 cycles/step)
                3: begin
                    op_is_update <= 1; is_inverse <= 1;
                    case (sub)
                        0: begin
                            target_reg <= rd_data; // s[n]
                            rd_addr <= idx_d_prev;  // request d[n-1]
                            sub <= 1;
                        end
                        1: begin
                            ref0_reg <= rd_data;   // d[n-1]
                            rd_addr <= idx_2n1;    // request d[n]
                            sub <= 2;
                        end
                        2: begin
                            we <= 1;
                            wr_addr <= idx_2n;
                            wr_data <= alu_result; // write restored x[2n] to 2n

                            sub <= 0;
                            if (step == 63) begin
                                step <= 0;
                                phase <= 4;
                                rd_addr <= 7'd1; // pre-request d[0]
                            end else begin
                                step <= step + 1;
                                rd_addr <= {step + 6'd1, 1'b0}; // pre-request next s[n]
                            end
                        end
                    endcase
                end

                // 4: INV_PREDICT (3 cycles/step)
                4: begin
                    op_is_update <= 0; is_inverse <= 1;
                    case (sub)
                        0: begin
                            target_reg <= rd_data; // d[n]
                            rd_addr <= idx_2n;     // request restored x[2n]
                            sub <= 1;
                        end
                        1: begin
                            ref0_reg <= rd_data;   // x[2n]
                            rd_addr <= idx_2n2;    // request restored x[2n+2]
                            sub <= 2;
                        end
                        2: begin
                            we <= 1;
                            wr_addr <= idx_2n1;
                            wr_data <= alu_result; // write restored x[2n+1] to 2n+1

                            sub <= 0;
                            if (step == 63) begin
                                step <= 0;
                                phase <= 5; // done
                            end else begin
                                step <= step + 1;
                                rd_addr <= {step + 6'd1, 1'b1}; // pre-request next d[n]
                            end
                        end
                    endcase
                end
            endcase
        end
    end

    reg signed [18:0] orig [0:127];
    integer i, mismatches;

    initial begin
        clk = 0; rst_n = 0; start = 0;
        #20 rst_n = 1;

        // Test with random signed audio values
        for (i = 0; i < 128; i = i + 1) begin
            orig[i] = $random % 32768;
            mem[i] = orig[i];
        end

        #20;
        @(posedge clk);
        start <= 1;
        @(posedge clk);
        start <= 0;

        wait (phase == 5);
        #100;

        mismatches = 0;
        for (i = 0; i < 128; i = i + 1) begin
            if (mem[i] !== orig[i]) begin
                $display("Mismatch @ %0d: Orig=%0d, Reconstructed=%0d", i, orig[i], mem[i]);
                mismatches = mismatches + 1;
            end
        end
        $display("=================================================");
        $display("Total burst execution cycles: %0d cycles", cycle_counter);
        $display("Total mismatches: %0d / 128", mismatches);
        if (mismatches == 0 && cycle_counter <= 800) begin
            $display(">>> SUCCESS: 100%% PERFECT BIT-EXACT RECONSTRUCTION IN %0d CYCLES! <<<", cycle_counter);
        end
        $display("=================================================");
        $finish;
    end
endmodule
