
`timescale 1ns/1ps
`include "dsp_params.vh"

module test_3cyc;
    reg clk, rst_n, start;
    wire done;

    reg [6:0] rd_addr;
    wire signed [18:0] rd_data;
    reg we;
    reg [6:0] wr_addr;
    reg signed [18:0] wr_data;

    frame_buffer u_buf (
        .clk(clk), .we(we), .wr_addr(wr_addr), .wr_data(wr_data),
        .rd_addr(rd_addr), .rd_data(rd_data)
    );

    // ALU
    reg op_is_update, is_inverse;
    reg signed [18:0] in_target, in_ref0, in_ref1;
    wire signed [18:0] alu_result;

    lifting_alu u_alu (
        .clk(clk), .rst_n(rst_n),
        .op_is_update(op_is_update), .is_inverse(is_inverse),
        .in_target(in_target), .in_ref0(in_ref0), .in_ref1(in_ref1),
        .out_result(alu_result)
    );

    always #5 clk = ~clk;

    reg [2:0] phase;
    reg [5:0] step;
    reg [1:0] sub;
    reg signed [18:0] target_reg, ref0_reg, ref1_reg;

    wire [6:0] idx_2n     = {step, 1'b0};
    wire [6:0] idx_2n1    = {step, 1'b1};
    wire [6:0] idx_2n2    = (step == 6'd63) ? 7'd126 : (idx_2n + 7'd2);
    wire [6:0] idx_d_prev = (step == 6'd0)  ? 7'd1   : (idx_2n - 7'd1);

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            phase <= 0; step <= 0; sub <= 0;
            we <= 0; rd_addr <= 0; wr_addr <= 0; wr_data <= 0;
        end else if (start && phase == 0) begin
            phase <= 1; step <= 0; sub <= 0;
            rd_addr <= 7'd1; // read x[1]
        end else if (phase >= 1 && phase <= 4) begin
            we <= 0;
            case (phase)
                // 1: FWD_PREDICT: d[n] = x[2n+1] - floor((x[2n] + x[2n+2])/2)
                1: begin
                    op_is_update <= 0; is_inverse <= 0;
                    case (sub)
                        0: begin
                            // rd_data is x[2n+1]
                            target_reg <= rd_data;
                            rd_addr <= idx_2n; // read x[2n]
                            sub <= 1;
                        end
                        1: begin
                            // rd_data is x[2n]
                            ref0_reg <= rd_data;
                            rd_addr <= idx_2n2; // read x[2n+2]
                            sub <= 2;
                        end
                        2: begin
                            // rd_data is x[2n+2]
                            ref1_reg <= rd_data;
                            in_target <= target_reg;
                            in_ref0 <= ref0_reg;
                            in_ref1 <= rd_data;

                            // writeback
                            we <= 1;
                            wr_addr <= idx_2n1;
                            wr_data <= alu_result;

                            sub <= 0;
                            if (step == 63) begin
                                step <= 0;
                                phase <= 2;
                                rd_addr <= 7'd0; // pre-read x[0]
                            end else begin
                                step <= step + 1;
                                rd_addr <= {step + 6'd1, 1'b1}; // pre-read next x[2n+1]
                            end
                        end
                    endcase
                end

                // 2: FWD_UPDATE: s[n] = x[2n] + floor((d[n-1] + d[n] + 2)/4)
                2: begin
                    op_is_update <= 1; is_inverse <= 0;
                    case (sub)
                        0: begin
                            target_reg <= rd_data; // x[2n]
                            rd_addr <= idx_d_prev;  // d[n-1]
                            sub <= 1;
                        end
                        1: begin
                            ref0_reg <= rd_data;   // d[n-1]
                            rd_addr <= idx_2n1;    // d[n]
                            sub <= 2;
                        end
                        2: begin
                            ref1_reg <= rd_data;   // d[n]
                            in_target <= target_reg;
                            in_ref0 <= ref0_reg;
                            in_ref1 <= rd_data;

                            we <= 1;
                            wr_addr <= idx_2n;
                            wr_data <= alu_result;

                            sub <= 0;
                            if (step == 63) begin
                                step <= 0;
                                phase <= 3;
                                rd_addr <= 7'd0; // pre-read s[0]
                            end else begin
                                step <= step + 1;
                                rd_addr <= {step + 6'd1, 1'b0}; // pre-read next x[2n]
                            end
                        end
                    endcase
                end

                // 3: INV_UPDATE: x[2n] = s[n] - floor((d[n-1] + d[n] + 2)/4)
                3: begin
                    op_is_update <= 1; is_inverse <= 1;
                    case (sub)
                        0: begin
                            target_reg <= rd_data; // s[n]
                            rd_addr <= idx_d_prev;  // d[n-1]
                            sub <= 1;
                        end
                        1: begin
                            ref0_reg <= rd_data;   // d[n-1]
                            rd_addr <= idx_2n1;    // d[n]
                            sub <= 2;
                        end
                        2: begin
                            ref1_reg <= rd_data;   // d[n]
                            in_target <= target_reg;
                            in_ref0 <= ref0_reg;
                            in_ref1 <= rd_data;

                            we <= 1;
                            wr_addr <= idx_2n;
                            wr_data <= alu_result; // restored x[2n]

                            sub <= 0;
                            if (step == 63) begin
                                step <= 0;
                                phase <= 4;
                                rd_addr <= 7'd1; // pre-read d[0]
                            end else begin
                                step <= step + 1;
                                rd_addr <= {step + 6'd1, 1'b0}; // pre-read next s[n]
                            end
                        end
                    endcase
                end

                // 4: INV_PREDICT: x[2n+1] = d[n] + floor((x[2n] + x[2n+2])/2)
                4: begin
                    op_is_update <= 0; is_inverse <= 1;
                    case (sub)
                        0: begin
                            target_reg <= rd_data; // d[n]
                            rd_addr <= idx_2n;     // restored x[2n]
                            sub <= 1;
                        end
                        1: begin
                            ref0_reg <= rd_data;   // x[2n]
                            rd_addr <= idx_2n2;    // restored x[2n+2]
                            sub <= 2;
                        end
                        2: begin
                            ref1_reg <= rd_data;   // x[2n+2]
                            in_target <= target_reg;
                            in_ref0 <= ref0_reg;
                            in_ref1 <= rd_data;

                            we <= 1;
                            wr_addr <= idx_2n1;
                            wr_data <= alu_result; // restored x[2n+1]

                            sub <= 0;
                            if (step == 63) begin
                                step <= 0;
                                phase <= 5; // done
                            end else begin
                                step <= step + 1;
                                rd_addr <= {step + 6'd1, 1'b1}; // pre-read next d[n]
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

        for (i = 0; i < 128; i = i + 1) begin
            orig[i] = (i * 250) - 16000;
            u_buf.mem[i] = orig[i];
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
            if (u_buf.mem[i] !== orig[i]) begin
                $display("Mismatch @ %0d: Orig=%0d, Reconstructed=%0d", i, orig[i], u_buf.mem[i]);
                mismatches = mismatches + 1;
            end
        end
        $display("=================================================");
        $display("Total mismatches: %0d / 128", mismatches);
        if (mismatches == 0) $display("SUCCESS: PERFECT LOSSLESS RECONSTRUCTION!");
        $display("=================================================");
        $finish;
    end
endmodule
