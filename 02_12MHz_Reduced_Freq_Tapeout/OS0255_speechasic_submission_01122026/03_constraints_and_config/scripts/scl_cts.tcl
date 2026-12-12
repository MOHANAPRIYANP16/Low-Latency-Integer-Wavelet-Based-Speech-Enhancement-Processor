# LibreLane CTS for SCL 0.8um CP8D: non-inverting BUFF00 tree on primary clock root + 1-site right padding
source $::env(SCRIPTS_DIR)/openroad/common/io.tcl
source $::env(SCRIPTS_DIR)/openroad/common/resizer.tcl

read_current_odb
source $::env(SCRIPTS_DIR)/openroad/common/set_rc.tcl
estimate_parasitics -placement

puts "\[INFO\] Configuring cts characterization…"
set cts_characterization_args [list]
if { [info exists ::env(CTS_MAX_CAP)] } {
    lappend cts_characterization_args -max_cap [expr {$::env(CTS_MAX_CAP) * 1e-12}]
}
if { [info exists ::env(CTS_MAX_SLEW)] } {
    lappend cts_characterization_args -max_slew [expr {$::env(CTS_MAX_SLEW) * 1e-9}]
}
log_cmd configure_cts_characterization {*}$cts_characterization_args

set arg_list [list]
lappend arg_list -buf_list $::env(CTS_CLK_BUFFERS)
lappend arg_list -root_buf $::env(CTS_ROOT_BUFFER)
lappend arg_list -clk_nets $::env(CLOCK_NET)
append_if_exists_argument arg_list CTS_SINK_CLUSTERING_SIZE -sink_clustering_size
append_if_exists_argument arg_list CTS_SINK_CLUSTERING_MAX_DIAMETER -sink_clustering_max_diameter
append_if_flag arg_list CTS_SINK_CLUSTERING_ENABLE -sink_clustering_enable

log_cmd clock_tree_synthesis {*}$arg_list

set_propagated_clock [all_clocks]
estimate_parasitics -placement
repair_clock_nets -max_wire_length $::env(CTS_CLK_MAX_WIRE_LENGTH)

# Buffer high-fanout signal/reset nets recursively with BUFF00 (max_fanout = 4 in .lib)
# so every gate stays within foundry fanout/slew limits without global resizer buffer explosion.
proc buffer_high_fanout_net {net_name buf_master_name max_fanout prefix {level 0}} {
    set db [ord::get_db]
    set block [[$db getChip] getBlock]
    set net [$block findNet $net_name]
    if {$net eq "NULL"} { return }
    set buf_master [$db findMaster $buf_master_name]
    set in_mterm [$buf_master findMTerm IN1]
    set out_mterm [$buf_master findMTerm OUT1]
    set sinks {}
    foreach iterm [$net getITerms] {
        if {[$iterm getIoType] eq "INPUT"} {
            set inst [$iterm getInst]
            lassign [$inst getOrigin] x y
            lappend sinks [list $x $y $iterm]
        }
    }
    set n_sinks [llength $sinks]
    if {$n_sinks <= $max_fanout} { return }
    set sorted_sinks [lsort -integer -index 0 [lsort -integer -index 1 $sinks]]
    set idx 0
    set buf_id 0
    while {$idx < $n_sinks} {
        set end_idx [expr {min($idx + $max_fanout - 1, $n_sinks - 1)}]
        set chunk [lrange $sorted_sinks $idx $end_idx]
        set sx 0
        set sy 0
        foreach item $chunk {
            incr sx [lindex $item 0]
            incr sy [lindex $item 1]
        }
        set cx [expr {$sx / [llength $chunk]}]
        set cy [expr {$sy / [llength $chunk]}]
        set binst [odb::dbInst_create $block $buf_master "${prefix}_L${level}_${buf_id}"]
        $binst setOrigin $cx $cy
        $binst setPlacementStatus PLACED
        set bnet [odb::dbNet_create $block "${prefix}_L${level}_net_${buf_id}"]
        [$binst getITerm $in_mterm] connect $net
        [$binst getITerm $out_mterm] connect $bnet
        foreach item $chunk {
            set siterm [lindex $item 2]
            $siterm disconnect
            $siterm connect $bnet
        }
        incr buf_id
        set idx [expr {$end_idx + 1}]
    }
    puts "\[INFO\] Buffered high-fanout net $net_name L$level ($n_sinks sinks) -> $buf_id $buf_master_name"
    buffer_high_fanout_net $net_name $buf_master_name $max_fanout $prefix [expr {$level + 1}]
}

set hfn_block [ord::get_db_block]
set hfn_idx 0
foreach net [$hfn_block getNets] {
    set st [$net getSigType]
    if {$st eq "POWER" || $st eq "GROUND" || $st eq "CLOCK"} { continue }
    set nname [$net getName]
    if {[string match "clk*" $nname]} { continue }
    if {[llength [$net getITerms]] > 13} {
        buffer_high_fanout_net $nname "BUFF00" 8 "hfn_buf_${hfn_idx}"
        incr hfn_idx
    }
}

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

estimate_parasitics -placement
write_views

puts "%OL_CREATE_REPORT cts.rpt"
report_cts
puts "%OL_END_REPORT"
