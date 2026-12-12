// ==============================================================================
// File: factory_test.v
// Project: SE-ASIC-001  (add-on file; no original design file is modified)
// Standard: Verilog-2001
// Description: Low-area factory self-test (logic BIST) controller.
//   * LFSR   : makes pseudo-random I2S microphone data on the chip itself
//   * Config : steps through all presets, hard/soft, and bypass, one per frame
//   * MISR   : compresses the core's outputs, every clock, into 16 bits
//   * Result : TEST_DONE, TEST_PASS, and the signature repeated on TEST_SO
//   With test_en = 0 this block only passes the normal pins through.
// ==============================================================================

module factory_test #(
    parameter [15:0] GOLDEN = 16'h21D5,  // expected signature (from simulation)
    parameter [4:0]  LAST   = 5'd18      // stop after this many frame_done pulses
)(
    input  wire        clk,
    input  wire        rst_n,            // chip reset pin

    // Test pins
    input  wire        test_en,          // 1 = run factory test
    output reg         test_done,        // 1 = test finished
    output reg         test_pass,        // 1 = signature matches GOLDEN
    output wire        test_so,          // signature, serial, MSB first

    // Normal functional pins
    input  wire        pin_sd_in,
    input  wire [2:0]  pin_thr_sel,
    input  wire        pin_soft_hard,
    input  wire        pin_bypass,

    // To the core
    output wire        core_rst_n_in,
    output wire        core_sd_in,
    output wire [2:0]  core_thr_sel,
    output wire        core_soft_hard,
    output wire        core_bypass,

    // From the core (observed only)
    input  wire        core_rst_n_out,
    input  wire        bclk,
    input  wire        ws,
    input  wire        sd_out,
    input  wire        status_led,
    input  wire        burst_overrun,
    input  wire        burst_active,
    input  wire        frame_done,
    input  wire [11:0] cycle_count
);
    // ---- Reset synchroniser for the test logic --------------------------------
    reg rs0, rs1;
    always @(posedge clk or negedge rst_n)
        if (!rst_n) {rs1, rs0} <= 2'b00;
        else        {rs1, rs0} <= {rs0, 1'b1};

    // ---- test_en synchroniser; restart the core on every mode change ----------
    // te[0] is the metastability flop. hold_n is a flip-flop output, so the gated
    // reset below cannot glitch.
    reg [3:0] te;
    reg       hold_n;
    always @(posedge clk or negedge rs1)
        if (!rs1) begin
            te     <= 4'b0000;
            hold_n <= 1'b1;
        end else begin
            te     <= {te[2:0], test_en};
            hold_n <= ~((te[1] ^ te[2]) | (te[2] ^ te[3]));
        end

    wire test_mode = te[3];
    assign core_rst_n_in = rst_n & hold_n;

    // Test state is held cleared unless test mode is on and the core is running
    wire active = test_mode & core_rst_n_out;

    // ---- BCLK falling-edge detect and bit-slot counter ------------------------
    reg bclk_d;
    reg [4:0] slot;                      // left slot: tick number + 1; right: 0
    wire fall = bclk_d & ~bclk;

    // ---- Frame counter --------------------------------------------------------
    reg [4:0] frame;
    wire finished = (frame == LAST);

    // ---- Pattern generator: x^16 + x^14 + x^13 + x^11 + 1 ---------------------
    reg [15:0] lfsr;
    reg        pat_bit;
    wire small_amp  = frame[0] ^ frame[3];                    // every other frame
    wire sign_hold  = small_amp & (slot[4:3] == 2'b00) & (slot[2] | slot[1]);

    // ---- Signature register: x^16 + x^12 + x^5 + 1 ----------------------------
    reg [15:0] sig;
    wire [15:0] observe = {cycle_count,
                           frame_done    ^ burst_active,
                           ws            ^ status_led,
                           bclk          ^ burst_overrun,
                           sd_out};

    always @(posedge clk or negedge rs1) begin
        if (!rs1) begin
            bclk_d    <= 1'b0;
            slot      <= 5'd0;
            frame     <= 5'd0;
            lfsr      <= 16'hACE1;
            pat_bit   <= 1'b0;
            sig       <= 16'h0000;
            test_done <= 1'b0;
            test_pass <= 1'b0;
        end else if (!active) begin
            bclk_d    <= 1'b0;
            slot      <= 5'd0;
            frame     <= 5'd0;
            lfsr      <= 16'hACE1;
            pat_bit   <= 1'b0;
            sig       <= 16'h0000;
            test_done <= 1'b0;
            test_pass <= 1'b0;
        end else begin
            bclk_d <= bclk;

            if (fall) begin
                slot <= ws ? 5'd0 : (slot == 5'd31) ? slot : slot + 5'd1;
                lfsr <= {lfsr[14:0], lfsr[15] ^ lfsr[13] ^ lfsr[12] ^ lfsr[10]};
                if (!sign_hold) pat_bit <= lfsr[15];
            end

            if (!finished) begin
                if (frame_done) frame <= frame + 5'd1;
                sig <= {sig[14:0], 1'b0} ^ (sig[15] ? 16'h1021 : 16'h0000) ^ observe;
            end

            test_done <= finished;
            test_pass <= finished & (sig == GOLDEN);
        end
    end

    // ---- Signature readout: I2S-like, left slot ticks 1..16, MSB first --------
    wire       so_window = ~ws & (slot >= 5'd2) & (slot <= 5'd17);
    wire [3:0] so_index  = 4'd1 - slot[3:0];
    assign test_so = test_done & so_window & sig[so_index];

    // ---- Input multiplexers ---------------------------------------------------
    // Frames 0..15: preset = frame[2:0], soft = frame[3]. Frame 16: bypass.
    assign core_sd_in     = test_mode ? pat_bit    : pin_sd_in;
    assign core_thr_sel   = test_mode ? frame[2:0] : pin_thr_sel;
    assign core_soft_hard = test_mode ? frame[3]   : pin_soft_hard;
    assign core_bypass    = test_mode ? (frame == 5'd16) : pin_bypass;
endmodule
