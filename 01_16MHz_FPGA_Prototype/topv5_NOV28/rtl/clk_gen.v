// ==============================================================================
// File: clk_gen.v
// Project: SE-ASIC-001 / Boolean FPGA
// Standard: Verilog-2001
// Description: Synchronous clock strobe and I2S timing generator.
//              USE_NCO=0 (Spec Sec 6.1): 16.384 MHz core clock -> 4-bit /16
//                divider generates 1.024 MHz BCLK (50% duty) & 16.000 kHz WS.
//              USE_NCO=1 (Legacy): 100 MHz core clock -> 32-bit phase accumulator.
// ==============================================================================

`include "dsp_params.vh"

module clk_gen #(
    parameter USE_NCO = 0 // 0: Exact /16 from 16.384 MHz (ASIC Spec), 1: 100 MHz NCO
)(
    input  wire        clk_core,       // 16.384 MHz (or 100 MHz when USE_NCO=1)
    input  wire        rst_n,          // Active-low reset (sync de-assert)

    output reg         bclk_out,       // 1.024 MHz registered I2S bit clock
    output reg         ws_out,         // 16 kHz registered I2S Word Select (Low = Left)
    output reg         bclk_rise,      // 1-cycle enable on BCLK rising edge
    output reg         bclk_fall,      // 1-cycle enable on BCLK falling edge
    output reg  [5:0]  tick_cnt,       // 0..63 BCLK tick index within audio frame
    output reg         sample_start    // 1-cycle strobe at tick 0 (frame boundary)
);

    generate
        if (USE_NCO == 0) begin : gen_asic_div16
            // 4-bit counter: 16 core cycles per BCLK period (Spec Sec 6.1)
            //   count 7  -> bclk_rise & bclk_out <= 1 (cycle 8..15 high)
            //   count 15 -> bclk_fall & bclk_out <= 0 (cycle 0..7  low)
            reg [3:0] div_cnt;

            always @(posedge clk_core or negedge rst_n) begin
                if (!rst_n) begin
                    div_cnt      <= 4'd0;
                    bclk_out     <= 1'b0;
                    bclk_rise    <= 1'b0;
                    bclk_fall    <= 1'b0;
                    tick_cnt     <= 6'd0;
                    ws_out       <= 1'b0;
                    sample_start <= 1'b0;
                end else begin
                    div_cnt      <= div_cnt + 4'd1;
                    bclk_rise    <= 1'b0;
                    bclk_fall    <= 1'b0;
                    sample_start <= 1'b0;

                    if (div_cnt == 4'd7) begin
                        bclk_out  <= 1'b1;
                        bclk_rise <= 1'b1;
                    end else if (div_cnt == 4'd15) begin
                        bclk_out  <= 1'b0;
                        bclk_fall <= 1'b1;

                        if (tick_cnt == `TICK_MAX) begin
                            tick_cnt     <= 6'd0;
                            sample_start <= 1'b1;
                            ws_out       <= 1'b0; // Left slot starts
                        end else begin
                            tick_cnt <= tick_cnt + 6'd1;
                            if (tick_cnt == 6'd31) begin
                                ws_out <= 1'b1;   // Right slot starts
                            end
                        end
                    end
                end
            end
        end else begin : gen_nco_100m
            localparam [31:0] BCLK_PHASE_INC = 32'd43980465;
            reg [31:0] phase_acc;
            wire       phase_msb = phase_acc[31];
            reg        phase_msb_d1;

            always @(posedge clk_core or negedge rst_n) begin
                if (!rst_n) begin
                    phase_acc    <= 32'd0;
                    phase_msb_d1 <= 1'b0;
                    bclk_out     <= 1'b0;
                    bclk_rise    <= 1'b0;
                    bclk_fall    <= 1'b0;
                    tick_cnt     <= 6'd0;
                    ws_out       <= 1'b0;
                    sample_start <= 1'b0;
                end else begin
                    phase_acc    <= phase_acc + BCLK_PHASE_INC;
                    phase_msb_d1 <= phase_msb;
                    bclk_rise    <= (phase_msb && !phase_msb_d1);
                    bclk_fall    <= (!phase_msb && phase_msb_d1);
                    bclk_out     <= phase_msb;
                    sample_start <= 1'b0;

                    if (!phase_msb && phase_msb_d1) begin
                        if (tick_cnt == `TICK_MAX) begin
                            tick_cnt     <= 6'd0;
                            sample_start <= 1'b1;
                            ws_out       <= 1'b0;
                        end else begin
                            tick_cnt <= tick_cnt + 6'd1;
                            if (tick_cnt == 6'd31) begin
                                ws_out <= 1'b1;
                            end
                        end
                    end
                end
            end
        end
    endgenerate

endmodule
