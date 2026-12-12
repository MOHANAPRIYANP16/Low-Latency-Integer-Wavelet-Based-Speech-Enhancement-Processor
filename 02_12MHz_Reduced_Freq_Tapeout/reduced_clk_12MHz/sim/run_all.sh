#!/usr/bin/env bash
# ==============================================================================
# run_all.sh - full Icarus Verilog regression for reduced_clk_12MHz
# usage (from project root):  bash sim/run_all.sh [NSAMP]
# Logs: reports/sim/*.log ; summary: reports/sim/SUMMARY.txt
# ==============================================================================
set -u
cd "$(dirname "$0")/.."
NSAMP=${1:-4096}
LOG=reports/sim
OUT=sim/out
WORK=sim/work
mkdir -p $LOG $OUT $WORK
: > $LOG/SUMMARY.txt

ASIC="rtl/asic/clk_gen.v rtl/asic/dsp_sequencer.v rtl/asic/factory_test.v \
rtl/asic/hpf_dc_blocker.v rtl/asic/i2s_rx.v rtl/asic/i2s_tx.v rtl/asic/lifting_alu.v \
rtl/asic/noise_tracker.v rtl/asic/pwm_dac.v rtl/asic/se_asic_core.v \
rtl/asic/speechasic.v rtl/asic/threshold_unit.v"
FPGA="ip/clk_12m/clk_12m_mmcm.v rtl/fpga/fpga_reset_sync.v \
rtl/fpga/frame_buffer_fpga.v rtl/fpga/boolean_top_dft.v"
R=reference_topv6_rtl
REF="$R/boolean_top.v $R/se_asic_core.v $R/clk_gen.v $R/i2s_rx.v $R/hpf_dc_blocker.v \
$R/frame_buffer.v $R/dsp_sequencer.v $R/lifting_alu.v $R/noise_tracker.v \
$R/threshold_unit.v $R/i2s_tx.v $R/pwm_dac.v"

result() { echo "$1" | tee -a $LOG/SUMMARY.txt; }

# 1. elaboration / lint (-Wall) of ASIC tape-out top and FPGA top
iverilog -g2001 -Wall -I rtl/asic -s speechasic -o $OUT/lint_asic.vvp $ASIC rtl/asic/frame_buffer.v \
  > $LOG/01_lint_asic.log 2>&1; rc=$?
grep -v "timescale" $LOG/01_lint_asic.log | grep -qi "warn\|error"; w=$?
[ $rc -eq 0 ] && [ $w -ne 0 ] && result "01 lint ASIC top (speechasic)          : PASS (0 warnings)" \
                              || result "01 lint ASIC top (speechasic)          : CHECK $LOG/01_lint_asic.log"
iverilog -g2001 -Wall -I rtl/asic -s boolean_top_dft -o $OUT/lint_fpga.vvp tb/sim_fpga_prims.v $FPGA $ASIC \
  > $LOG/02_lint_fpga.log 2>&1; rc=$?
grep -v "timescale" $LOG/02_lint_fpga.log | grep -qi "warn\|error"; w=$?
[ $rc -eq 0 ] && [ $w -ne 0 ] && result "02 lint FPGA top (boolean_top_dft)     : PASS (0 warnings)" \
                              || result "02 lint FPGA top (boolean_top_dft)     : CHECK $LOG/02_lint_fpga.log"

# 2. frame buffer equivalence ASIC latch model vs FPGA LUTRAM model
sed 's/^module frame_buffer /module frame_buffer_asic /' rtl/asic/frame_buffer.v > $OUT/frame_buffer_asic_renamed.v
iverilog -g2001 -I rtl/asic -o $OUT/fb.vvp $OUT/frame_buffer_asic_renamed.v rtl/fpga/frame_buffer_fpga.v tb/tb_fb_equiv.v \
  && vvp -n $OUT/fb.vvp > $LOG/03_fb_equiv.log 2>&1
