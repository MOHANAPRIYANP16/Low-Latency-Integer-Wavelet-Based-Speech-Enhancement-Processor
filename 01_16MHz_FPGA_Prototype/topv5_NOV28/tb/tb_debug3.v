
`timescale 1ns/1ps
`include "dsp_params.vh"

module tb_debug3;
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

    reg signed [18:0] orig [0:127];
    integer i, mismatches;

    initial begin
        clk = 0; rst_n = 0; frame_full = 0;
        #20 rst_n = 1;

        // Initialize buffer with simple ramp 0..127
        for (i = 0; i < 128; i = i + 1) begin
            orig[i] = i * 100;
            u_buf.mem[i] = orig[i];
        end

        #20;
        @(posedge clk);
        frame_full <= 1;
        @(posedge clk);
        frame_full <= 0;

        @(posedge frame_done);
        #100;

        mismatches = 0;
        for (i = 0; i < 128; i = i + 1) begin
            if (u_buf.mem[i] !== orig[i]) begin
                $display("Mismatch @ %0d: Orig=%0d, Reconstructed=%0d", i, orig[i], u_buf.mem[i]);
                mismatches = mismatches + 1;
            end
        end
        $display("Total mismatches: %0d / 128", mismatches);
        $finish;
    end
endmodule
