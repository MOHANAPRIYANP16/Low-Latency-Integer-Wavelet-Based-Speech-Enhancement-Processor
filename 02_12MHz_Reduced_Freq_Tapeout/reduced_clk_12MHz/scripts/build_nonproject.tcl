# ==============================================================================
# build_nonproject.tcl - same sources, constraints and reports as build.tcl, but
# non-project (in-memory) flow: it does not open or lock the .xpr / .runs, so it
# can run while the project is open in the Vivado GUI.
#   vivado -mode batch -source scripts/build_nonproject.tcl
# Output: reports/vivado/*.rpt and reports/vivado/boolean_top_dft.bit
# ==============================================================================
set root [file normalize [file dirname [info script]]/..]
set rpt  "$root/reports/vivado"
file mkdir $rpt
set part xc7s50csga324-1

set files [list rtl/asic/clk_gen.v rtl/asic/i2s_rx.v rtl/asic/i2s_tx.v \
    rtl/asic/hpf_dc_blocker.v rtl/asic/lifting_alu.v rtl/asic/noise_tracker.v \
    rtl/asic/threshold_unit.v rtl/asic/dsp_sequencer.v rtl/asic/se_asic_core.v \
    rtl/asic/pwm_dac.v rtl/asic/factory_test.v rtl/asic/speechasic.v \
    ip/clk_12m/clk_12m_mmcm.v rtl/fpga/fpga_reset_sync.v \
    rtl/fpga/frame_buffer_fpga.v rtl/fpga/boolean_top_dft.v]
# rtl/asic/frame_buffer.v is intentionally excluded (LTCH11 cells; FPGA uses frame_buffer_fpga.v)
foreach f $files { read_verilog "$root/$f" }
read_xdc "$root/constraints/boolean_board_dft.xdc"

synth_design -top boolean_top_dft -part $part -include_dirs "$root/rtl/asic"
report_utilization        -file "$rpt/post_synth_utilization.rpt"
report_utilization -hierarchical -file "$rpt/post_synth_utilization_hier.rpt"
report_timing_summary     -file "$rpt/post_synth_timing_summary.rpt"
check_timing -verbose     -file "$rpt/post_synth_check_timing.rpt"
set fh [open "$rpt/post_synth_latch_blackbox_audit.rpt" w]
puts $fh "Latches (LDCE/LDPE): [llength [get_cells -hier -quiet -filter {PRIMITIVE_TYPE =~ REGISTER.LATCH.*}]]"
puts $fh "Black boxes        : [llength [get_cells -hier -quiet -filter {IS_BLACKBOX}]]"
puts $fh "LUTRAM cells       : [llength [get_cells -hier -quiet -filter {PRIMITIVE_GROUP == DMEM}]]"
puts $fh "BUFG               : [llength [get_cells -hier -quiet -filter {REF_NAME == BUFG}]]"
puts $fh "MMCME2_ADV         : [llength [get_cells -hier -quiet -filter {REF_NAME =~ MMCME2*}]]"
close $fh

opt_design
place_design
phys_opt_design
route_design

report_utilization          -file "$rpt/post_route_utilization.rpt"
report_utilization -hierarchical -file "$rpt/post_route_utilization_hier.rpt"
report_timing_summary -max_paths 10 -report_unconstrained -file "$rpt/post_route_timing_summary.rpt"
report_route_status         -file "$rpt/post_route_status.rpt"
report_drc                  -file "$rpt/post_route_drc.rpt"
report_methodology          -file "$rpt/post_route_methodology.rpt"
report_cdc -details         -file "$rpt/post_route_cdc.rpt"
report_clock_interaction    -file "$rpt/post_route_clock_interaction.rpt"
report_clock_utilization    -file "$rpt/post_route_clock_utilization.rpt"
report_io                   -file "$rpt/post_route_io.rpt"
report_power                -file "$rpt/post_route_power.rpt"
report_clocks               -file "$rpt/post_route_clocks.rpt"

write_bitstream -force "$rpt/boolean_top_dft.bit"
puts "BUILD_DONE bit=$rpt/boolean_top_dft.bit"
