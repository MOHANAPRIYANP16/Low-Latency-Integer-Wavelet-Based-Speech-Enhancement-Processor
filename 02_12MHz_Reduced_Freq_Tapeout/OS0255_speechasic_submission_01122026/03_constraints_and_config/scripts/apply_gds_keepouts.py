#!/usr/bin/env python3
"""
Apply GDS-derived FEOL/BEOL keepouts and pin-box synchronization to an OpenROAD ODB
without modifying any foundry LEF, GDS, CDL, or DRC/LVS files.

Addresses three verified mismatches between foundry LEF (core_cp8d.lef) and foundry GDS
(std_cells_cp8d.gds):
1. Adds `via` master obstructions over `Poly + 1.0 um` (minus cell pin `via` regions)
   so DetailedRoute obeys SCL rule 9.4.1 (minimum via-to-poly spacing >= 1.0 um).
2. Adds `metal2` master obstructions for any GDS Metal2 (`10/0`) extending beyond LEF
   Metal2 PIN boxes (e.g., ADNR00 pins extending 0.40 um left in GDS), preventing
   rule 10.1.1 Metal2 spacing violations.
3. Clips tie-cell (`VSSCON/TIELO`, `VDDCON/TIEHI`) Metal2 pin boxes in ODB to their
   actual GDS Metal2 coordinates so routers never make open-circuit Metal2-only landings.
"""

import json
import os
import sys


def extract_keepouts_with_klayout(gds_path: str) -> dict:
    import klayout.db as db  # type: ignore

    ly = db.Layout()
    ly.read(gds_path)

    poly_li = ly.find_layer(4, 0)
    m1_li = ly.find_layer(8, 0)
    via_li = ly.find_layer(9, 0)
    m2_li = ly.find_layer(10, 0)

    data = {}
    for cell in ly.each_cell():
        name = cell.name
        if not name or name.startswith("$$$"):
            continue
        m2_reg = db.Region(cell.begin_shapes_rec(m2_li)) if m2_li is not None else db.Region()
        m1_reg = db.Region(cell.begin_shapes_rec(m1_li)) if m1_li is not None else db.Region()
        via_reg = db.Region(cell.begin_shapes_rec(via_li)) if via_li is not None else db.Region()
        poly_reg = db.Region(cell.begin_shapes_rec(poly_li)) if poly_li is not None else db.Region()

        # Rule 9.4.1: minimum via-to-poly spacing = 1.0 um (1000 DBU at 1000 DBU/um).
        # Use orthogonal square sizing (mode=0) so keepouts stay on the 50 DBU (0.05 um) grid.
        # Also subtract pin via regions so TritonRoute sees pin access vias cleanly.
        via_obs_reg = db.Region()
        if not poly_reg.is_empty():
            via_keepout = poly_reg.sized(1000, 1000, 0)
            if not via_reg.is_empty():
                via_keepout = via_keepout - via_reg.sized(1500, 1500, 0)
            via_obs_reg = via_keepout.merged()

        def to_boxes(reg):
            out = []
            # decompose / iterate boxes of merged rectilinear polygons
            for p in reg.decompose_to_rectangles() if hasattr(reg, "decompose_to_rectangles") else reg.each():
                b = p.bbox() if hasattr(p, "bbox") else p
                if b.width() > 0 and b.height() > 0:
                    out.append([int(b.left), int(b.bottom), int(b.right), int(b.top)])
            return out

        def region_boxes(reg):
            # Clean decomposition into rectangles via KLayout EdgeProcessor / simple_polygon split
            # Using merged region + boxes from trapped_rectangles or polygons
            out = []
            for box in reg.each_merged() if False else []:
                pass
            # Split polygons orthogonally into covering boxes cleanly using KLayout Polygon::decompose_trapezoids_to_rects?
            # Actually Region has inside/boxes? Let's check boxes per polygon or use decompose_convex:
            for poly in reg.each():
                for b in poly.split() if hasattr(poly, "split") else [poly]:
                    bb = b.bbox() if hasattr(b, "bbox") else b
                    if bb.width() > 0 and bb.height() > 0:
                        out.append([int(bb.left), int(bb.bottom), int(bb.right), int(bb.top)])
            return out

        m2_boxes = [[int(p.bbox().left), int(p.bbox().bottom), int(p.bbox().right), int(p.bbox().top)] for p in m2_reg.merged().each()]
        via_obs_boxes = []
        # Orthogonal decompose via Region -> boxes (box-based over-approx on small edges is safe for keepout)
        # Decompose into Y-sliced rectangles cleanly with Region.texts? Wait: poly.to_simple_polygon()!
        for poly in via_obs_reg.each():
            bb = poly.bbox()
            if poly.is_box():
                via_obs_boxes.append([int(bb.left), int(bb.bottom), int(bb.right), int(bb.top)])
            else:
                # slice along unique y coordinates for exact rectilinear decomposition
                pts = list(poly.each_point_hull())
                ys = sorted({int(pt.y) for pt in pts})
                for i in range(len(ys) - 1):
                    y0, y1 = ys[i], ys[i + 1]
                    strip = db.Region(poly) & db.Region(db.Box(int(bb.left), y0, int(bb.right), y1))
                    for sp in strip.each():
                        sb = sp.bbox()
                        if sb.width() > 0 and sb.height() > 0:
                            via_obs_boxes.append([int(sb.left), int(sb.bottom), int(sb.right), int(sb.top)])

        m2_decomposed = []
        for poly in m2_reg.merged().each():
            bb = poly.bbox()
            if poly.is_box():
                m2_decomposed.append([int(bb.left), int(bb.bottom), int(bb.right), int(bb.top)])
            else:
                pts = list(poly.each_point_hull())
                ys = sorted({int(pt.y) for pt in pts})
                for i in range(len(ys) - 1):
                    y0, y1 = ys[i], ys[i + 1]
                    strip = db.Region(poly) & db.Region(db.Box(int(bb.left), y0, int(bb.right), y1))
                    for sp in strip.each():
                        sb = sp.bbox()
                        if sb.width() > 0 and sb.height() > 0:
                            m2_decomposed.append([int(sb.left), int(sb.bottom), int(sb.right), int(sb.top)])

        data[name] = {
            "m2": m2_decomposed,
            "via_obs": via_obs_boxes,
        }
    return data