result "03 frame_buffer ASIC vs FPGA equiv     : $(grep -o 'RESULT: .*' $LOG/03_fb_equiv.log)"

# 3. DFT factory self-test, both buffer models
#    04: GOLDEN from the RTL (speechasic default, 34D4 after F1 fix) -> must PASS
#    05: negative check, old stale GOLDEN 21D5 forced -> must report mismatch (FAIL path works)
for fb in asic fpga; do
  [ $fb = asic ] && F=rtl/asic/frame_buffer.v || F=rtl/fpga/frame_buffer_fpga.v
  iverilog -g2001 -I rtl/asic -o $OUT/dft_$fb.vvp $ASIC $F tb/tb_speechasic_dft.v     && vvp -n $OUT/dft_$fb.vvp > $LOG/04_dft_${fb}_rtl_golden.log 2>&1
  result "04 DFT self-test [$fb buf, RTL GOLDEN]   : $(grep -o 'RESULT: .*' $LOG/04_dft_${fb}_rtl_golden.log)"
  iverilog -g2001 "-DTB_GOLDEN=16'h21D5" -I rtl/asic -o $OUT/dft_${fb}_g.vvp $ASIC $F tb/tb_speechasic_dft.v     && vvp -n $OUT/dft_${fb}_g.vvp > $LOG/05_dft_${fb}_neg_21D5.log 2>&1
  result "05 DFT negative [$fb buf, forced 21D5]  : $(grep -o 'RESULT: .*' $LOG/05_dft_${fb}_neg_21D5.log)"
done

# 4. board-level comparative simulation (identical stimulus, identical TB)
(cd $WORK && python -I ../gen_stim.py $NSAMP > /dev/null)
iverilog -g2001 -DDUT_DFT -DNSAMP=$NSAMP -I rtl/asic -o $WORK/dft.vvp tb/sim_fpga_prims.v $FPGA $ASIC tb/tb_board_compare.v
iverilog -g2001 -DDUT_ASIC -DNSAMP=$NSAMP -I rtl/asic -o $WORK/asic.vvp $ASIC rtl/asic/frame_buffer.v tb/tb_board_compare.v
iverilog -g2001 -DNSAMP=$NSAMP -I $R -o $WORK/ref.vvp tb/sim_fpga_prims.v $REF tb/tb_board_compare.v
(cd $WORK && vvp -n dft.vvp "+OUT" > ../../$LOG/06_board_dft.log 2>&1 && mv board_out.txt dft_out.txt) &
P1=$!
mkdir -p $WORK/ref && cp $WORK/stim.hex $WORK/seg_sw.hex $WORK/ref/
(cd $WORK/ref && vvp -n ../ref.vvp > ../../../$LOG/07_board_ref.log 2>&1 && mv board_out.txt ../ref_out.txt) &
P2=$!
mkdir -p $WORK/asic && cp $WORK/stim.hex $WORK/seg_sw.hex $WORK/asic/
(cd $WORK/asic && vvp -n ../asic.vvp > ../../../$LOG/07b_board_asic.log 2>&1 && mv board_out.txt ../asic_out.txt) &
P3=$!
wait $P1 $P2 $P3
result "06 board sim reduced+DFT (FPGA top)    : $(grep -o 'RESULT: .*' $LOG/06_board_dft.log)"
result "07b board sim pure ASIC RTL (speechasic): $(grep -o 'RESULT: .*' $LOG/07b_board_asic.log)"
result "07 board sim reference topv6           : $(grep -o 'RESULT: .*' $LOG/07_board_ref.log)"
python -I sim/analyze_compare.py $WORK > $LOG/08_compare.log 2>&1
cp $WORK/compare_report.txt $LOG/compare_report.txt 2>/dev/null
result "08 comparative analysis                : $(grep -o 'RESULT: .*' $LOG/08_compare.log)"
echo "logs in $LOG"
