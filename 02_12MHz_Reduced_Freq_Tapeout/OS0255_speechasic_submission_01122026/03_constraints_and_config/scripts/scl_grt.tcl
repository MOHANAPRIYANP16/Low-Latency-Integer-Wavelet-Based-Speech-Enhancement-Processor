# LibreLane Global Routing for SCL 0.8um CP8D: disables partial-slack layerRC bug in OpenROAD
source $::env(SCRIPTS_DIR)/openroad/common/io.tcl
read_current_odb
source $::env(SCRIPTS_DIR)/openroad/common/dpl_cell_pad.tcl

set_propagated_clock [all_clocks]

if { ![info exists ::grt_preamble] } {
    set ::grt_preamble 1

    source $::env(SCRIPTS_DIR)/openroad/common/set_routing_layers.tcl
    source $::env(SCRIPTS_DIR)/openroad/common/set_layer_adjustments.tcl

    set_macro_extension $::env(GRT_MACRO_EXTENSION)
}

set arg_list [list]
lappend arg_list -congestion_iterations $::env(GRT_OVERFLOW_ITERS)
lappend arg_list -critical_nets_percentage 0
lappend arg_list -verbose
append_if_flag arg_list GRT_ALLOW_CONGESTION -allow_congestion

log_cmd global_route {*}$arg_list

write_guide $::env(STEP_DIR)/after_grt.guide

source $::env(SCRIPTS_DIR)/openroad/common/set_rc.tcl
estimate_parasitics -global_routing

write_views
