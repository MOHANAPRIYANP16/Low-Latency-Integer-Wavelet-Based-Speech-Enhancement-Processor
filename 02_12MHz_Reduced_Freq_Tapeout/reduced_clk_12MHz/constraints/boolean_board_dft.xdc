# ==============================================================================
# File: boolean_board_dft.xdc
# Board: RealDigital Boolean Board (Xilinx Spartan-7 XC7S50-CSGA324-1)
# Design: boolean_top_dft (reduced-area SE-ASIC-001 + factory self-test)
# Source: every PACKAGE_PIN / IOSTANDARD below is copied unchanged from the
#         working reference topv6/constraints/boolean_board.xdc. Only comments
#         (switch/LED meaning) and the MMCM hierarchical pin path changed.
# ==============================================================================

# 100 MHz oscillator (F14) -> MMCM -> 12.000 MHz
set_property -dict { PACKAGE_PIN F14 IOSTANDARD LVCMOS33 } [get_ports { clk_100m }];
create_clock -period 10.000 -name sys_clk_pin -waveform {0.000 5.000} -add [get_ports { clk_100m }];

# BTN0 reset (J2)
set_property -dict { PACKAGE_PIN J2  IOSTANDARD LVCMOS33 } [get_ports { btn0 }];

# Slide switches
set_property -dict { PACKAGE_PIN V2  IOSTANDARD LVCMOS33 } [get_ports { sw[0] }]; # THR_SEL[0]
set_property -dict { PACKAGE_PIN U2  IOSTANDARD LVCMOS33 } [get_ports { sw[1] }]; # THR_SEL[1]
set_property -dict { PACKAGE_PIN U1  IOSTANDARD LVCMOS33 } [get_ports { sw[2] }]; # THR_SEL[2]
set_property -dict { PACKAGE_PIN T2  IOSTANDARD LVCMOS33 } [get_ports { sw[3] }]; # SOFT_HARD
set_property -dict { PACKAGE_PIN T1  IOSTANDARD LVCMOS33 } [get_ports { sw[4] }]; # unused (comfort pin removed in ASIC)
set_property -dict { PACKAGE_PIN R2  IOSTANDARD LVCMOS33 } [get_ports { sw[5] }]; # BYPASS
set_property -dict { PACKAGE_PIN R1  IOSTANDARD LVCMOS33 } [get_ports { sw[6] }]; # unused (auto-track removed in ASIC)
set_property -dict { PACKAGE_PIN P2  IOSTANDARD LVCMOS33 } [get_ports { sw[7] }]; # TEST_EN (factory self-test)

# LEDs
set_property -dict { PACKAGE_PIN G1  IOSTANDARD LVCMOS33 } [get_ports { led[0]  }]; # TEST_DONE
set_property -dict { PACKAGE_PIN G2  IOSTANDARD LVCMOS33 } [get_ports { led[1]  }]; # TEST_PASS
set_property -dict { PACKAGE_PIN F1  IOSTANDARD LVCMOS33 } [get_ports { led[2]  }]; # TEST_FAIL
set_property -dict { PACKAGE_PIN F2  IOSTANDARD LVCMOS33 } [get_ports { led[3]  }]; # TEST_SO
set_property -dict { PACKAGE_PIN E1  IOSTANDARD LVCMOS33 } [get_ports { led[4]  }]; # off
set_property -dict { PACKAGE_PIN E2  IOSTANDARD LVCMOS33 } [get_ports { led[5]  }]; # off
set_property -dict { PACKAGE_PIN E3  IOSTANDARD LVCMOS33 } [get_ports { led[6]  }]; # off
set_property -dict { PACKAGE_PIN E5  IOSTANDARD LVCMOS33 } [get_ports { led[7]  }]; # MMCM LOCKED
set_property -dict { PACKAGE_PIN A4  IOSTANDARD LVCMOS33 } [get_ports { led15   }]; # STATUS_LED

# PmodA I2S (A13 = mic data in, internal pulldown as in reference)
set_property -dict { PACKAGE_PIN A14 IOSTANDARD LVCMOS33 } [get_ports { pmoda_bclk   }];
set_property -dict { PACKAGE_PIN B14 IOSTANDARD LVCMOS33 } [get_ports { pmoda_ws     }];
set_property -dict { PACKAGE_PIN A13 IOSTANDARD LVCMOS33 PULLDOWN TRUE } [get_ports { pmoda_sd_in  }];
set_property -dict { PACKAGE_PIN B13 IOSTANDARD LVCMOS33 } [get_ports { pmoda_sd_out }];

# 3.5 mm audio jack (PDM)
set_property -dict { PACKAGE_PIN N13 IOSTANDARD LVCMOS33 } [get_ports { audio_l_pwm }];
set_property -dict { PACKAGE_PIN N14 IOSTANDARD LVCMOS33 } [get_ports { audio_r_pwm }];

# ------------------------------------------------------------------------------
# Timing (same intent as reference): asynchronous inputs go through on-chip
# synchronizers; status outputs are not timed; I2S outputs referenced to clk_12m.
# ------------------------------------------------------------------------------
set_false_path -from [get_ports { btn0 sw[*] pmoda_sd_in }]
set_false_path -to   [get_ports { led[*] led15 audio_l_pwm audio_r_pwm }]
set_output_delay -clock [get_clocks -of_objects [get_pins u_clk/u_mmcm_12m/CLKOUT0]] -max 15.0 [get_ports { pmoda_bclk pmoda_ws pmoda_sd_out }]
set_output_delay -clock [get_clocks -of_objects [get_pins u_clk/u_mmcm_12m/CLKOUT0]] -min 0.0  [get_ports { pmoda_bclk pmoda_ws pmoda_sd_out }]

# ------------------------------------------------------------------------------
# FPGA-only additions (no RTL change): mark the ASIC's existing first-stage
# synchronizer flops as ASYNC_REG so placement keeps them together (CDC-2),
# CFGBVS/CONFIG_VOLTAGE intentionally not set: the reference project does not
# state the bank-0 VCCO, so DRC CFGBVS-1 (warning) is left as in topv6.
# ------------------------------------------------------------------------------
set_property ASYNC_REG TRUE [get_cells -quiet -hier -regexp {.*u_core/(thr_sync_[01]|sh_sync_[01]|byp_sync_[01]|rst_sync_[01])_reg.*}]
set_property ASYNC_REG TRUE [get_cells -quiet -hier -regexp {.*u_core/u_i2s_rx/sd_sync_[01]_reg}]
set_property ASYNC_REG TRUE [get_cells -quiet -hier -regexp {.*u_factory_test/(te_reg\[[01]\]|rs[01]_reg)}]
