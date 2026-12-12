
`timescale 1ns/1ps
`include "dsp_params.vh"

module test_print;
    reg clk, rst_n, start;
    reg [6:0] rd_addr;
    wire signed [18:0] rd_data;
    reg we;
    reg [6:0] wr_addr;
    wire signed [18:0] wr_data;

    frame_buffer u_buf (
        .clk(clk), .we(we), .wr_addr(wr_addr), .wr_data(wr_data),
        .rd_addr(rd_addr), .rd_data(rd_data)
    );

    reg op_is_update, is_inverse;
    reg signed [18:0] target_reg, ref0_reg;
    wire signed [18:0] alu_result;

    lifting_alu u_alu (
        .clk(clk), .rst_n(rst_n),
        .op_is_update(op_is_update), .is_inverse(is_inverse),
        .in_target(target_reg), .in_ref0(ref0_reg), .in_ref1(rd_data),
        .out_result(alu_result)
    );
    assign wr_data = alu_result;

    always #5 clk = ~clk;

    reg [2:0] phase;
    reg [5:0] step;
    reg [1:0] sub;

    wire [6:0] idx_2n     = {step, 1'b0};
    wire [6:0] idx_2n1    = {step, 1'b1};
    wire [6:0] idx_2n2    = (step == 6'd63) ? 7'd126 : (idx_2n + 7'd2);
    wire [6:0] idx_d_prev = (step == 6'd0)  ? 7'd1   : (idx_2n - 7'd1);

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            phase <= 0; step <= 0; sub <= 0;
            we <= 0; rd_addr <= 0; wr_addr <= 0;
            op_is_update <= 0; is_inverse <= 0;
            target_reg <= 0; ref0_reg <= 0;
        end else if (start && phase == 0) begin
            phase <= 1; step <= 0; sub <= 0;
            rd_addr <= 7'd1; // read x[1]
        end else if (phase == 1) begin
            we <= 0;
            case (sub)
                0: begin
                    target_reg <= rd_data; // x[2n+1]
                    rd_addr <= idx_2n;     // read x[2n]
                    sub <= 1;
                end
                1: begin
                    ref0_reg <= rd_data;   // x[2n]
                    rd_addr <= idx_2n2;    // read x[2n+2]
                    sub <= 2;
                end
                2: begin
                    we <= 1;
                    wr_addr <= idx_2n1;
                    sub <= 0;
                    if (step == 63) begin
                        step <= 0;
                        phase <= 2;
                    end else begin
                        step <= step + 1;
                        rd_addr <= {step + 6'd1, 1'b1};
                    end
                end
            endcase
        end
    end

    integer i;
    initial begin
        clk = 0; rst_n = 0; start = 0;
        #20 rst_n = 1;
        for (i = 0; i < 128; i = i + 1) u_buf.mem[i] = i * 100;
        #20;
        @(posedge clk); start <= 1;
        @(posedge clk); start <= 0;

        repeat (12) begin
            @(posedge clk);
            $display("T=%0t | phase=%0d step=%0d sub=%0d | rd_addr=%0d rd_data=%0d | target=%0d ref0=%0d (ref1=%0d) | alu=%0d | we=%b wr_addr=%0d wr_data=%0d",
                     $time, phase, step, sub, rd_addr, rd_data, target_reg, ref0_reg, rd_data, alu_result, we, wr_addr, wr_data);
        end
        $finish;
    end
endmodule
