# LibreLane Global Placement for SCL 0.8um CP8D with 1-site right cell padding (density <= 0.40)
source $::env(SCRIPTS_DIR)/openroad/common/io.tcl
source $::env(SCRIPTS_DIR)/openroad/common/resizer.tcl

read_current_odb
set_dont_touch_objects

set placement_needed 0
foreach inst [$::block getInsts] {
    if { ![$inst isFixed] } {
        set placement_needed 1
        break
    }
}

if { !$placement_needed } {
    write_views
    exit_unless_gui
}

set arg_list [list]
lappend arg_list -density [expr $::env(PL_TARGET_DENSITY_PCT) / 100.0]

if { [info exists ::env(PL_TIMING_DRIVEN)] && $::env(PL_TIMING_DRIVEN) } {
    source $::env(SCRIPTS_DIR)/openroad/common/set_rc.tcl
    lappend arg_list -timing_driven
}

if { [info exists ::env(PL_ROUTABILITY_DRIVEN)] && $::env(PL_ROUTABILITY_DRIVEN) } {
    source $::env(SCRIPTS_DIR)/openroad/common/set_routing_layers.tcl
    set_macro_extension $::env(GRT_MACRO_EXTENSION)
    source $::env(SCRIPTS_DIR)/openroad/common/set_layer_adjustments.tcl
    lappend arg_list -routability_driven
    if { [info exists ::env(PL_ROUTABILITY_OVERFLOW_THRESHOLD)] } {
        lappend arg_list -routability_check_overflow $::env(PL_ROUTABILITY_OVERFLOW_THRESHOLD)
    }
}

if { $::env(PL_SKIP_INITIAL_PLACEMENT) } {
    lappend arg_list -skip_initial_place
}

if { [info exists ::env(__PL_SKIP_IO)] && $::env(__PL_SKIP_IO) == "1" } {
    lappend arg_list -skip_io
}

lappend arg_list -pad_right 1 -pad_left 0
lappend arg_list -init_wirelength_coef $::env(PL_WIRE_LENGTH_COEF)

log_cmd global_placement {*}$arg_list

unset_dont_touch_objects
source $::env(SCRIPTS_DIR)/openroad/common/set_rc.tcl
estimate_parasitics -placement
write_views
report_design_area_metrics
