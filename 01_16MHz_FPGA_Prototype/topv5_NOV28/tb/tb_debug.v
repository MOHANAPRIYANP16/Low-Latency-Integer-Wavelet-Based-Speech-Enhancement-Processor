
`timescale 1ns/1ps
`include "dsp_params.vh"

module tb_debug;
    reg clk, rst_n, frame_full;
    wire frame_done;
    wire [2:0] state = u_seq.state;
    wire [5:0] step_idx = u_seq.step_idx;
    wire [1:0] sub_cycle = u_seq.sub_cycle;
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

    initial begin
        clk = 0; rst_n = 0; frame_full = 0;
        #20 rst_n = 1;
        #20;
        @(posedge clk);
        frame_full <= 1;
        @(posedge clk);
        frame_full <= 0;

        repeat (20) begin
            @(posedge clk);
            $display("Time %0t | state=%0d, step=%0d, sub=%0d | rd_addr=%0d, wr_addr=%0d, we=%b",
                     $time, state, step_idx, sub_cycle, buf_rd_addr, buf_wr_addr, buf_we);
        end
        $finish;
    end
endmodule
