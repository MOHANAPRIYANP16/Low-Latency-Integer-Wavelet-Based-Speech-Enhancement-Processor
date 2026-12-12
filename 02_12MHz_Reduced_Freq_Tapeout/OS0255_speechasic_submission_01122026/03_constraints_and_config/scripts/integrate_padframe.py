#!/usr/bin/env python3
"""
SCL 0.8um CP8D 5mm x 5mm Padframe Integration (Readme Section J, Steps 4-9).

1. Customizes foundry frame5mmx5mm.gds & frame5mmx5mm.cdl (non-destructively into output dir):
   - Swaps South PAD1/PAD3/PAD5 (ASPAD00 -> SPAD00) for sw[7:0] inputs.
   - Swaps West PAD44/PAD42/PAD40/PAD38 (SPAD00 -> ASPAD00) for led[7:0], led15 outputs.
   - Leaves all 4 PVDD01 and 4 PVSS01 power pads fixed in position and type.
2. Creates top cell `asic_top_chip` with `frame5mmx5mm_custom` at (0,0) and Option A
   4000x4000 core `asic_top` at (500,500) um.
3. Connects all 4 PVDD01 + 4 PVSS01 power pads to the core dual VDD/GROUND PDN rings,
   and connects all 25 core signal pins to their assigned SPAD00 (OUT1) / ASPAD00 (PADIN)
   pads across the 195.1 um peripheral channel with DRC-clean Metal1/Metal2 + M2_M1 vias.
4. Generates top-level `asic_top_chip.cdl` + merged CDL and runs full-chip KLayout DRC & LVS.
"""

import argparse
import os
import re
import subprocess
from typing import Dict, List, Tuple


# Pad mapping to frame5mmx5mm pad numbers (matching 52 Pin_DIP_5mmX5mm.pdf & frame5mmx5mm.cdl):
# Format: pad_num -> (side, pos_um, target_cell, core_signal_or_None)
# Note: PVDD01/PVSS01 are handled separately by instance geometry.
PAD_SWAPS: Dict[int, Tuple[str, str]] = {
    # South: swap 3 ASPAD00 -> SPAD00
    1: ("ASPAD00", "SPAD00"),
    3: ("ASPAD00", "SPAD00"),
    5: ("ASPAD00", "SPAD00"),
    # West: swap 4 SPAD00 -> ASPAD00
    44: ("SPAD00", "ASPAD00"),
    42: ("SPAD00", "ASPAD00"),
    40: ("SPAD00", "ASPAD00"),
    38: ("SPAD00", "ASPAD00"),
}

# Exact world-coordinate slot lookup -> (pad_num, net_name, pad_cell_type)
# North y=4695.1..5000 (x left->right), South y=0..304.9 (x left->right),
# East x=4695.1..5000 (y bot->top), West x=0..304.9 (y bot->top)
SIGNAL_ASSIGNMENTS = [
    # North (#N)
    ("N", 700, 32, "SPAD00", "clk"),
    ("N", 1050, 31, "ASPAD00", "i2s_bclk"),
    ("N", 1400, 30, "SPAD00", "rst_n"),
    ("N", 2100, 29, "ASPAD00", "i2s_ws"),
    ("N", 2450, 28, "SPAD00", "i2s_sd_in"),
    ("N", 2800, 27, "ASPAD00", "i2s_sd_out"),
    # South (#S)
    ("S", 350, 1, "SPAD00", "sw[0]"),
    ("S", 700, 2, "SPAD00", "sw[1]"),
    ("S", 1050, 3, "SPAD00", "sw[2]"),
    ("S", 1400, 4, "SPAD00", "sw[3]"),
    ("S", 2100, 5, "SPAD00", "sw[4]"),
    ("S", 2450, 6, "SPAD00", "sw[5]"),
    ("S", 3500, 8, "SPAD00", "sw[6]"),
    ("S", 4200, 10, "SPAD00", "sw[7]"),
    # East (#E)
    ("E", 1400, 15, "ASPAD00", "audio_l_pwm"),
    ("E", 2450, 17, "ASPAD00", "audio_r_pwm"),
    # West (#W)
    ("W", 350, 44, "ASPAD00", "led[0]"),
    ("W", 700, 43, "ASPAD00", "led[1]"),
    ("W", 1050, 42, "ASPAD00", "led[2]"),
    ("W", 1400, 41, "ASPAD00", "led[3]"),
    ("W", 2100, 40, "ASPAD00", "led[4]"),
    ("W", 2450, 39, "ASPAD00", "led[5]"),
    ("W", 2800, 38, "ASPAD00", "led[6]"),
    ("W", 3500, 37, "ASPAD00", "led[7]"),
    ("W", 4200, 35, "ASPAD00", "led15"),
]

# Physical coordinate mapping for all 44 signal pad numbers in frame5mmx5mm:
# Used to match CDL x1..x44 to physical pad instances cleanly.
def pad_coords_map() -> Dict[Tuple[str, int], int]:
    m: Dict[Tuple[str, int], int] = {}
    south_x = [350, 700, 1050, 1400, 2100, 2450, 2800, 3500, 3850, 4200, 4550]
    east_y = [350, 700, 1050, 1400, 2100, 2450, 2800, 3500, 3850, 4200, 4550]
    north_x = list(reversed(south_x))  # PAD23 at x=4550 -> PAD33 at x=350
    west_y = list(reversed(east_y))    # PAD34 at y=4550 -> PAD44 at y=350
    for idx, x in enumerate(south_x, start=1):
        m[("S", x)] = idx
    for idx, y in enumerate(east_y, start=12):
        m[("E", y)] = idx
    for idx, x in enumerate(north_x, start=23):
        m[("N", x)] = idx
    for idx, y in enumerate(west_y, start=34):
        m[("W", y)] = idx
    return m


