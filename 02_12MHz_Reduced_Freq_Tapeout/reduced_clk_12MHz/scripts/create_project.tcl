# ==============================================================================
# create_project.tcl
# Creates the independent Vivado project reduced_clk_12MHz.xpr
# (reduced-area SE-ASIC-001 + factory self-test on the Boolean board) and,
# unless -tclargs noBuild is given, runs synth -> impl -> bitstream and exports
# reports to reports/vivado/.
#
#   vivado -mode batch -source scripts/create_project.tcl
#   vivado -mode batch -source scripts/create_project.tcl -tclargs noBuild
# ==============================================================================
set proj_dir  [file normalize [file dirname [info script]]/..]
set proj_name "reduced_clk_12MHz"
set part_name "xc7s50csga324-1"
set do_build  [expr {!([llength $argv] > 0 && [lindex $argv 0] eq "noBuild")}]

create_project -force $proj_name $proj_dir -part $part_name
set_property target_language Verilog [current_project]

# ---- ASIC RTL (unchanged copies of OS0255 submission 02_rtl) --------------------------------
# rtl/asic/frame_buffer.v is deliberately NOT added: it instantiates the SCL
# LTCH11 cell under `ifdef SYNTHESIS. rtl/fpga/frame_buffer_fpga.v provides the
# same module (proven cycle-equivalent by tb/tb_fb_equiv.v).
set asic_files [list \
    rtl/asic/dsp_params.vh \
    rtl/asic/clk_gen.v \
    rtl/asic/i2s_rx.v \
    rtl/asic/i2s_tx.v \
    rtl/asic/hpf_dc_blocker.v \
    rtl/asic/lifting_alu.v \
    rtl/asic/noise_tracker.v \
    rtl/asic/threshold_unit.v \
    rtl/asic/dsp_sequencer.v \
    rtl/asic/se_asic_core.v \
    rtl/asic/pwm_dac.v \
    rtl/asic/factory_test.v \
    rtl/asic/speechasic.v ]
# ---- FPGA-only integration ----------------------------------------------------
set fpga_files [list \
    ip/clk_12m/clk_12m_mmcm.v \
    rtl/fpga/fpga_reset_sync.v \
    rtl/fpga/frame_buffer_fpga.v \
    rtl/fpga/boolean_top_dft.v ]

foreach f [concat $asic_files $fpga_files] { add_files -norecurse -fileset sources_1 "$proj_dir/$f" }
set_property file_type "Verilog Header" [get_files "$proj_dir/rtl/asic/dsp_params.vh"]
set_property include_dirs [list "$proj_dir/rtl/asic"] [get_fileset sources_1]
set_property top boolean_top_dft [get_fileset sources_1]

add_files -fileset constrs_1 -norecurse "$proj_dir/constraints/boolean_board_dft.xdc"

# ---- simulation fileset (xsim; uses real UNISIM primitives) -------------------
add_files -fileset sim_1 -norecurse [list \
    "$proj_dir/tb/tb_speechasic_dft.v" \
    "$proj_dir/tb/tb_board_compare.v" ]
set_property include_dirs [list "$proj_dir/rtl/asic"] [get_fileset sim_1]
set_property top tb_speechasic_dft [get_fileset sim_1]
set_property -name {xsim.simulate.runtime} -value {all} -objects [get_fileset sim_1]

update_compile_order -fileset sources_1
update_compile_order -fileset sim_1

if {!$do_build} { puts "Project created (no build): $proj_dir/$proj_name.xpr"; return }

source "$proj_dir/scripts/build.tcl"
