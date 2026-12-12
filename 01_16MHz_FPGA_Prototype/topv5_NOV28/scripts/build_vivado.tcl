# ==============================================================================
# File: build_vivado.tcl
# Board: RealDigital Boolean Board (Spartan-7 XC7S50-CSGA324)
# Project: SE-ASIC-001 Audio Denoising / I2S Implementation
# Run command: vivado -mode batch -source scripts/build_vivado.tcl
# ==============================================================================

set output_dir ./build
file mkdir $output_dir

# 1. Define FPGA Part (Spartan-7 XC7S50-CSGA324-1)
set_part xc7s50csga324-1

# 2. Add RTL Source Files
set_property include_dirs ./rtl [current_fileset]
read_verilog {
    ./rtl/clk_gen.v
    ./rtl/i2s_rx.v
    ./rtl/hpf_dc_blocker.v
    ./rtl/frame_buffer.v
    ./rtl/dsp_sequencer.v
    ./rtl/lifting_alu.v
    ./rtl/noise_tracker.v
    ./rtl/threshold_unit.v
    ./rtl/i2s_tx.v
    ./rtl/pwm_dac.v
    ./rtl/se_asic_core.v
    ./rtl/boolean_top.v
}

# 3. Add Physical & Timing Constraints
read_xdc ./constraints/boolean_board.xdc

# 4. Run Synthesis
synth_design -top boolean_top -part xc7s50csga324-1 -include_dirs ./rtl
write_checkpoint -force $output_dir/post_synth.dcp
report_utilization -file $output_dir/post_synth_util.rpt
report_timing_summary -file $output_dir/post_synth_timing.rpt

# 5. Optimization & Placement
opt_design
place_design
write_checkpoint -force $output_dir/post_place.dcp

# 6. Routing
route_design
write_checkpoint -force $output_dir/post_route.dcp
report_route_status -file $output_dir/post_route_status.rpt
report_timing_summary -file $output_dir/post_route_timing.rpt
report_utilization -file $output_dir/post_route_util.rpt
report_drc -file $output_dir/post_route_drc.rpt

# 7. Generate Bitstream
write_bitstream -force $output_dir/boolean_top.bit

puts "=================================================================="
puts " Vivado Bitstream Build Complete! Output: $output_dir/boolean_top.bit"
puts "=================================================================="
