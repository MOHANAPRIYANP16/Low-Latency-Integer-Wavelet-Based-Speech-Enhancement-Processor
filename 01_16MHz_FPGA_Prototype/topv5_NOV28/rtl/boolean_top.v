// ==============================================================================
// File: boolean_top.v
// Project: SE-ASIC-001 Speech-Enhancement ASIC / RealDigital Boolean Board
// Standard: Verilog-2001
// Description: Spartan-7 XC7S50 FPGA Prototyping Wrapper for SE-ASIC-001 Rev 1.1.
//              Uses MMCME2_BASE to synthesize the 16.384 MHz ASIC core clock
//              from the Boolean Board's 100 MHz oscillator (16.38418 MHz, 11 ppm),
//              instantiates se_asic_core in a single 16.384 MHz clock domain,
//              and drives the Boolean Board PmodA I2S, 3.5mm PDM DAC, and LEDs.
// ==============================================================================

`include "dsp_params.vh"

module boolean_top (
    input  wire        clk_100m,       // Pin F14: 100MHz onboard oscillator
    input  wire        btn0,           // Pin J2: Pushbutton 0 (Reset, active high)

    // Slide Switches for Runtime Control
    input  wire [7:0]  sw,             // SW[2:0]: THR_SEL (0..7 Manual ROM presets)
                                       // SW[3]:   SOFT_HARD (0: Hard, 1: Soft-Knee)
                                       // SW[4]:   COMFORT_FLOOR_EN
                                       // SW[5]:   BYPASS (1: Bit-exact 129-frame pass)
                                       // SW[6]:   AUTO_TRACK_EN (1: Noise Tracker/VAD)
                                       // SW[7]:   DC_BLOCK_EN (1: 20 Hz MEMS HPF)

    // Discrete Status LEDs
    output wire [15:0] led,            // LED[2:0]: Active preset (latched)
                                       // LED[3]:   Soft-knee active
                                       // LED[4]:   Comfort floor active
                                       // LED[5]:   Bypass active
                                       // LED[6]:   VAD Voice Lock (Auto) / Burst Active
                                       // LED[7]:   Auto Tracking Mode Engaged
                                       // LED[14:8]: Audio Output Level VU meter
                                       // LED[15]:  STATUS_LED (~1.95 Hz heartbeat)

    // PmodA Header (External I2S Audio Interface)
    output wire        pmoda_bclk,     // Pin A14: I2S Bit Clock (1.024 MHz)
    output wire        pmoda_ws,       // Pin B14: I2S Word Select (16 kHz)
    input  wire        pmoda_sd_in,    // Pin A13: I2S Serial Data In (from Microphone)
    output wire        pmoda_sd_out,   // Pin B13: I2S Serial Data Out (to External DAC)

    // Onboard 3.5mm Audio Output Jack (16.384 MHz Sigma-Delta PDM)
    output wire        audio_l_pwm,    // Pin N13: Left Channel Headphone Out
    output wire        audio_r_pwm     // Pin N14: Right Channel Headphone Out
);

    // --------------------------------------------------------------------------
    // 1. On-Chip MMCM: 100.000 MHz -> 16.38418 MHz (+11 ppm vs 16.384 MHz Spec)
    //    VCO = 100 * 29.0 / 3 = 966.667 MHz | CLKOUT0 = 966.667 / 59.0 = 16.38418 MHz
    // --------------------------------------------------------------------------
    wire clk_100m_buf;
    wire mmcm_clkfb_raw, mmcm_clkfb_buf;
    wire clk_16m_raw, clk_16m;
    wire mmcm_locked;

    BUFG u_bufg_clkin (
        .I (clk_100m),
        .O (clk_100m_buf)
    );

    MMCME2_BASE #(
        .BANDWIDTH          ("OPTIMIZED"),
        .CLKFBOUT_MULT_F    (29.000),
        .CLKFBOUT_PHASE     (0.000),
        .CLKIN1_PERIOD      (10.000),
        .CLKOUT0_DIVIDE_F   (59.000),
        .CLKOUT0_DUTY_CYCLE (0.500),
        .CLKOUT0_PHASE      (0.000),
        .DIVCLK_DIVIDE      (3),
        .REF_JITTER1        (0.010),
        .STARTUP_WAIT       ("FALSE")
    ) u_mmcm_16m (
        .CLKIN1   (clk_100m_buf),
        .CLKFBIN  (mmcm_clkfb_buf),
        .PWRDWN   (1'b0),
        .RST      (1'b0),
        .CLKFBOUT (mmcm_clkfb_raw),
        .CLKOUT0  (clk_16m_raw),
        .LOCKED   (mmcm_locked)
    );

    BUFG u_bufg_clkfb (
        .I (mmcm_clkfb_raw),
        .O (mmcm_clkfb_buf)
    );

    BUFG u_bufg_clk16m (
        .I (clk_16m_raw),
        .O (clk_16m)
    );

    // Active-low async reset asserted whenever BTN0=1 or MMCM is unlocked
    wire core_async_rst_n = (!btn0) && mmcm_locked;

    // --------------------------------------------------------------------------
    // 2. SE-ASIC-001 Rev 1.1 Core @ 16.384 MHz (with Boolean Board Runtime Hooks)
    // --------------------------------------------------------------------------
    wire        status_led;
    wire        core_rst_n;
    wire        burst_overrun;
    wire        burst_active;
    wire        frame_done;
    wire [11:0] cycle_count;
    wire signed [15:0] tx_pcm_16;
    wire [2:0]  thr_sel_lat;
    wire        soft_hard_lat;
    wire        comfort_floor_lat;
    wire        bypass_lat;
    wire        auto_track_lat;
    wire        vad_speech_active;

    se_asic_core #(
        .ENABLE_HPF        (1),
        .ENABLE_AUTO_TRACK (1),
        .ENABLE_COMFORT_PIN(1),
        .USE_NCO           (0)
    ) u_asic_core (
        .clk                   (clk_16m),
        .rst_n                 (core_async_rst_n),
        .bclk                  (pmoda_bclk),
        .ws                    (pmoda_ws),
        .sd_in                 (pmoda_sd_in),
        .sd_out                (pmoda_sd_out),
        .thr_sel               (sw[2:0]),
        .soft_hard             (sw[3]),
        .bypass                (sw[5]),
        .comfort_floor_en      (sw[4]),
        .auto_track_en         (sw[6]),
        .dc_block_en           (sw[7]),
        .status_led            (status_led),
        .core_rst_n_out        (core_rst_n),
        .burst_overrun         (burst_overrun),
        .burst_active          (burst_active),
        .frame_done            (frame_done),
        .cycle_count           (cycle_count),
        .tx_pcm_16             (tx_pcm_16),
        .thr_sel_lat_out       (thr_sel_lat),
        .soft_hard_lat_out     (soft_hard_lat),
        .comfort_floor_lat_out (comfort_floor_lat),
        .bypass_lat_out        (bypass_lat),
        .auto_track_lat_out    (auto_track_lat),
        .vad_speech_active     (vad_speech_active)
    );

    // --------------------------------------------------------------------------
    // 3. Single-Clock Sigma-Delta PDM DAC (1024x OSR @ 16.384 MHz -> Pins N13/N14)
    // --------------------------------------------------------------------------
    wire pdm_audio_bit;

    pwm_dac u_pwm_dac (
        .clk       (clk_16m),
        .rst_n     (core_rst_n),
        .pcm_in    (tx_pcm_16),
        .audio_pdm (pdm_audio_bit)
    );

    assign audio_l_pwm = pdm_audio_bit;
    assign audio_r_pwm = pdm_audio_bit;

    // --------------------------------------------------------------------------
    // 4. Status LEDs and Audio Level VU Meter
    // --------------------------------------------------------------------------
    assign led[2:0] = thr_sel_lat;
    assign led[3]   = soft_hard_lat;
    assign led[4]   = comfort_floor_lat;
    assign led[5]   = bypass_lat;
    assign led[6]   = auto_track_lat ? vad_speech_active : burst_active;
    assign led[7]   = auto_track_lat;
    assign led[15]  = status_led;

    // Audio Output Magnitude VU Meter (LEDs 14 down to 8)
    wire [15:0] abs_audio = tx_pcm_16[15] ? (-tx_pcm_16) : tx_pcm_16;
    assign led[8]  = (abs_audio > 16'd100);
    assign led[9]  = (abs_audio > 16'd250);
    assign led[10] = (abs_audio > 16'd500);
    assign led[11] = (abs_audio > 16'd1000);
    assign led[12] = (abs_audio > 16'd2000);
    assign led[13] = (abs_audio > 16'd4000);
    assign led[14] = (abs_audio > 16'd8000);

endmodule
