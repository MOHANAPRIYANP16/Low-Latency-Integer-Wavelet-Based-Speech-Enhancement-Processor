# ==============================================================================
# File: boolean_board.xdc
# Board: RealDigital Boolean Board (Xilinx Spartan-7 XC7S50-CSGA324)
# Project: SE-ASIC-001 Rev 1.1 Audio Denoising DSP / I2S Implementation
# ==============================================================================

# ------------------------------------------------------------------------------
# 100MHz Master Clock (Pin F14) -> MMCM synthesizes 16.384 MHz (clk_16m)
# ------------------------------------------------------------------------------
set_property -dict { PACKAGE_PIN F14 IOSTANDARD LVCMOS33 } [get_ports { clk_100m }];
create_clock -period 10.000 -name sys_clk_pin -waveform {0.000 5.000} -add [get_ports { clk_100m }];

# ------------------------------------------------------------------------------
# Pushbutton Reset (BTN0 -> J2)
# ------------------------------------------------------------------------------
set_property -dict { PACKAGE_PIN J2  IOSTANDARD LVCMOS33 } [get_ports { btn0 }];

# ------------------------------------------------------------------------------
# Slide Switches (SW0 .. SW7)
# ------------------------------------------------------------------------------
set_property -dict { PACKAGE_PIN V2  IOSTANDARD LVCMOS33 } [get_ports { sw[0] }]; # SW0: THR_SEL[0]
set_property -dict { PACKAGE_PIN U2  IOSTANDARD LVCMOS33 } [get_ports { sw[1] }]; # SW1: THR_SEL[1]
set_property -dict { PACKAGE_PIN U1  IOSTANDARD LVCMOS33 } [get_ports { sw[2] }]; # SW2: THR_SEL[2]
set_property -dict { PACKAGE_PIN T2  IOSTANDARD LVCMOS33 } [get_ports { sw[3] }]; # SW3: SOFT_HARD
set_property -dict { PACKAGE_PIN T1  IOSTANDARD LVCMOS33 } [get_ports { sw[4] }]; # SW4: COMFORT_FLOOR_EN
set_property -dict { PACKAGE_PIN R2  IOSTANDARD LVCMOS33 } [get_ports { sw[5] }]; # SW5: BYPASS (1: Bit-exact 129-frame pass)
set_property -dict { PACKAGE_PIN R1  IOSTANDARD LVCMOS33 } [get_ports { sw[6] }]; # SW6: AUTO_TRACK_EN (1: Autonomous Noise Tracker)
set_property -dict { PACKAGE_PIN P2  IOSTANDARD LVCMOS33 } [get_ports { sw[7] }]; # SW7: DC_BLOCK_EN (1: 20 Hz MEMS HPF)

# ------------------------------------------------------------------------------
# Discrete Status LEDs (LED0 .. LED15)
# ------------------------------------------------------------------------------
set_property -dict { PACKAGE_PIN G1  IOSTANDARD LVCMOS33 } [get_ports { led[0]  }]; # Active preset bit 0
set_property -dict { PACKAGE_PIN G2  IOSTANDARD LVCMOS33 } [get_ports { led[1]  }]; # Active preset bit 1
set_property -dict { PACKAGE_PIN F1  IOSTANDARD LVCMOS33 } [get_ports { led[2]  }]; # Active preset bit 2
set_property -dict { PACKAGE_PIN F2  IOSTANDARD LVCMOS33 } [get_ports { led[3]  }]; # Soft-Knee active indicator
set_property -dict { PACKAGE_PIN E1  IOSTANDARD LVCMOS33 } [get_ports { led[4]  }]; # Comfort floor active indicator
set_property -dict { PACKAGE_PIN E2  IOSTANDARD LVCMOS33 } [get_ports { led[5]  }]; # Bypass active indicator
set_property -dict { PACKAGE_PIN E3  IOSTANDARD LVCMOS33 } [get_ports { led[6]  }]; # Auto VAD Voice Activity Lock / Burst Active
set_property -dict { PACKAGE_PIN E5  IOSTANDARD LVCMOS33 } [get_ports { led[7]  }]; # Auto Tracking Mode Engaged
set_property -dict { PACKAGE_PIN E6  IOSTANDARD LVCMOS33 } [get_ports { led[8]  }];
set_property -dict { PACKAGE_PIN C3  IOSTANDARD LVCMOS33 } [get_ports { led[9]  }];
set_property -dict { PACKAGE_PIN B2  IOSTANDARD LVCMOS33 } [get_ports { led[10] }];
set_property -dict { PACKAGE_PIN A2  IOSTANDARD LVCMOS33 } [get_ports { led[11] }];
set_property -dict { PACKAGE_PIN B3  IOSTANDARD LVCMOS33 } [get_ports { led[12] }];
set_property -dict { PACKAGE_PIN A3  IOSTANDARD LVCMOS33 } [get_ports { led[13] }];
set_property -dict { PACKAGE_PIN B4  IOSTANDARD LVCMOS33 } [get_ports { led[14] }];
set_property -dict { PACKAGE_PIN A4  IOSTANDARD LVCMOS33 } [get_ports { led[15] }]; # STATUS_LED (~1.95 Hz heartbeat)

# ------------------------------------------------------------------------------
# PmodA Expansion Header (External I2S Audio Interface)
# Pin 3 (A13) is Microphone Data Input with active internal pulldown
# ------------------------------------------------------------------------------
set_property -dict { PACKAGE_PIN A14 IOSTANDARD LVCMOS33 } [get_ports { pmoda_bclk   }]; # Pin 1: BCLK (1.024 MHz)
set_property -dict { PACKAGE_PIN B14 IOSTANDARD LVCMOS33 } [get_ports { pmoda_ws     }]; # Pin 2: WS / LRCLK (16 kHz)
set_property -dict { PACKAGE_PIN A13 IOSTANDARD LVCMOS33 PULLDOWN TRUE } [get_ports { pmoda_sd_in  }]; # Pin 3: SD_IN (Mic Input)
set_property -dict { PACKAGE_PIN B13 IOSTANDARD LVCMOS33 } [get_ports { pmoda_sd_out }]; # Pin 4: SD_OUT (DAC Output)

# ------------------------------------------------------------------------------
# Onboard 3.5mm Stereo Audio Jack (16.384 MHz Sigma-Delta PDM)
# ------------------------------------------------------------------------------
set_property -dict { PACKAGE_PIN N13 IOSTANDARD LVCMOS33 } [get_ports { audio_l_pwm  }]; # Left Channel Headphone
set_property -dict { PACKAGE_PIN N14 IOSTANDARD LVCMOS33 } [get_ports { audio_r_pwm  }]; # Right Channel Headphone

# ------------------------------------------------------------------------------
# Timing Constraints (Spec Sec 10.2 equivalent for Boolean Board)
# Asynchronous inputs pass through 2-FF synchronizers; I2S outputs constrained
# ------------------------------------------------------------------------------
set_false_path -from [get_ports { btn0 sw[*] pmoda_sd_in }]
set_false_path -to   [get_ports { led[*] audio_l_pwm audio_r_pwm }]
set_output_delay -clock [get_clocks -of_objects [get_pins u_mmcm_16m/CLKOUT0]] -max 15.0 [get_ports { pmoda_bclk pmoda_ws pmoda_sd_out }]
set_output_delay -clock [get_clocks -of_objects [get_pins u_mmcm_16m/CLKOUT0]] -min 0.0  [get_ports { pmoda_bclk pmoda_ws pmoda_sd_out }]
