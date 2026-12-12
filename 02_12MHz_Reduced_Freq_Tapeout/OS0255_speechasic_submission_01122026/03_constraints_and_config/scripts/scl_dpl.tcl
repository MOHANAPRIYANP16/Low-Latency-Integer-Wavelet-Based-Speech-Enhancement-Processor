# LibreLane Detailed Placement for SCL 0.8um CP8D with 1-site right cell padding
source $::env(SCRIPTS_DIR)/openroad/common/io.tcl
read_current_odb

set_placement_padding -global -right 1 -left 0
foreach wildcard $::env(CELL_PAD_EXCLUDE) {
    set_placement_padding -masters $wildcard -right 0 -left 0
}

remove_fillers
log_cmd detailed_placement \
    -max_displacement [subst { $::env(PL_MAX_DISPLACEMENT_X) $::env(PL_MAX_DISPLACEMENT_Y) }]

if { [info exists ::env(PL_OPTIMIZE_MIRRORING)] && $::env(PL_OPTIMIZE_MIRRORING) } {
    optimize_mirroring
}
check_placement -verbose
write_views
report_design_area_metrics
