// ==============================================================================
// File: pwm_dac.v
// Project: SE-ASIC-001 Rev 1.1 (Portable ASIC RTL)
// Standard: Verilog-2001
// Description: 1st-order Sigma-Delta / PDM DAC (1024x OSR @ 16.384 MHz).
//              Pure generic synthesizable RTL (17-bit accumulator).
// ==============================================================================
`timescale 1ns/1ps

module pwm_dac (
    input  wire               clk,       // 16.384 MHz core clock
    input  wire               rst_n,     // Active-low reset
    input  wire signed [15:0] pcm_in,    // 16-bit signed audio sample (-32768..+32767)
    output reg                audio_pdm  // 1-bit PDM pulse stream
);

    // Convert 16-bit signed to 16-bit unsigned with mid-scale bias
    wire [15:0] unsigned_pcm = pcm_in ^ 16'h8000;

    // 17-bit Sigma-Delta Accumulator
    reg [16:0] sigma_delta_acc;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            sigma_delta_acc <= 17'd0;
            audio_pdm       <= 1'b0;
        end else begin
            sigma_delta_acc <= {1'b0, sigma_delta_acc[15:0]} + {1'b0, unsigned_pcm};
            audio_pdm       <= sigma_delta_acc[16];
        end
    end

endmodule
