// Pins-only factory test on the SYNTHESIZED NETLIST (re-use this on your foundry netlist).
`timescale 1ns/1ps
module tb_gate;
    reg clk = 0; always #41.6665 clk = ~clk;
    reg rst_n = 0, test_en = 0;
    wire bclk, ws, sd_out, status_led, test_done, test_pass, test_so;
    speechasic dut (.audio_l_pwm(), .audio_r_pwm(), .clk(clk), .rst_n(rst_n), .bclk(bclk), .ws(ws), .sd_in(1'b0), .sd_out(sd_out),
        .thr_sel(3'b000), .soft_hard(1'b0), .bypass(1'b0), .status_led(status_led),
        .test_en(test_en), .test_done(test_done), .test_pass(test_pass), .test_so(test_so));
    integer t = 0, k = 0; reg ws_prev = 0; reg [15:0] rx = 16'h0;
    always @(negedge bclk) begin if (ws_prev && !ws) t = 0; else t = t + 1; ws_prev = ws; end
    initial begin
        $sdf_annotate("sim/postlayout/12m_nom_tt_clean.sdf", dut);
    end

    initial begin
        repeat (10) @(posedge clk); #5 rst_n = 1; repeat (100) @(posedge clk); #7 test_en = 1;
        while (test_done !== 1'b1) begin #1_000_000; k = k + 1;
            if (k % 2 == 0) begin $display("  %0d ms simulated", k); $fflush; end
            if (k > 160) begin $display("GATE TB: FAILED (no TEST_DONE)"); $finish; end end
        repeat (3) begin @(posedge ws); end
        @(negedge ws);
        repeat (17) begin @(posedge bclk); #1; if (t >= 1 && t <= 16) rx = {rx[14:0], test_so}; end
        $display("TEST_PASS=%b  TEST_SO=%04h", test_pass, rx);
        if (test_pass === 1'b1 && rx === 16'h34D4) $display("GATE TB: OK"); else $display("GATE TB: FAILED");
        $finish;
    end
endmodule
