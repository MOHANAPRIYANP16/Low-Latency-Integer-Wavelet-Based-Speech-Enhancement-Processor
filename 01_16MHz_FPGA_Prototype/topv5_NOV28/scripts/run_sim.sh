#!/usr/bin/env bash
# ==============================================================================
# File: run_sim.sh
# Description: Master regression test suite executing all 6 verification layers
# ==============================================================================
set -e

mkdir -p sim

echo "================================================================================"
echo "LAYER 1: Standalone Unit Functional Testbench (tb_threshold_unit.v)"
echo "================================================================================"
iverilog -g2001 -I rtl -o sim/tb_threshold_unit.vvp rtl/threshold_unit.v tb/tb_threshold_unit.v
vvp sim/tb_threshold_unit.vvp

echo ""
echo "================================================================================"
echo "LAYER 2: 100,000-Vector Exhaustive & Corner Verification (tb_threshold_exhaustive.v)"
echo "================================================================================"
iverilog -g2001 -I rtl -o sim/tb_threshold_exhaustive.vvp rtl/threshold_unit.v tb/tb_threshold_exhaustive.v
vvp sim/tb_threshold_exhaustive.vvp

echo ""
echo "================================================================================"
echo "LAYER 3: Boolean Top I2S Protocol, 16.384 MHz MMCM, BYPASS & THR=0 (tb_i2s_rigorous.v)"
echo "================================================================================"
iverilog -g2012 -I rtl -o sim/tb_i2s_rigorous.vvp \
  tb/sim_fpga_prims.v \
  rtl/boolean_top.v \
  rtl/se_asic_core.v \
  rtl/clk_gen.v \
  rtl/i2s_rx.v \
  rtl/hpf_dc_blocker.v \
  rtl/frame_buffer.v \
  rtl/dsp_sequencer.v \
  rtl/lifting_alu.v \
  rtl/noise_tracker.v \
  rtl/threshold_unit.v \
  rtl/i2s_tx.v \
  rtl/pwm_dac.v \
  tb/tb_i2s_rigorous.v
vvp sim/tb_i2s_rigorous.vvp

echo ""
echo "================================================================================"
echo "LAYER 4: 3-Level LeGall 5/3 Wavelet Roundtrip <=800 Cycles (tb_lifting_roundtrip.v)"
echo "================================================================================"
iverilog -g2012 -I rtl -o sim/tb_lifting_roundtrip.vvp \
  rtl/dsp_sequencer.v \
  rtl/lifting_alu.v \
  rtl/noise_tracker.v \
  rtl/threshold_unit.v \
  rtl/frame_buffer.v \
  tb/tb_lifting_roundtrip.v
vvp sim/tb_lifting_roundtrip.vvp

echo ""
echo "================================================================================"
echo "LAYER 5: Autonomous Minimum Statistics Noise Tracker (tb_noise_tracker.v)"
echo "================================================================================"
iverilog -g2012 -I rtl -o sim/tb_noise_tracker.vvp \
  rtl/noise_tracker.v \
  tb/tb_noise_tracker.v
vvp sim/tb_noise_tracker.vvp

echo ""
echo "================================================================================"
echo "LAYER 6: Pure SE-ASIC-001 Rev 1.1 Core @ 16.384 MHz (tb_se_asic_core.v)"
echo "================================================================================"
iverilog -g2001 -I rtl -o sim/tb_se_asic_core.vvp \
  rtl/se_asic_core.v \
  rtl/clk_gen.v \
  rtl/i2s_rx.v \
  rtl/hpf_dc_blocker.v \
  rtl/frame_buffer.v \
  rtl/dsp_sequencer.v \
  rtl/lifting_alu.v \
  rtl/noise_tracker.v \
  rtl/threshold_unit.v \
  rtl/i2s_tx.v \
  tb/tb_se_asic_core.v
vvp sim/tb_se_asic_core.vvp

echo ""
echo "================================================================================"
echo ">>> MASTER REGRESSION SUITE COMPLETE: ALL 6 VERIFICATION LAYERS PASSED! <<<"
echo "================================================================================"
