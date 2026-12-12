// ==============================================================================
// tb_testmode_observe.v
// Reproduces the board observation "SW7 on -> loud noise in headphones, LED0,
// LED2, LED3 on, LED15 blinking" on the FPGA top boolean_top_dft and measures:
//   * audio level (tx_pcm_16 RMS / peak) in normal mode (silent mic) and in
//     test mode (SW7=1)
//   * STATUS_LED (LED15) half-period in both modes
//   * time from SW7=1 to TEST_DONE, TEST_PASS / FAIL, TEST_SO activity
//   * that everything returns to normal when SW7 goes back to 0
// Phases: A normal 300 ms, B SW7=1 300 ms, C SW7=0 300 ms.
// ==============================================================================
`timescale 1ns/1ps
module tb_testmode_observe;
    reg clk_100m = 1'b0;
    always #5 clk_100m = ~clk_100m;
    reg        btn0 = 1'b1;
    reg  [7:0] sw   = 8'h00;
    wire [7:0] led;
    wire       led15, bclk, ws, sd_out, al, ar;

    boolean_top_dft #(.RST_HOLD_BITS(4)) dut (
        .clk_100m(clk_100m), .btn0(btn0), .sw(sw), .led(led), .led15(led15),
        .pmoda_bclk(bclk), .pmoda_ws(ws), .pmoda_sd_in(1'b0), .pmoda_sd_out(sd_out),
        .audio_l_pwm(al), .audio_r_pwm(ar));

    wire              cclk = dut.u_chip.clk;
    wire signed [15:0] pcm = dut.u_chip.tx_pcm_16;

    // ---- per-phase statistics, sampled once per WS frame (16 kHz) ----------
    real    sumsq; integer nsmp, peak, v;
    integer led3_hi_clks, pdm_ones, pdm_clks;
    always @(posedge ws) begin
        v = pcm; if (v < 0) v = -v;
        if (v > peak) peak = v;
        sumsq = sumsq + 1.0 * pcm * pcm; nsmp = nsmp + 1;
    end
    always @(posedge cclk) begin
        if (led[3]) led3_hi_clks = led3_hi_clks + 1;
        if (al) pdm_ones = pdm_ones + 1;
        pdm_clks = pdm_clks + 1;
    end

    // ---- LED15 half-period ---------------------------------------------------
    realtime t_l15, hp_min, hp_max; integer n_l15;
    always @(led15) begin
        if (t_l15 > 0) begin
            if ($realtime - t_l15 < hp_min) hp_min = $realtime - t_l15;
            if ($realtime - t_l15 > hp_max) hp_max = $realtime - t_l15;
        end
        t_l15 = $realtime; n_l15 = n_l15 + 1;
    end

    // ---- TEST_DONE timing ------------------------------------------------------
    realtime t_sw7, t_done;
    always @(posedge led[0]) t_done = $realtime;

    task clear; begin
        sumsq = 0; nsmp = 0; peak = 0; led3_hi_clks = 0; pdm_ones = 0; pdm_clks = 0;
        n_l15 = 0; t_l15 = 0; hp_min = 1e18; hp_max = 0;
    end endtask
    task report(input [8*24-1:0] name); begin
        $display("[OBS] %0s: audio RMS=%0d peak=%0d (of 32767) | PDM duty=%0.1f%% | LED15 toggles=%0d half-period=%0.2f..%0.2f ms | led=%b",
                 name, $rtoi($sqrt(sumsq / (nsmp > 0 ? nsmp : 1))), peak,
                 100.0 * pdm_ones / (pdm_clks > 0 ? pdm_clks : 1), n_l15,
                 hp_min / 1e6, hp_max / 1e6, led);
        $display("[OBS] %0s: LED3 (TEST_SO) high %0.2f%% of the time", name,
                 100.0 * led3_hi_clks / (pdm_clks > 0 ? pdm_clks : 1));
    end endtask

    initial begin
        #2000 btn0 = 1'b0;
        #20_000_000;                         // settle 20 ms
        clear; #300_000_000; report("A normal, SW7=0");
        sw[7] = 1'b1; t_sw7 = $realtime; t_done = 0;
        clear; #300_000_000; report("B test,   SW7=1");
        $display("[OBS] SW7=1 -> LED0 (TEST_DONE) after %0.2f ms; LED1 PASS=%b LED2 FAIL=%b",
                 (t_done - t_sw7) / 1e6, led[1], led[2]);
        sw[7] = 1'b0;
        #1_000_000;
        $display("[OBS] 1 ms after SW7=0: LED0=%b LED1=%b LED2=%b LED3=%b", led[0], led[1], led[2], led[3]);
        clear; #300_000_000; report("C normal, SW7=0 again");
        $finish;
    end
endmodule