def apply_to_odb(odb_in: str, odb_out: str, keepouts: dict) -> None:
    import odb  # type: ignore

    db = odb.dbDatabase.create()
    odb.read_db(db, odb_in)
    tech = db.getTech()
    chip = db.getChip()
    block = chip.getBlock()

    via_layer = tech.findLayer("via")
    m2_layer = tech.findLayer("metal2")
    if via_layer is None or m2_layer is None:
        raise RuntimeError("Missing 'via' or 'metal2' layer in ODB tech.")

    added_via_obs = 0
    added_m2_obs = 0
    clipped_pins = 0

    for lib in db.getLibs():
      for master in lib.getMasters():
        mname = master.getName()
        info = keepouts.get(mname)
        if not info:
            continue

        # Collect PIN Metal2 boxes and existing OBS Metal2/via boxes to avoid duplicating
        pin_m2_boxes = []
        for mterm in master.getMTerms():
            is_supply = mterm.getSigType() in ("POWER", "GROUND")
            for mpin in mterm.getMPins():
                for box in list(mpin.getGeometry()):
                    if box.getTechLayer().getName() == "metal2":
                        bx = [box.xMin(), box.yMin(), box.xMax(), box.yMax()]
                        # Fix tie cells whose LEF declares metal2 absent in GDS (e.g. VSSCON.TIELO, VDDCON.TIEHI)
                        if mname in ("VSSCON", "VDDCON") and not is_supply and info["m2"]:
                            # Clip to actual GDS metal2 envelope overlap
                            clipped = None
                            for gm2 in info["m2"]:
                                ix0 = max(bx[0], gm2[0])
                                iy0 = max(bx[1], gm2[1])
                                ix1 = min(bx[2], gm2[2])
                                iy1 = min(bx[3], gm2[3])
                                if ix0 < ix1 and iy0 < iy1:
                                    clipped = (ix0, iy0, ix1, iy1)
                                    break
                            if clipped and clipped != tuple(bx):
                                odb.dbBox_destroy(box)
                                odb.dbBox.create(mpin, m2_layer, *clipped)
                                bx = list(clipped)
                                clipped_pins += 1
                        pin_m2_boxes.append(bx)

        # Add GDS-extra Metal2 geometry to master obstructions (prevents 10.1.1 spacing errors on ADNR00, etc.)
        # Only add parts outside all PIN Metal2 boxes so pins stay fully routable.
        for gm2 in info["m2"]:
            # Subtract pin_m2_boxes axis-aligned (sufficient for exact rectangular overhangs)
            rem = [gm2]
            for pb in pin_m2_boxes:
                next_rem = []
                for r in rem:
                    ix0 = max(r[0], pb[0])
                    iy0 = max(r[1], pb[1])
                    ix1 = min(r[2], pb[2])
                    iy1 = min(r[3], pb[3])
                    if ix0 >= ix1 or iy0 >= iy1:
                        next_rem.append(r)
                    else:
                        if r[0] < ix0:
                            next_rem.append([r[0], r[1], ix0, r[3]])
                        if ix1 < r[2]:
                            next_rem.append([ix1, r[1], r[2], r[3]])
                        if r[1] < iy0:
                            next_rem.append([ix0, r[1], ix1, iy0])
                        if iy1 < r[3]:
                            next_rem.append([ix0, iy1, ix1, r[3]])
                rem = next_rem
            for r in rem:
                # Snap OBS outward to 50 DBU (0.05 um) manufacturing grid
                x0 = (r[0] // 50) * 50
                y0 = (r[1] // 50) * 50
                x1 = ((r[2] + 49) // 50) * 50
                y1 = ((r[3] + 49) // 50) * 50
                if (x1 - x0) >= 50 and (y1 - y0) >= 50:
                    odb.dbBox.create(master, m2_layer, x0, y0, x1, y1)
                    added_m2_obs += 1

        # Add via-to-poly keepout obstructions in master (rule 9.4.1)
        for vobs in info["via_obs"]:
            x0 = (vobs[0] // 50) * 50
            y0 = (vobs[1] // 50) * 50
            x1 = ((vobs[2] + 49) // 50) * 50
            y1 = ((vobs[3] + 49) // 50) * 50
            if (x1 - x0) >= 50 and (y1 - y0) >= 50:
                odb.dbBox.create(master, via_layer, x0, y0, x1, y1)
                added_via_obs += 1

    # Add block-level Metal2 obstructions over phantom LEF-only tie-cell Metal2 regions
    # (e.g. VSSCON lower y=3.5..13.3 where GDS only has Metal1)
    added_tie_obs = 0
    for inst in block.getInsts():
        mname = inst.getMaster().getName()
        if mname == "VSSCON":
            xf = inst.getTransform()
            p0 = odb.Point(0, 3500)
            p1 = odb.Point(3900, 13250)
            xf.apply(p0)
            xf.apply(p1)
            odb.dbObstruction.create(
                block,
                m2_layer,
                min(p0.getX(), p1.getX()),
                min(p0.getY(), p1.getY()),
                max(p0.getX(), p1.getX()),
                max(p0.getY(), p1.getY()),
            )
            added_tie_obs += 1

    odb.write_db(db, odb_out)
    print(
        f"[INFO] Applied GDS keepouts: +{added_via_obs} via OBS boxes, "
        f"+{added_m2_obs} metal2 OBS boxes, +{added_tie_obs} tie-cell M2 obstructions, "
        f"{clipped_pins} clipped tie-cell M2 pin boxes."
    )


def fix_tie_vias(odb_in: str, odb_out: str, keepouts: dict) -> None:
    """Ensure every routed tie-cell Metal2 landing missing GDS Metal2 gets an M2_M1 via to Metal1."""
    import odb  # type: ignore

    db = odb.dbDatabase.create()
    odb.read_db(db, odb_in)
    tech = db.getTech()
    block = db.getChip().getBlock()
    m2_layer = tech.findLayer("metal2")
    via_m2_m1 = tech.findVia("M2_M1")
    if m2_layer is None or via_m2_m1 is None:
        raise RuntimeError("Missing 'metal2' or 'M2_M1' via in ODB tech.")

    fixed_vias = 0
    for inst in block.getInsts():
        mname = inst.getMaster().getName()
        if mname not in ("VSSCON", "VDDCON"):
            continue
        info = keepouts.get(mname)
        if not info:
            continue
        xf = inst.getTransform()
        # Compute world-space rectangles where GDS actually has L10/0 (metal2)
        gds_m2_rects = []
        for b in info["m2"]:
            p0 = odb.Point(b[0], b[1])
            p1 = odb.Point(b[2], b[3])
            xf.apply(p0)
            xf.apply(p1)
            gds_m2_rects.append(
                (min(p0.getX(), p1.getX()), min(p0.getY(), p1.getY()),
                 max(p0.getX(), p1.getX()), max(p0.getY(), p1.getY()))
            )
        ibbox = inst.getBBox()
        ix0, iy0, ix1, iy1 = ibbox.xMin(), ibbox.yMin(), ibbox.xMax(), ibbox.yMax()

        for iterm in inst.getITerms():
            mterm = iterm.getMTerm()
            if mterm.getSigType() in ("POWER", "GROUND"):
                continue
            net = iterm.getNet()
            if net is None:
                continue
            wire = net.getWire()
            if wire is None:
                continue

            dec = odb.dbWireDecoder()
            dec.begin(wire)
            m2_pts = []
            via_pts = []
            cur_layer = None
            while True:
                op = dec.next()
                if op == odb.dbWireDecoder.END_DECODE:
                    break
                elif op in (odb.dbWireDecoder.PATH, odb.dbWireDecoder.JUNCTION, odb.dbWireDecoder.SHORT):
                    cur_layer = dec.getLayer().getName()
                elif op in (odb.dbWireDecoder.POINT, odb.dbWireDecoder.POINT_EXT):
                    pt = dec.getPoint()
                    px, py = pt[0], pt[1]
                    if cur_layer == "metal2" and ix0 <= px <= ix1 and iy0 <= py <= iy1:
                        m2_pts.append((px, py))
                elif op == odb.dbWireDecoder.TECH_VIA:
                    pt = dec.getPoint()
                    via_pts.append((pt[0], pt[1]))

            # If a Metal2 route endpoint/point inside the tie cell is outside GDS Metal2
            # and has no nearby via already, drop M2_M1 down onto GDS Metal1 rail.
            needed = []
            for px, py in m2_pts:
                in_gds_m2 = any(x0 <= px <= x1 and y0 <= py <= y1 for x0, y0, x1, y1 in gds_m2_rects)
                has_via = any(abs(px - vx) < 500 and abs(py - vy) < 500 for vx, vy in via_pts)
                if not in_gds_m2 and not has_via:
                    if not any(abs(px - nx) < 100 and abs(py - ny) < 100 for nx, ny in needed):
                        needed.append((px, py))

            if needed:
                enc = odb.dbWireEncoder()
                enc.begin(wire)
                enc.append(wire)
                for px, py in needed:
                    enc.newPath(m2_layer, "ROUTED")
                    enc.addPoint(px, py)
                    enc.addTechVia(via_m2_m1)
                    fixed_vias += 1
                enc.end()

    odb.write_db(db, odb_out)
    print(f"[INFO] Tie-cell via synchronization complete: added {fixed_vias} M2_M1 via(s).")


def main() -> None:
    mode = sys.argv[1]
    if mode == "extract":
        gds_path, json_out = sys.argv[2], sys.argv[3]
        data = extract_keepouts_with_klayout(gds_path)
        with open(json_out, "w", encoding="utf8") as fh:
            json.dump(data, fh)
        print(f"[INFO] Extracted keepout geometry for {len(data)} GDS cells -> {json_out}")
    elif mode == "apply":
        odb_in, odb_out, json_in = sys.argv[2], sys.argv[3], sys.argv[4]
        with open(json_in, "r", encoding="utf8") as fh:
            data = json.load(fh)
        apply_to_odb(odb_in, odb_out, data)
    elif mode == "fix_tie_vias":
        odb_in, odb_out, json_in = sys.argv[2], sys.argv[3], sys.argv[4]
        with open(json_in, "r", encoding="utf8") as fh:
            data = json.load(fh)
        fix_tie_vias(odb_in, odb_out, data)
    else:
        raise ValueError(f"Unknown mode: {mode}")


if __name__ == "__main__":
    main()
