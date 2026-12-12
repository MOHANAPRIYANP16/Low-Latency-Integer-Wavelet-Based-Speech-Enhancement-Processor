// ==============================================================================
// File: dsp_params.vh
// Project: SE-ASIC-001 Speech-Enhancement ASIC
// Standard: Verilog-2001
// Description: Global architectural definitions and macros for the DSP block
// ==============================================================================

`ifndef DSP_PARAMS_VH
`define DSP_PARAMS_VH

// Core Datapath and Frame Parameters
`define DATAPATH_WIDTH       19
`define AUDIO_WIDTH          16
`define ADDR_WIDTH           7
`define FRAME_LENGTH         128
`define DWT_LEVELS           3

// Timing, Clocking, and Spec Limits (SE-ASIC-001 Rev 1.1)
`define CORE_CLK_HZ          16384000
`define BCLK_DIV_BITS        4
`define TICK_MAX             63
`define BURST_MAX_CYCLES     800
`define BURST_HARD_LIMIT     960
`define LATENCY_FRAMES       129

// Detail coefficient counts
`define NUM_D1_COEFFS        64
`define NUM_D2_COEFFS        32
`define NUM_D3_COEFFS        16
`define NUM_A3_COEFFS        16
`define TOTAL_DETAIL_COEFFS  112

// Band Encoding for Sequencer & Threshold Unit
`define BAND_A3              2'b00 // Protected baseband (never thresholded)
`define BAND_D1              2'b01 // Detail Level 1 (4 kHz - 8 kHz)
`define BAND_D2              2'b10 // Detail Level 2 (2 kHz - 4 kHz)
`define BAND_D3              2'b11 // Detail Level 3 (1 kHz - 2 kHz)

// 19-bit Saturation Limits
// Sized to 21-bit signed literals to prevent unary minus truncation bugs in comparisons
`define SAT_MAX_19           21'sd262143  //  2^18 - 1
`define SAT_MIN_19          -21'sd262144  // -2^18

// 16-bit Saturation Limits (TX Clamp)
`define SAT_MAX_16           18'sd32767   //  2^15 - 1
`define SAT_MIN_16          -18'sd32768   // -2^15

`endif // DSP_PARAMS_VH
