// ==============================================================================
// tb_fb_equiv.v
// Cycle-by-cycle equivalence: ASIC frame_buffer (latch-array simulation model,
// renamed frame_buffer_asic by the sim script) vs FPGA frame_buffer
// (LUTRAM + write-first bypass). Same parameters as the core (16 x 17).
// Phase 1: fill every word. Phase 2: 200k random cycles, with ~25% forced
// read-during-write to the same address. Any mismatch -> FAIL.
// ==============================================================================
`timescale 1ns/1ps
`include "dsp_params.vh"

module tb_fb_equiv;
    localparam AW = `ADDR_WIDTH;
    localparam DW = `DATAPATH_WIDTH;

    reg clk = 1'b0;
    always #41.6667 clk = ~clk;

    reg                  we;
    reg  [AW-1:0]        wa, ra;
    reg  signed [DW-1:0] wd;
    wire signed [DW-1:0] rd_asic, rd_fpga;

    frame_buffer_asic #(.ADDR_WIDTH(AW), .DATA_WIDTH(DW), .REG_READ(1)) u_asic (
        .clk(clk), .we(we), .wr_addr(wa), .wr_data(wd), .rd_addr(ra), .rd_data(rd_asic));
    frame_buffer      #(.ADDR_WIDTH(AW), .DATA_WIDTH(DW), .REG_READ(1)) u_fpga (
        .clk(clk), .we(we), .wr_addr(wa), .wr_data(wd), .rd_addr(ra), .rd_data(rd_fpga));

    integer i, errors, checks, rdw;
    reg     armed;

    // compare after every posedge (outputs settle in NBA region)
    always @(posedge clk) begin
        #2;
        if (armed) begin
            checks = checks + 1;
            if (rd_asic !== rd_fpga) begin
                errors = errors + 1;
                if (errors < 10)
                    $display("[FB_EQ] MISMATCH t=%0t asic=%h fpga=%h", $time, rd_asic, rd_fpga);
            end
        end
    end

    initial begin
        errors = 0; checks = 0; rdw = 0; armed = 0;
        we = 0; wa = 0; ra = 0; wd = 0;
        // phase 1: initialise all words (ASIC latches power up X)
        for (i = 0; i < (1<<AW); i = i + 1) begin
            @(posedge clk); #1; we = 1; wa = i; wd = $random; ra = 0;
        end
        @(posedge clk); #1; we = 0;
        @(posedge clk); @(posedge clk); armed = 1;
        // phase 2: random traffic, driven 1 ns after posedge (flop-like launch)
        for (i = 0; i < 200000; i = i + 1) begin
            @(posedge clk); #1;
            we = $random;
            wa = $random;
            wd = $random;
            ra = (($random & 3) == 0) ? wa : $random;
            if (we && (ra == wa)) rdw = rdw + 1;
        end
        @(posedge clk); @(posedge clk);
        armed = 0;
        $display("[FB_EQ] checks=%0d read-during-write-same-addr=%0d errors=%0d", checks, rdw, errors);
        if (errors == 0) $display("[FB_EQ] RESULT: PASS");
        else             $display("[FB_EQ] RESULT: FAIL");
        $finish;
    end
endmodule
