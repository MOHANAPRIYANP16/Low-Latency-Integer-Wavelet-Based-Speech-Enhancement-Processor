source $::env(SCRIPTS_DIR)/openroad/common/io.tcl
read_current_odb

set remove_list [list "CORNER"]
if {[info exists ::env(FILL_CELL)]} {
    foreach fc $::env(FILL_CELL) {
        lappend remove_list $fc
    }
}
set sim_v [file join $::env(STEP_DIR) "$::env(DESIGN_NAME).sim.v"]
write_verilog -remove_cells $remove_list $sim_v
puts "\[INFO\] Wrote filler-free post-layout simulation Verilog: $sim_v"
