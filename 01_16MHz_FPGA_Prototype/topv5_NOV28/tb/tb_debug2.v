
`timescale 1ns/1ps
`include "dsp_params.vh"

module tb_debug2;
    reg clk, rst_n, frame_full;
    wire frame_done;
    wire [9:0] cycle_count;
    wire burst_active;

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
        .burst_active(burst_active), .frame_done(frame_done), .cycle_count(cycle_count)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0; rst_n = 0; frame_full = 0;
        #20 rst_n = 1;
        #20;
        @(posedge clk);
        frame_full <= 1;
        @(posedge clk);
        frame_full <= 0;

        @(posedge frame_done);
        $display("FRAME DONE REACHED AT TIME %0t, cycle_count = %0d", $time, cycle_count);
        $finish;
    end
endmodule
