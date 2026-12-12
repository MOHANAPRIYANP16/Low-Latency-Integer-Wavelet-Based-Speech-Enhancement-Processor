
`timescale 1ns/1ps
`include "dsp_params.vh"

module tb_trace;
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

        // Wait until FWD_PREDICT ends
        wait (u_seq.state == 3'd3);
        $display("After FWD_PREDICT: mem[0]=%0d, mem[1]=%0d, mem[2]=%0d, mem[3]=%0d",
                 u_buf.mem[0], u_buf.mem[1], u_buf.mem[2], u_buf.mem[3]);

        // Wait until FWD_UPDATE ends
        wait (u_seq.state == 3'd4);
        $display("After FWD_UPDATE: mem[0]=%0d, mem[1]=%0d, mem[2]=%0d, mem[3]=%0d",
                 u_buf.mem[0], u_buf.mem[1], u_buf.mem[2], u_buf.mem[3]);

        // Wait until INV_UPDATE ends
        wait (u_seq.state == 3'd5);
        $display("After INV_UPDATE: mem[0]=%0d, mem[1]=%0d, mem[2]=%0d, mem[3]=%0d",
                 u_buf.mem[0], u_buf.mem[1], u_buf.mem[2], u_buf.mem[3]);

        // Wait until INV_PREDICT ends
        wait (u_seq.state == 3'd6);
        $display("After INV_PREDICT: mem[0]=%0d, mem[1]=%0d, mem[2]=%0d, mem[3]=%0d",
                 u_buf.mem[0], u_buf.mem[1], u_buf.mem[2], u_buf.mem[3]);
        $finish;
    end
endmodule
