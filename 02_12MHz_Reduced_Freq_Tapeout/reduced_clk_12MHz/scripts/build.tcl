# ==============================================================================
# build.tcl - run synthesis, implementation, bitstream on the open project and
# export every sign-off report to reports/vivado/.
# Called by create_project.tcl, or on an existing project:
#   vivado -mode batch -source scripts/build.tcl reduced_clk_12MHz.xpr
# ==============================================================================
set proj_dir [file normalize [file dirname [info script]]/..]
set rpt      "$proj_dir/reports/vivado"
file mkdir $rpt

reset_run synth_1
launch_runs synth_1 -jobs 4
wait_on_run synth_1
if {[get_property PROGRESS [get_runs synth_1]] ne "100%"} { error "synth_1 failed" }

open_run synth_1 -name synth_1
report_utilization        -file "$rpt/post_synth_utilization.rpt"
report_utilization -hierarchical -file "$rpt/post_synth_utilization_hier.rpt"
report_timing_summary     -file "$rpt/post_synth_timing_summary.rpt"
check_timing -verbose     -file "$rpt/post_synth_check_timing.rpt"
# latch / black-box audit
set fh [open "$rpt/post_synth_latch_blackbox_audit.rpt" w]
puts $fh "Latches (LDCE/LDPE): [llength [get_cells -hier -quiet -filter {PRIMITIVE_TYPE =~ REGISTER.LATCH.*}]]"
puts $fh "Black boxes        : [llength [get_cells -hier -quiet -filter {IS_BLACKBOX}]]"
puts $fh "LUTRAM cells       : [llength [get_cells -hier -quiet -filter {PRIMITIVE_GROUP == DMEM}]]"
puts $fh "BUFG               : [llength [get_cells -hier -quiet -filter {REF_NAME == BUFG}]]"
puts $fh "MMCME2_ADV         : [llength [get_cells -hier -quiet -filter {REF_NAME =~ MMCME2*}]]"
close $fh
close_design

launch_runs impl_1 -to_step write_bitstream -jobs 4
wait_on_run impl_1
if {[get_property PROGRESS [get_runs impl_1]] ne "100%"} { error "impl_1 failed" }

open_run impl_1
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

set bit [glob -nocomplain "$proj_dir/*.runs/impl_1/*.bit"]
if {[llength $bit]} { file copy -force [lindex $bit 0] "$rpt/boolean_top_dft.bit" }
puts "BUILD_DONE bit=$bit"