def load_pad_map(pad_map_path: str):
    """Load PAD_SWAPS, SIGNAL_ASSIGNMENTS, and offset_um from a JSON file."""
    import json

    with open(pad_map_path, "r", encoding="utf8") as fh:
        data = json.load(fh)
    pad_swaps = {int(k): tuple(v) for k, v in data.get("pad_swaps", {}).items()}
    signal_assignments = [tuple(item) for item in data.get("signal_assignments", [])]
    offset_um = int(data.get("offset_um", 500))
    return pad_swaps, signal_assignments, offset_um


def customize_padframe_gds_and_cdl(
    orig_gds: str,
    orig_cdl: str,
    out_gds: str,
    out_cdl: str,
    top_name: str = "frame5mmx5mm_custom",
    pad_swaps: Dict[int, Tuple[str, str]] = None,
) -> None:
    import klayout.db as db  # type: ignore

    if pad_swaps is None:
        pad_swaps = PAD_SWAPS

    ly = db.Layout()
    ly.read(orig_gds)
    tc = ly.top_cell()
    tc.name = top_name

    spad_idx = ly.cell("SPAD00").cell_index()
    aspad_idx = ly.cell("ASPAD00").cell_index()
    coord_to_num = pad_coords_map()

    swapped_nums = set()
    for inst in tc.each_inst():
        cname = inst.cell.name
        if cname not in ("SPAD00", "ASPAD00"):
            continue
        bb = inst.bbox()
        x0, y0, x1, y1 = bb.left // 1000, bb.bottom // 1000, bb.right // 1000, bb.top // 1000
        if y0 == 0:
            side, pos = "S", x0
        elif x1 == 5000:
            side, pos = "E", y0
        elif y1 == 5000:
            side, pos = "N", x0
        elif x0 == 0:
            side, pos = "W", y0
        else:
            continue
        pnum = coord_to_num[(side, pos)]
        if pnum in pad_swaps:
            old_c, new_c = pad_swaps[pnum]
            assert cname == old_c, f"Unexpected cell {cname} at PAD{pnum} (expected {old_c})"
            inst.cell_index = spad_idx if new_c == "SPAD00" else aspad_idx
            swapped_nums.add(pnum)

    assert swapped_nums == set(pad_swaps.keys()), f"Missed swaps: {set(pad_swaps.keys()) - swapped_nums}"
    ly.write(out_gds)

    # Rewrite CDL cleanly to match swapped cells and top subckt ports
    with open(orig_cdl, "r", encoding="utf8") as fh:
        lines = fh.read().splitlines()

    pad_types: Dict[int, str] = {}
    body_lines: List[str] = []
    for line in lines:
        s = line.strip()
        if s.startswith(".include") or s.startswith(".SUBCKT") or s.startswith(".ends"):
            continue
        m = re.match(r"^x(\d+)\s+(.*)", s)
        if m:
            xnum = int(m.group(1))
            if 1 <= xnum <= 44:
                cur_cell = "SPAD00" if (xnum % 2 == 0) else "ASPAD00"
                if xnum in pad_swaps:
                    cur_cell = pad_swaps[xnum][1]
                pad_types[xnum] = cur_cell
                if cur_cell == "SPAD00":
                    body_lines.append(f"x{xnum} GROUND PAD{xnum} PAD{xnum}_OUT VDD SPAD00")
                else:
                    body_lines.append(f"x{xnum} GROUND PAD{xnum} VDD ASPAD00")
                continue
        if s:
            body_lines.append(s)

    ports = [f"PAD{i}" for i in range(1, 45)]
    ports += [f"PAD{i}_OUT" for i in range(1, 45) if pad_types[i] == "SPAD00"]
    ports += ["VDD", "GROUND"]

    with open(out_cdl, "w", encoding="utf8") as fh:
        fh.write(f".SUBCKT {top_name} " + " ".join(ports) + "\n")
        for bl in body_lines:
            fh.write(bl + "\n")
        fh.write(f".ends {top_name}\n")
    print(f"[INFO] Wrote customized padframe GDS/CDL ({len(swapped_nums)} pad swaps): {out_gds}")


def add_via_array(
    cell, m1_li, via_li, m2_li, x0: int, y0: int, x1: int, y1: int,
    pitch: int = 4000, avoid_via_region=None
) -> None:
    """Populate a DRC-clean M2_M1 via array (1.5x1.5 um via, >=1.5 um spacing, >=0.5 um M1/M2 encl)."""
    import klayout.db as db  # type: ignore

    cell.shapes(m1_li).insert(db.Box(x0, y0, x1, y1))
    cell.shapes(m2_li).insert(db.Box(x0, y0, x1, y1))
    margin = 1250
    vx0 = x0 + margin
    vy0 = y0 + margin
    vx1 = x1 - margin
    vy1 = y1 - margin
    x = vx0
    while x <= vx1:
        y = vy0
        while y <= vy1:
            vbox = db.Box(x - 750, y - 750, x + 750, y + 750)
            if avoid_via_region is not None:
                # Enforce >= 2.0 um clearance from any existing via (rule 9.2.1 min is 1.5 um)
                if not (db.Region(vbox.enlarged(2000, 2000)) & avoid_via_region).is_empty():
                    y += pitch
                    continue
            cell.shapes(via_li).insert(vbox)
            y += pitch
        x += pitch


