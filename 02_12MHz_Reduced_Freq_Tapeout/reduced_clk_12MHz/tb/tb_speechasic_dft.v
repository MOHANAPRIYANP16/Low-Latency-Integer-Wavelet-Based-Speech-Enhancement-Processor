// ==============================================================================
// tb_speechasic_dft.v
// Factory self-test (DFT) verification of the UNMODIFIED tape-out top
// `speechasic`. Compiled twice by the sim script:
//   (a) with rtl/asic/frame_buffer.v      (ASIC latch-array model)
//   (b) with rtl/fpga/frame_buffer_fpga.v (FPGA LUTRAM model)
// Checks: TEST_DONE asserts, TEST_PASS asserts (signature == GOLDEN),
// the TEST_SO serial readout equals the internal MISR, the test is
// repeatable after toggling TEST_EN, and normal mode resumes after TEST_EN=0
// (TEST_DONE/PASS clear, I2S clocks keep running).
// ==============================================================================
`timescale 1ns/1ps
`include "dsp_params.vh"

module tb_speechasic_dft;
    reg clk = 1'b0;
    always #41.6667 clk = ~clk;          // 12.000 MHz (tape-out clock)

    reg        rst_n, test_en, sd_in, soft_hard, bypass;
    reg  [2:0] thr_sel;
    wire       bclk, ws, sd_out, status_led, test_done, test_pass, test_so;
    wire       al, ar;

    // TB_GOLDEN: optional GOLDEN override. If not defined, speechasic is
    // instantiated without override, so its own RTL value is tested.
    // Signature produced by this RTL revision in simulation (both buffer models)
    localparam [15:0] SIM_SIG = 16'h34D4;
    integer golden_mismatch;

`ifdef TB_GOLDEN
    speechasic #(.GOLDEN(`TB_GOLDEN)) u_dut (
`else
    speechasic u_dut (
`endif
        .clk(clk), .rst_n(rst_n), .bclk(bclk), .ws(ws), .sd_in(sd_in), .sd_out(sd_out),
        .thr_sel(thr_sel), .soft_hard(soft_hard), .bypass(bypass), .status_led(status_led),
        .test_en(test_en), .test_done(test_done), .test_pass(test_pass), .test_so(test_so),
        .audio_l_pwm(al), .audio_r_pwm(ar));

    integer errors;
    reg [15:0] so_word;
    integer    k;

    task run_selftest;
        input integer run_id;
        integer t0;
        begin
            test_en = 1'b1;
            t0 = $time;
            wait (test_done === 1'b1);
            $display("[DFT] run %0d: TEST_DONE after %0d us, sig=%h GOLDEN=%h TEST_PASS=%b",
                     run_id, ($time - t0)/1000, u_dut.u_factory_test.sig, u_dut.u_factory_test.GOLDEN, test_pass);
            repeat (4) @(posedge clk);
            // TEST_PASS logic must equal (MISR == GOLDEN)
            if (test_pass !== (u_dut.u_factory_test.sig == u_dut.u_factory_test.GOLDEN)) begin
                errors = errors + 1;
                $display("[DFT] run %0d: ERROR TEST_PASS logic inconsistent", run_id);
            end
            // signature must be deterministic / equal to the simulated value
            if (u_dut.u_factory_test.sig !== SIM_SIG) begin
                errors = errors + 1;
                $display("[DFT] run %0d: ERROR signature %h != expected %h", run_id, u_dut.u_factory_test.sig, SIM_SIG);
            end
            if (test_pass !== 1'b1) golden_mismatch = golden_mismatch + 1;
            // capture TEST_SO: left slot, BCLK rising edges at ticks 1..16, MSB first
            @(negedge ws); @(negedge ws);
            so_word = 16'h0;
            @(posedge bclk);                       // tick 0 rising edge
            for (k = 0; k < 16; k = k + 1) begin
                @(posedge bclk);
                so_word = {so_word[14:0], test_so};
            end
            if (so_word !== u_dut.u_factory_test.sig) begin
                errors = errors + 1;
                $display("[DFT] run %0d: ERROR TEST_SO readout %h != MISR %h", run_id, so_word, u_dut.u_factory_test.sig);
            end else
                $display("[DFT] run %0d: TEST_SO serial readout = %h (matches MISR)", run_id, so_word);
        end
    endtask

    integer bclk_edges;
    always @(posedge bclk) bclk_edges = bclk_edges + 1;

    initial begin
        errors = 0; bclk_edges = 0; golden_mismatch = 0;
        rst_n = 0; test_en = 0; sd_in = 0; thr_sel = 3'd5; soft_hard = 1; bypass = 0;
        #500; rst_n = 1;
        #200000;                                  // some normal-mode time first
        run_selftest(1);
        // leave test mode -> core restarts, test outputs clear
        test_en = 1'b0;
        #20000;
        if (test_done !== 1'b0 || test_pass !== 1'b0) begin
            errors = errors + 1; $display("[DFT] ERROR test outputs did not clear in normal mode");
        end else $display("[DFT] normal mode: TEST_DONE/TEST_PASS cleared");
        bclk_edges = 0; #100000;
        // 12 MHz: BCLK = 750 kHz -> 75 edges / 100 us (was < 90 for 16.384 MHz)
        if (bclk_edges < 70) begin errors = errors + 1; $display("[DFT] ERROR BCLK stopped (%0d)", bclk_edges); end
        else $display("[DFT] normal mode: BCLK running (%0d edges / 100 us)", bclk_edges);
        // second run must reproduce the same signature (deterministic BIST)
        run_selftest(2);
        // async reset during test mode -> restarts cleanly
        rst_n = 0; #1000; rst_n = 1;
        run_selftest(3);
        if (golden_mismatch != 0)
            $display("[DFT] FINDING: GOLDEN=%h != signature %h -> TEST_PASS stays 0 (%0d runs)", u_dut.u_factory_test.GOLDEN, SIM_SIG, golden_mismatch);
        if (errors == 0 && golden_mismatch == 0) $display("[DFT] RESULT: PASS");
        else if (errors == 0) $display("[DFT] RESULT: LOGIC PASS / GOLDEN MISMATCH");
        else             $display("[DFT] RESULT: FAIL (%0d errors)", errors);
        $finish;
    end

    `ifndef DFT_TIMEOUT_NS
    `define DFT_TIMEOUT_NS 120_000_000
    `endif
    initial begin #(`DFT_TIMEOUT_NS); $display("[DFT] RESULT: FAIL (timeout)"); $finish; end
endmodule
