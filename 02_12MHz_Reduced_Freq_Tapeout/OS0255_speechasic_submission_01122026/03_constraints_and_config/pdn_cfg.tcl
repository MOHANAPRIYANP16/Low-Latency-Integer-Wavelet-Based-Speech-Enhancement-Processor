# LibreLane PDN Configuration for SCL 0.8um CP8D (scl_cp8d)
# Preserves foundry followpin and dual-layer core ring architecture from pdn_cp8d.tcl.

source $::env(SCRIPTS_DIR)/openroad/common/io.tcl
source $::env(SCRIPTS_DIR)/openroad/common/set_global_connections.tcl
set_global_connections

set_voltage_domain -name CORE -power $::env(VDD_NET) -ground $::env(GND_NET)

define_pdn_grid \
    -name "Core_1" \
    -voltage_domain CORE \
    -pins "metal2"

add_pdn_stripe \
    -grid "Core_1" \
    -layer $::env(PDN_RAIL_LAYER) \
    -width $::env(PDN_RAIL_WIDTH) \
    -followpins \
    -extend_to_core_ring

add_pdn_connect \
    -grid "Core_1" \
    -layers [list $::env(PDN_RAIL_LAYER) $::env(PDN_VERTICAL_LAYER)]

add_pdn_ring \
    -grid "Core_1" \
    -layer [list $::env(PDN_HORIZONTAL_LAYER) $::env(PDN_VERTICAL_LAYER)] \
    -widths [list $::env(PDN_CORE_RING_HWIDTH) $::env(PDN_CORE_RING_VWIDTH)] \
    -spacings [list $::env(PDN_CORE_RING_HSPACING) $::env(PDN_CORE_RING_VSPACING)] \
    -core_offsets [list $::env(PDN_CORE_RING_HOFFSET) $::env(PDN_CORE_RING_VOFFSET)]