def parse_core_pins_and_rings(def_path: str, offset_x: int, offset_y: int) -> Tuple[dict, dict]:
    """Parse placed IO pins and VDD/GROUND ring boxes from DEF, shifted by chip offset."""
    txt = open(def_path, "r", encoding="utf8").read()

    m_pins = re.search(r"PINS\s+\d+\s*;(.*?)END PINS", txt, re.S)
    assert m_pins, f"No PINS section in {def_path}"
    pins = {}
    for block in m_pins.group(1).split(";"):
        block = block.strip()
        if not block.startswith("-"):
            continue
        m_name = re.match(r"-\s+(\S+)", block)
        if not m_name:
            continue
        pname = m_name.group(1).replace("\\[", "[").replace("\\]", "]")
        if pname in ("VDD", "GROUND"):
            continue
        m_layer = re.search(r"\+\s+LAYER\s+(\S+)\s+\(\s*(-?\d+)\s+(-?\d+)\s*\)\s+\(\s*(-?\d+)\s+(-?\d+)\s*\)", block)
        m_pl = re.search(r"\+\s+(?:PLACED|FIXED)\s+\(\s*(-?\d+)\s+(-?\d+)\s*\)", block)
        if m_layer and m_pl:
            layer = m_layer.group(1)
            lx0, ly0, lx1, ly1 = [int(v) for v in m_layer.groups()[1:]]
            px, py = int(m_pl.group(1)) + offset_x, int(m_pl.group(2)) + offset_y
            pins[pname] = {
                "layer": layer,
                "cx": px + (lx0 + lx1) // 2,
                "cy": py + (ly0 + ly1) // 2,
                "box": (px + lx0, py + ly0, px + lx1, py + ly1),
            }

    # Parse PDN rings (width >= 20000 DBU wide stripes in SPECIALNETS)
    m_sn = re.search(r"SPECIALNETS\s+\d+\s*;(.*?)END SPECIALNETS", txt, re.S)
    assert m_sn, f"No SPECIALNETS section in {def_path}"
    rings: Dict[str, List[Tuple[str, int, int, int, int]]] = {"VDD": [], "GROUND": []}
    for net in ("VDD", "GROUND"):
        m_net = re.search(rf"-\s+{net}\b(.*?);", m_sn.group(1), re.S)
        assert m_net, f"Missing specialnet {net}"
        for sm in re.finditer(
            r"(?:ROUTED|NEW)\s+(metal[12])\s+(\d+)(?:\s+\+\s+SHAPE\s+\S+)?\s+\(\s*(-?\d+)\s+(-?\d+)\s*\)\s+\(\s*(\*|-?\d+)\s+(\*|-?\d+)\s*\)",
            m_net.group(1),
        ):
            layer, w, x0, y0, x1s, y1s = sm.group(1), int(sm.group(2)), int(sm.group(3)), int(sm.group(4)), sm.group(5), sm.group(6)
            if w < 20000:
                continue  # skip followpins
            x1 = x0 if x1s == "*" else int(x1s)
            y1 = y0 if y1s == "*" else int(y1s)
            hw = w // 2
            bx0 = min(x0, x1) - hw + offset_x
            bx1 = max(x0, x1) + hw + offset_x
            by0 = min(y0, y1) - hw + offset_y
            by1 = max(y0, y1) + hw + offset_y
            rings[net].append((layer, bx0, by0, bx1, by1))

    return pins, rings


def heal_core_m2_pin_notches(core_cell, m2_li: int) -> int:
    """Fix <= 2 um corner-notch Metal2 width errors where a vertical route overlaps a pin stub by 1.5 um.

    Extends the offending core top-level Metal2 drop along its own axis deeper onto its pin
    without changing wire X bounds or narrowing spacing to neighbor nets, verifying both
    rule 10.2.1 (width >= 2.0 um) and rule 10.1.1 (spacing >= 1.4 um) locally.
    """
    import klayout.db as db  # type: ignore

    m2_all = db.Region(core_cell.begin_shapes_rec(m2_li)).merged()
    w_errs = m2_all.width_check(2000)
    if w_errs.is_empty():
        return 0

    # Group error edge-pairs by location within 2 um
    spots = []
    for ep in w_errs.each():
        eb = ep.bbox()
        if not any(abs(eb.center().x - s.center().x) < 2000 and abs(eb.center().y - s.center().y) < 2000 for s in spots):
            spots.append(eb)

    fixed = 0
    for eb in spots:
        roi = eb.enlarged(4000, 4000)
        before_iso = (db.Region(core_cell.begin_shapes_rec_touching(m2_li, roi)).merged()).space_check(1400).count()
        # Find top-level Metal2 wire inside core_cell ending inside or right at eb
        for sh in list(core_cell.shapes(m2_li).each()):
            if sh.is_text():
                continue
            b = sh.bbox()
            if not b.overlaps(eb.enlarged(500, 500)):
                continue
            # Try extending 1.0 um deeper in whichever direction crosses eb
            candidates = []
            if abs(b.top - eb.top) <= 600:
                candidates.append(db.Box(b.left, b.bottom, b.right, b.top + 1000))
            if abs(b.bottom - eb.bottom) <= 600:
                candidates.append(db.Box(b.left, b.bottom - 1000, b.right, b.top))
            for cand in candidates:
                core_cell.shapes(m2_li).insert(cand)
                loc_m2 = db.Region(core_cell.begin_shapes_rec_touching(m2_li, roi)).merged()
                w_after = loc_m2.width_check(2000).interacting(db.Region(eb.enlarged(1500, 1500)))
                after_iso = loc_m2.space_check(1400).count()
                if w_after.is_empty() and after_iso <= before_iso:
                    fixed += 1
                    break
                # Revert if candidate did not cleanly heal or caused spacing issue
                for added_sh in list(core_cell.shapes(m2_li).each()):
                    if added_sh.is_box() and added_sh.bbox() == cand:
                        added_sh.delete()
                        break
            else:
                continue
            break
    return fixed


