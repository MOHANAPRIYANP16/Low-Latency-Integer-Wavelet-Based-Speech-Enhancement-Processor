// ==============================================================================
// File: pwm_dac.v
// Project: SE-ASIC-001 / Boolean FPGA
// Standard: Verilog-2001
// Description: High-resolution 1st-order Sigma-Delta / PDM DAC.
//              Oversamples 16-bit audio at 100MHz (6250x OSR) to drive the
//              Boolean Board's onboard 3.5mm filtered audio jack (pins N13, N14).
// ==============================================================================

module pwm_dac (
    input  wire        clk,            // 100MHz master clock
    input  wire        rst_n,          // Active-low reset
    input  wire signed [15:0] pcm_in,  // 16-bit signed audio sample (-32768 to +32767)
    output reg         audio_pdm       // 1-bit high-speed PDM pulse stream
);

    // Convert 16-bit signed (-32768..+32767) to 16-bit unsigned (0..65535) with mid-scale bias
    wire [15:0] unsigned_pcm = pcm_in ^ 16'h8000;

    // 17-bit Sigma-Delta Accumulator
    reg [16:0] sigma_delta_acc;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            sigma_delta_acc <= 17'd0;
            audio_pdm       <= 1'b0;
        end else begin
            sigma_delta_acc <= sigma_delta_acc[15:0] + unsigned_pcm;
            audio_pdm       <= sigma_delta_acc[16];
        end
    end

endmodule
