
`timescale 1ns/1ps
`include "dsp_params.vh"

module tb_step0;
    reg clk, rst_n, frame_full;
    wire frame_done;
    wire [9:0] cycle_count;

    wire buf_we;
    wire [6:0] buf_wr_addr, buf_rd_addr;
    wire signed [18:0] buf_wr_data, buf_rd_data;

    frame_buffer u_buf (
        .clk(clk), .we(buf_we), .wr_addr(buf_wr_addr), .wr_data(buf_wr_data),
        .rd_addr(buf_rd_addr), .rd_data(buf_rd_data)
    );

    dsp_sequencer u_seq (
        .clk(clk), .rst_n(rst_n), .frame_full(frame_full), .bypass_mode(1'b0),
        .buf_we(buf_we), .buf_wr_addr(buf_wr_addr), .buf_wr_data(buf_wr_data),
        .buf_rd_addr(buf_rd_addr), .buf_rd_data(buf_rd_data),
        .burst_active(), .frame_done(frame_done), .cycle_count(cycle_count)
    );

    always #5 clk = ~clk;

    integer i;
    initial begin
        clk = 0; rst_n = 0; frame_full = 0;
        #20 rst_n = 1;

        for (i = 0; i < 128; i = i + 1) begin
            u_buf.mem[i] = i * 100;
        end

        #20;
        @(posedge clk);
        frame_full <= 1;
        @(posedge clk);
        frame_full <= 0;

        repeat (8) begin
            @(posedge clk);
            $display("T=%0t | state=%0d sub=%0d | rd_addr=%0d rd_data=%0d | reg_target=%0d reg_ref0=%0d reg_ref1=%0d | alu=%0d | wr_addr=%0d we=%b wr_data=%0d",
                     $time, u_seq.state, u_seq.sub_cycle, buf_rd_addr, buf_rd_data,
                     u_seq.reg_target, u_seq.reg_ref0, u_seq.reg_ref1,
                     u_seq.alu_result, buf_wr_addr, buf_we, buf_wr_data);
        end
        $finish;
    end
endmodule