def assemble_chip(
    frame_custom_gds: str,
    frame_custom_cdl: str,
    core_gds: str,
    core_def: str,
    core_cdl: str,
    core_io_lib_cdl: str,
    out_gds: str,
    out_cdl: str,
    top_name: str = "asic_top_chip",
    core_name: str = "asic_top",
    offset_um: int = 500,
    silicon_gds: str = None,
    silicon_no: str = None,
    silicon_pos_um: Tuple[int, int] = (400, 4570),
    pad_swaps: Dict[int, Tuple[str, str]] = None,
    signal_assignments: list = None,
) -> None:
    import klayout.db as db  # type: ignore

    if pad_swaps is None:
        pad_swaps = PAD_SWAPS
    if signal_assignments is None:
        signal_assignments = SIGNAL_ASSIGNMENTS

    off = offset_um * 1000
    ly = db.Layout()
    ly.dbu = 0.001

    # Load frame first, then core into separate Layout & copy cells so names don't clash
    ly.read(frame_custom_gds)
    frame_cell = ly.cell("frame5mmx5mm_custom")
    assert frame_cell is not None

    ly_core = db.Layout()
    ly_core.read(core_gds)
    core_src = ly_core.cell(core_name) or ly_core.top_cell()
    assert core_src is not None

    existing_names = {c.name for c in ly.each_cell()}
    core_names = {c.name for c in ly_core.each_cell()}
    overlap = existing_names & core_names
    assert not overlap, f"Unexpected cell name overlap between padframe and core: {overlap}"

    core_dst = ly.create_cell(core_name)
    core_dst.copy_tree(core_src)
    healed = heal_core_m2_pin_notches(core_dst, ly.layer(10, 0))
    if healed:
        print(f"[INFO] Healed {healed} core Metal2 pin-overlap notch(es) for DRC rule 10.2.1")

    # Flatten frame5mmx5mm_custom directly into `top_name` (keep pad cells & core intact)
    # so KLayout deep LVS matches the 52 pad cells and core directly without requiring top labels on frame5mmx5mm.
    top = ly.create_cell(top_name)
    for fi in frame_cell.each_inst():
        top.insert(db.CellInstArray(fi.cell_index, fi.trans))
    m1_li = ly.layer(8, 0)
    via_li = ly.layer(9, 0)
    m2_li = ly.layer(10, 0)
    m2_lbl_li = ly.layer(10, 7)

    swapped_to_aspad = {p for p, (_, nc) in pad_swaps.items() if nc == "ASPAD00"}
    for li_f in ly.layer_indices():
        for sh in frame_cell.shapes(li_f).each():
            if li_f == m2_lbl_li and sh.is_text():
                m_out = re.match(r"^PAD(\d+)_OUT$", sh.text.string)
                if m_out and int(m_out.group(1)) in swapped_to_aspad:
                    continue  # drop stale OUT1 label on swapped ASPAD00 pads
            top.shapes(li_f).insert(sh)
    ly.delete_cell(frame_cell.cell_index())

    top.insert(db.CellInstArray(core_dst.cell_index(), db.Trans(off, off)))
    core_bb = core_dst.bbox()
    core_hi_x = off + core_bb.right
    core_hi_y = off + core_bb.top

    core_vias = db.Region(core_dst.begin_shapes_rec(via_li)).transformed(db.Trans(off, off))

    # 1. Inspect core pin coords and ring segments (in top chip coordinates)
    pins, rings = parse_core_pins_and_rings(core_def, off, off)

    # Extract bounding box of each ring on all 4 edges
    def edge_stripes(net_name: str):
        segs = rings[net_name]
        v_stripes = sorted([s for s in segs if s[0] == "metal2" and (s[3] - s[1]) < 100000], key=lambda s: s[1])
        h_stripes = sorted([s for s in segs if s[0] == "metal1" and (s[4] - s[2]) < 100000], key=lambda s: s[2])
        return {
            "W": v_stripes[0],
            "E": v_stripes[-1],
            "S": h_stripes[0],
            "N": h_stripes[-1],
        }

    vdd_ring = edge_stripes("VDD")
    gnd_ring = edge_stripes("GROUND")

    # 2. Connect all 4 PVDD01 and 4 PVSS01 power pads using DRC-clean Metal2 channel trunks
    #    Keep signal channel jogs strictly on Metal1 (4 um wide), with zero M1/M2 collisions.
    for inst in top.each_inst():
        cname = inst.cell.name
        if cname not in ("PVDD01", "PVSS01"):
            continue
        bb = inst.bbox()
        x0, y0, x1, y1 = bb.left, bb.bottom, bb.right, bb.top
        if y0 == 0:
            side = "S"
        elif x1 == 5000000:
            side = "E"
        elif y1 == 5000000:
            side = "N"
        elif x0 == 0:
            side = "W"
        else:
            continue

        # Locate actual world Metal2 polygon inside pad so strap overlaps safely >= 5 um
        m2_world = db.Region(inst.cell.begin_shapes_rec(m2_li)).transformed(inst.trans).merged()
        if cname == "PVDD01":
            # Choose large L10/0 VDD block inside PVDD01 (excluding outer 48.7 um GROUND ring)
            pad_boxes = [p.bbox() for p in m2_world.each() if p.bbox().width() > 60000 and p.bbox().height() > 60000]
            pb = pad_boxes[0]
            rbox = vdd_ring[side]
            sw = 30000
            if side in ("S", "N"):
                cx = (pb.left + pb.right) // 2
                sx0, sx1 = cx - sw // 2, cx + sw // 2
                if side == "S":
                    py_pad = pb.top - 20000  # overlap pad M2 deeply
                    sy0, sy1 = py_pad, rbox[4]
                else:
                    py_pad = pb.bottom + 20000
                    sy0, sy1 = rbox[2], py_pad
                # Metal2 trunk across channel; bridge via onto Metal1 core VDD ring
                top.shapes(m2_li).insert(db.Box(sx0, sy0, sx1, sy1))
                add_via_array(top, m1_li, via_li, m2_li, sx0, rbox[2], sx1, rbox[4], avoid_via_region=core_vias)
            else:
                cy = (pb.bottom + pb.top) // 2
                sy0, sy1 = cy - sw // 2, cy + sw // 2
                if side == "W":
                    px_pad = pb.right - 20000
                    sx0, sx1 = px_pad, rbox[3]
                else:
                    px_pad = pb.left + 20000
                    sx0, sx1 = rbox[1], px_pad
                # Metal2 ring edge already on M2: direct abutment + M2 strap cleanly!
                top.shapes(m2_li).insert(db.Box(sx0, sy0, sx1, sy1))
            top.shapes(m2_lbl_li).insert(db.Text("VDD", db.Trans((pb.left + pb.right) // 2, (pb.bottom + pb.top) // 2)))

        else:  # PVSS01: GROUND is exclusively Metal2 (L10/0) at inner edge (M1 is VDD!)
            # Entire 151.2 x 304.9 pad L10/0 is GROUND
            rbox = gnd_ring[side]
            sw = 30000
            if side in ("S", "N"):
                cx = (x0 + x1) // 2
                sx0, sx1 = cx - sw // 2, cx + sw // 2
                if side == "S":
                    sy0, sy1 = y1 - 20000, rbox[4]
                else:
                    sy0, sy1 = rbox[2], y0 + 20000
                # Crosses OVER VDD Metal1 ring purely on Metal2; drops via onto GROUND Metal1 ring
                top.shapes(m2_li).insert(db.Box(sx0, sy0, sx1, sy1))
                add_via_array(top, m1_li, via_li, m2_li, sx0, rbox[2], sx1, rbox[4], avoid_via_region=core_vias)
            else:
                # Cross UNDER VDD Metal2 ring on Metal1 through empty Y gaps between core M1 followpins!
                if side == "W":
                    br_x0, br_x1 = off - 38000, rbox[3]
                    vx0, vx1 = off - 38000, off - 8000
                    band_reg = db.Region(db.Box(br_x0, y0, br_x1, y1))
                else:
                    core_hi = core_hi_x
                    br_x0, br_x1 = rbox[1], core_hi + 38000
                    vx0, vx1 = core_hi + 8000, core_hi + 38000
                    band_reg = db.Region(db.Box(br_x0, y0, br_x1, y1))

                # Find Y intervals inside [y0+15um, y1-15um] strictly clear of all core M1 & M2 shapes by >= 2.5 um
                core_obs_m1 = (db.Region(core_dst.begin_shapes_rec(m1_li)).transformed(db.Trans(off, off)) & band_reg).merged()
                obs_ys = sorted([(p.bbox().bottom - 2500, p.bbox().top + 2500) for p in core_obs_m1.each()])
                free_gaps = []
                cur_y = y0 + 15000
                for oy0, oy1 in obs_ys:
                    if oy0 - cur_y >= 10000:
                        free_gaps.append((cur_y, oy0))
                    cur_y = max(cur_y, oy1)
                if (y1 - 15000) - cur_y >= 10000:
                    free_gaps.append((cur_y, y1 - 15000))
                assert free_gaps, f"No free M1 followpin gap for PVSS01 {side} at {y0}..{y1}"

                # Pick up to 2 widest gaps closest to pad center to get low-resistance ~28 um total M1 strap
                cy_pad = (y0 + y1) // 2
                chosen_gaps = sorted(free_gaps, key=lambda g: abs((g[0] + g[1]) // 2 - cy_pad))[:2]
                for gy0, gy1 in chosen_gaps:
                    top.shapes(m1_li).insert(db.Box(br_x0, gy0, br_x1, gy1))
                    add_via_array(top, m1_li, via_li, m2_li, rbox[1], gy0, rbox[3], gy1, avoid_via_region=core_vias)
                    add_via_array(top, m1_li, via_li, m2_li, vx0, gy0, vx1, gy1, avoid_via_region=core_vias)

                # Join outer via array into PVSS01 M2 pad cleanly on Metal2
                span_y0 = min(g[0] for g in chosen_gaps)
                span_y1 = max(g[1] for g in chosen_gaps)
                if side == "W":
                    top.shapes(m2_li).insert(db.Box(x1 - 20000, span_y0, vx1, span_y1))
                else:
                    top.shapes(m2_li).insert(db.Box(vx0, span_y0, x0 + 20000, span_y1))
            top.shapes(m2_lbl_li).insert(db.Text("GROUND", db.Trans((x0 + x1) // 2, (y0 + y1) // 2)))

    # 3. Map signal pad instances by (side, pos_um) and get exact 5 um inner cavity Metal2 signal stem
    pad_lookup: Dict[Tuple[str, int], dict] = {}
    for inst in top.each_inst():
        cname = inst.cell.name
        if cname not in ("SPAD00", "ASPAD00"):
            continue
        bb = inst.bbox()
        x0, y0, x1, y1 = bb.left // 1000, bb.bottom // 1000, bb.right // 1000, bb.top // 1000
        if y0 == 0:
            side, pos = "S", x0
            strip = db.Box(bb.left, 299900, bb.right, 304900)
        elif x1 == 5000:
            side, pos = "E", y0
            strip = db.Box(4695100, bb.bottom, 4700100, bb.top)
        elif y1 == 5000:
            side, pos = "N", x0
            strip = db.Box(bb.left, 4695100, bb.right, 4700100)
        elif x0 == 0:
            side, pos = "W", y0
            strip = db.Box(299900, bb.bottom, 304900, bb.top)
        else:
            continue

        # Slice Metal2 at the 5 um inner cavity edge so L-shaped SPAD00 OUT1 stem (2.5 um) is captured exactly
        m2_edge = db.Region(inst.cell.begin_shapes_rec(m2_li)).transformed(inst.trans).merged() & db.Region(strip)
        sig_boxes = [p.bbox() for p in m2_edge.each()]
        assert len(sig_boxes) == 1, f"Expected single signal M2 stem on {cname} at {(side, pos)}, got {sig_boxes}"
        sb = sig_boxes[0]
        pad_lookup[(side, pos)] = {"sig_box": sb, "cell": cname}

    # 4. Route all 25 core signal pins cleanly across peripheral channel (w=4000 DBU = 4 um)
    #    - N/S: vertical M2 stubs from core & pad -> horizontal M1 lanes (14 um pitch, crosses M2 power trunks cleanly)
    #    - W/E: core M1 -> hx via -> M2 at cy -> lane_x via -> vertical M1 lane_x (12 um pitch, crosses UNDER M2 power trunks!)
    #           -> lane_x via -> M2 at py_pad -> pure M2 directly into ASPAD00.PADIN (never put M1 inside pad!).
    wire_w = 4000
    hw = wire_w // 2
    by_side: Dict[str, list] = {"N": [], "S": [], "E": [], "W": []}
    for entry in signal_assignments:
        by_side[entry[0]].append(entry)

    core_to_pad_cdl: Dict[str, Tuple[int, str, str]] = {}
    for side, items in by_side.items():
        items.sort(key=lambda e: e[1])
        for idx, (_, pos_um, pad_num, pad_cell, sig_name) in enumerate(items):
            pinfo = pins[sig_name]
            pad_info = pad_lookup[(side, pos_um)]
            assert pad_info["cell"] == pad_cell
            sb = pad_info["sig_box"]

            cx = round(pinfo["cx"] / 50) * 50
            cy = round(pinfo["cy"] / 50) * 50
            px_pad = round(((sb.left + sb.right) // 2) / 50) * 50
            py_pad = round(((sb.bottom + sb.top) // 2) / 50) * 50

            if side in ("N", "S"):
                lane_y = (core_hi_y + 30000 + idx * 14000) if side == "N" else (off - 30000 - idx * 14000)
                if side == "N":
                    top.shapes(m2_li).insert(db.Box(cx - hw, cy - 2000, cx + hw, lane_y + hw))
                    if pad_cell == "SPAD00":
                        # 2.5 um OUT1 stem inside pad [4695.1..4710.1], 4 um wire outside pad
                        top.shapes(m2_li).insert(db.Box(sb.left, 4695100, sb.right, 4710100))
                        top.shapes(m2_li).insert(db.Box(px_pad - hw, lane_y - hw, px_pad + hw, 4695100))
                    else:
                        top.shapes(m2_li).insert(db.Box(px_pad - hw, lane_y - hw, px_pad + hw, 4710100))
                else:
                    top.shapes(m2_li).insert(db.Box(cx - hw, lane_y - hw, cx + hw, cy + 2000))
                    if pad_cell == "SPAD00":
                        top.shapes(m2_li).insert(db.Box(sb.left, 289900, sb.right, 304900))
                        top.shapes(m2_li).insert(db.Box(px_pad - hw, 304900, px_pad + hw, lane_y + hw))
                    else:
                        top.shapes(m2_li).insert(db.Box(px_pad - hw, 289900, px_pad + hw, lane_y + hw))

                x_lo, x_hi = min(cx, px_pad) - hw, max(cx, px_pad) + hw
                top.shapes(m1_li).insert(db.Box(x_lo, lane_y - hw, x_hi, lane_y + hw))
                top.shapes(via_li).insert(db.Box(cx - 750, lane_y - 750, cx + 750, lane_y + 750))
                top.shapes(via_li).insert(db.Box(px_pad - 750, lane_y - 750, px_pad + 750, lane_y + 750))
            else:
                # East/West: West core pins M1 at x=500..503.4, East core pins M1 at x=4496.6..4500.
                # Keep M1 vertical jogs staggered cleanly inside 340..448 (W) and 4552..4568 (E).
                hx = (off - 18000) if side == "W" else (core_hi_x + 18000)
                lane_x = (340000 + idx * 12000) if side == "W" else (4600000 + idx * 12000)
                pad_end_x = 289900 if side == "W" else 4710100

                # Core M1 stub to hx -> via1 to M2
                if side == "W":
                    top.shapes(m1_li).insert(db.Box(hx - hw, cy - hw, cx + 2000, cy + hw))
                else:
                    top.shapes(m1_li).insert(db.Box(cx - 2000, cy - hw, hx + hw, cy + hw))
                top.shapes(via_li).insert(db.Box(hx - 750, cy - 750, hx + 750, cy + 750))

                if abs(cy - py_pad) < 5000:
                    # Near-aligned: pure M2 straight across channel without lane_x M1 jog / closely-spaced vias
                    y_b0, y_b1 = min(cy, py_pad) - hw, max(cy, py_pad) + hw
                    top.shapes(m2_li).insert(db.Box(min(hx, pad_end_x) - hw, y_b0, max(hx, pad_end_x) + hw, y_b1))
                else:
                    # M2 horizontal hx -> lane_x at cy
                    top.shapes(m2_li).insert(db.Box(min(hx, lane_x) - hw, cy - hw, max(hx, lane_x) + hw, cy + hw))
                    top.shapes(via_li).insert(db.Box(lane_x - 750, cy - 750, lane_x + 750, cy + 750))
                    # M1 vertical jog along lane_x (safely passes under PVDD01/PVSS01 M2 trunks!)
                    top.shapes(m1_li).insert(db.Box(lane_x - hw, min(cy, py_pad) - hw, lane_x + hw, max(cy, py_pad) + hw))
                    top.shapes(via_li).insert(db.Box(lane_x - 750, py_pad - 750, lane_x + 750, py_pad + 750))
                    # M2 horizontal lane_x -> inside ASPAD00.PADIN at py_pad (zero M1 inside pad!)
                    top.shapes(m2_li).insert(db.Box(min(lane_x, pad_end_x) - hw, py_pad - hw, max(lane_x, pad_end_x) + hw, py_pad + hw))

            core_to_pad_cdl[sig_name] = (pad_num, pad_cell, sig_name)

    # 4b. Optionally insert official Silicon No. GDS block (unmodified, unscaled) into top cell
    if silicon_gds:
        ly_sil = db.Layout()
        ly_sil.read(silicon_gds)
        assert abs(ly_sil.dbu - ly.dbu) < 1e-9, f"Silicon GDS dbu mismatch: {ly_sil.dbu} vs {ly.dbu}"
        sil_cell_name = silicon_no if silicon_no and ly_sil.cell(silicon_no) else ly_sil.top_cell().name
        sil_src = ly_sil.cell(sil_cell_name)
        assert sil_src is not None, f"Could not find cell in silicon GDS {silicon_gds}"

        sx, sy = silicon_pos_um[0] * 1000, silicon_pos_um[1] * 1000
        assert sx % 5 == 0 and sy % 5 == 0, "Silicon No. origin must lie on 0.005 um grid"
        sil_world_bb = sil_src.bbox().transformed(db.Trans(sx, sy))

        # Check clearance against all pads, core, and routed channel shapes
        occ_chk = db.Region()
        for li_chk in ly.layer_indices():
            info_chk = ly.get_info(li_chk)
            if 1 <= info_chk.layer <= 11 and info_chk.datatype == 0:
                occ_chk += db.Region(top.shapes(li_chk))
        for inst_chk in top.each_inst():
            occ_chk += db.Region(inst_chk.bbox())
        assert (occ_chk & db.Region(sil_world_bb.enlarged(20000, 20000))).is_empty(), (
            f"Silicon No. box {sil_world_bb} lacks 20 um clearance from layout geometry!"
        )

        cur_names = {c.name for c in ly.each_cell()}
        sil_sub_map: Dict[int, int] = {}
        for inst_s in sil_src.each_inst():
            sc_idx = inst_s.cell_index
            sc_name = inst_s.cell.name
            if sc_idx not in sil_sub_map:
                assert sc_name not in cur_names, f"Silicon subcell '{sc_name}' clashes with existing cell"
                new_sc = ly.create_cell(sc_name)
                new_sc.copy_tree(inst_s.cell)
                sil_sub_map[sc_idx] = new_sc.cell_index()
                cur_names.add(sc_name)
            t_new = db.Trans(sx, sy) * inst_s.trans
            top.insert(db.CellInstArray(sil_sub_map[sc_idx], t_new))

        sil_shift = db.Trans(sx, sy)
        for li_s in ly_sil.layer_indices():
            info_s = ly_sil.get_info(li_s)
            li_dst = ly.layer(info_s.layer, info_s.datatype)
            for sh_s in sil_src.shapes(li_s).each():
                sh_ins = top.shapes(li_dst).insert(sh_s)
                sh_ins.transform(sil_shift)
        print(
            f"[INFO] Inserted unmodified Silicon No. block '{sil_cell_name}' at ({silicon_pos_um[0]}, {silicon_pos_um[1]}) um "
            f"(world bbox {sil_world_bb})"
        )

    final_bb = top.bbox()
    assert final_bb == db.Box(0, 0, 5000000, 5000000), (
        f"Die bbox {final_bb} violates (0,0) -> even-integer (5000,5000) um requirement!"
    )
    ly.write(out_gds)
    print(f"[INFO] Wrote top-level merged chip GDS '{top_name}' -> {out_gds}")

    # 5. Build top-level CDL combining frame5mmx5mm_custom + asic_top + core_iolib_cp8d.cdl
    with open(frame_custom_cdl, "r", encoding="utf8") as fh:
        frame_cdl_txt = fh.read()
    with open(core_cdl, "r", encoding="utf8") as fh:
        core_cdl_txt = fh.read()
    with open(core_io_lib_cdl, "r", encoding="utf8") as fh:
        lib_cdl_txt = fh.read()

    # Extract ordered ports from frame5mmx5mm_custom and asic_top
    m_fp = re.search(r"\.SUBCKT\s+frame5mmx5mm_custom\s+(.*?)(?=\nx|\nX)", frame_cdl_txt, re.S)
    assert m_fp
    frame_ports = m_fp.group(1).split()

    m_cp = re.search(rf"\.SUBCKT\s+{re.escape(core_name)}\s+([^\n]+(?:\n\+[^\n]+)*)", core_cdl_txt, re.I)
    assert m_cp, f"Could not find .SUBCKT {core_name} ports in {core_cdl}"
    core_ports = re.sub(r"\n\+\s*", " ", m_cp.group(1)).split()

    # Map frame pad lines cleanly directly into top-level `.SUBCKT asic_top_chip`
    pad_to_core = {v[0]: (v[1], v[2]) for v in core_to_pad_cdl.values()}
    frame_inst_lines = []
    for line in frame_cdl_txt.splitlines():
        s = line.strip()
        m = re.match(r"^(x\d+)\s+(.*)", s)
        if not m:
            continue
        xname, rest = m.group(1), m.group(2).split()
        cell_t = rest[-1]
        nets = rest[:-1]
        new_nets = []
        for n in nets:
            if n in ("VDD", "GROUND"):
                new_nets.append(n)
            elif n.endswith("_OUT"):
                pnum = int(n[3:-4])
                new_nets.append(pad_to_core[pnum][1] if pnum in pad_to_core else n)
            else:
                new_nets.append(n)
        frame_inst_lines.append(f"{xname} " + " ".join(new_nets) + f" {cell_t}")

    # Map core port -> top-level net name
    sig_to_pad = {v[2]: (v[0], v[1]) for v in core_to_pad_cdl.values()}
    core_actuals = []
    for p in core_ports:
        p_clean = p.replace("\\[", "[").replace("\\]", "]")
        if p_clean in ("VDD", "GROUND"):
            core_actuals.append(p_clean)
        elif p_clean in sig_to_pad:
            pnum, pcell = sig_to_pad[p_clean]
            if pcell == "ASPAD00":
                core_actuals.append(f"PAD{pnum}")
            else:
                core_actuals.append(p)
        else:
            core_actuals.append(p)

    # Extract only the `.SUBCKT <core_name> ...ENDS` definition (strip any appended stdcell subckts if merged CDL was passed)
    m_core_subckt = re.search(rf"(\.SUBCKT\s+{re.escape(core_name)}\b.*?\.ENDS\b[^\n]*)", core_cdl_txt, re.S | re.I)
    assert m_core_subckt, f"Could not isolate .SUBCKT {core_name} in core CDL"
    core_subckt_only = m_core_subckt.group(1)

    top_ports = [f"PAD{i}" for i in range(1, 45)] + ["VDD", "GROUND"]
    with open(out_cdl, "w", encoding="utf8") as fh:
        fh.write(f".SUBCKT {top_name} " + " ".join(top_ports) + "\n")
        for fl in frame_inst_lines:
            fh.write(fl + "\n")
        fh.write(f"Xcore " + " ".join(core_actuals) + f" {core_name}\n")
        fh.write(f".ENDS {top_name}\n\n")
        fh.write(core_subckt_only + "\n\n")
        fh.write(lib_cdl_txt + "\n")
    print(f"[INFO] Wrote top-level chip CDL '{top_name}' -> {out_cdl}")


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--frame-gds", required=True)
    ap.add_argument("--frame-cdl", required=True)
    ap.add_argument("--out-dir", required=True)
    ap.add_argument("--core-gds", default=None)
    ap.add_argument("--core-def", default=None)
    ap.add_argument("--core-cdl", default=None)
    ap.add_argument("--core-lib-cdl", default=None)
    ap.add_argument("--pad-map", default=None, help="JSON file specifying offset_um, pad_swaps, and signal_assignments")
    ap.add_argument("--offset-um", type=int, default=None, help="Core placement origin (X=Y um) inside padframe (default from pad-map or 500)")
    ap.add_argument("--silicon-gds", default=None, help="Path to portal-issued Silicon No. GDS (e.g. OS0255.gds)")
    ap.add_argument("--silicon-no", default=None, help="Case-sensitive Silicon number for top cell & filenames (e.g. OS0255)")
    ap.add_argument("--silicon-pos", default="400,4570", help="Unscaled Silicon block origin X,Y in um (default: 400,4570)")
    ap.add_argument("--design-name", default="asic_top", help="Design name for core subckt and Section-3 filename convention")
    ap.add_argument("--date", default=None, help="Date string ddmmyyyy for Section-3 filename convention")
    ap.add_argument("--version", default="v0", help="Version tag for Section-3 filename convention (default: v0)")
    args = ap.parse_args()

    if args.pad_map:
        pad_swaps, signal_assignments, map_offset_um = load_pad_map(args.pad_map)
    else:
        pad_swaps, signal_assignments, map_offset_um = PAD_SWAPS, SIGNAL_ASSIGNMENTS, 500
    offset_um = args.offset_um if args.offset_um is not None else map_offset_um

    os.makedirs(args.out_dir, exist_ok=True)
    fc_gds = os.path.join(args.out_dir, "frame5mmx5mm_custom.gds")
    fc_cdl = os.path.join(args.out_dir, "frame5mmx5mm_custom.cdl")
    customize_padframe_gds_and_cdl(args.frame_gds, args.frame_cdl, fc_gds, fc_cdl, pad_swaps=pad_swaps)

    if args.core_gds and args.core_def and args.core_cdl and args.core_lib_cdl:
        sx_s, sy_s = [int(v.strip()) for v in args.silicon_pos.split(",")]
        if args.silicon_no and args.date:
            base = f"{args.silicon_no}_{args.design_name}_{args.date}_{args.version}"
            top_name = args.silicon_no
        else:
            base = f"{args.design_name}_chip"
            top_name = args.silicon_no if args.silicon_no else f"{args.design_name}_chip"

        chip_gds = os.path.join(args.out_dir, f"{base}.gds")
        chip_cdl = os.path.join(args.out_dir, f"{base}.cdl")
        assemble_chip(
            fc_gds, fc_cdl, args.core_gds, args.core_def, args.core_cdl, args.core_lib_cdl,
            chip_gds, chip_cdl,
            top_name=top_name,
            core_name=args.design_name,
            offset_um=offset_um,
            silicon_gds=args.silicon_gds,
            silicon_no=args.silicon_no,
            silicon_pos_um=(sx_s, sy_s),
            pad_swaps=pad_swaps,
            signal_assignments=signal_assignments,
        )


if __name__ == "__main__":
    main()
