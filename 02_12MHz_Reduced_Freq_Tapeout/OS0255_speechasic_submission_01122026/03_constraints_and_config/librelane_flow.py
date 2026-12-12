#!/usr/bin/env python3
"""
LibreLane flow definition and runner for SCL 0.8um CP8D (scl_cp8d).

Executed inside:
    cd ~/librelane && nix-shell --run "python3 /home/navneet/Downloads/Tapeout/top_v6_asic/librelane_flow.py"
"""

import argparse
import hashlib
import os
import re
import shutil
import subprocess
import sys
import xml.etree.ElementTree as ET
from typing import Dict, List, Optional, Tuple

from librelane.common import Path, mkdirp
from librelane.config import Variable
from librelane.flows import Flow
from librelane.logging import info, warn
from librelane.state import DesignFormat, State
from librelane.steps import Checker, MetricsUpdate, OpenROAD, Step, ViewsUpdate, Yosys
from librelane.steps.klayout import KLayoutStep
from librelane.steps.odb import OdbpyStep
from librelane.steps.openroad import OpenROADStep


def _normalize_liberty_for_yosys(text: str) -> str:
    """Adapt Synopsys postfix-quote ff/latch syntax in memory for Yosys read_liberty/dfflibmap
    without altering any PDK library file on disk.
    """
    text = re.sub(r'ff\(\s*"([^"\s]+)"\s*,\s*"([^"\s]+)"\s*\)', r"ff(\1, \2)", text)
    text = re.sub(
        r'^(\s*(?:next_state|clocked_on|clear|preset|data_in|enable)\s*:\s*)"([^"]+)"\s*;',
        lambda m: (
            f'{m.group(1)}"!' + m.group(2).strip()[:-1].strip() + '";'
            if m.group(2).strip().endswith("'")
            else f'{m.group(1)}"' + m.group(2).strip() + '";'
        ),
        text,
        flags=re.M,
    )
    return text


class _RuntimeLibertyNormalizeMixin:
    def get_command(self, state_in: State) -> List[str]:
        import json

        cmd = super().get_command(state_in)  # type: ignore[misc]
        extra_path = os.path.join(self.step_dir, "extra.json")
        with open(extra_path, "r", encoding="utf8") as fh:
            extra = json.load(fh)

        def rewrite_list(paths: List[str], tag: str) -> List[str]:
            out: List[str] = []
            for idx, p in enumerate(paths):
                if p.endswith(".lib") and os.path.isfile(p):
                    dst = os.path.join(self.step_dir, f"{tag}_{idx}_{os.path.basename(p)}")
                    with open(p, "r", encoding="utf8") as src_fh:
                        norm = _normalize_liberty_for_yosys(src_fh.read())
                    with open(dst, "w", encoding="utf8") as dst_fh:
                        dst_fh.write(norm)
                    out.append(dst)
                else:
                    out.append(p)
            return out

        extra["libs_synth"] = rewrite_list(extra.get("libs_synth", []), "synth")
        extra["blackbox_models"] = rewrite_list(extra.get("blackbox_models", []), "bb")
        with open(extra_path, "w", encoding="utf8") as fh:
            json.dump(extra, fh)
        return cmd


@Step.factory.register()
class SCLJsonHeader(_RuntimeLibertyNormalizeMixin, Yosys.JsonHeader):
    id = "SCL.JsonHeader"


@Step.factory.register()
class SCLSynthesis(_RuntimeLibertyNormalizeMixin, Yosys.Synthesis):
    id = "SCL.Synthesis"


@Step.factory.register()
class RemoveOddRows(OdbpyStep):
    """
    Removes odd-indexed placement rows after OpenROAD floorplanning to preserve
    the 1-row NWell/diffusion vertical spacing required by SCL 0.8um DRC rules.
    """

    id = "Odb.RemoveOddRows"
    name = "Remove Odd Placement Rows (SCL 0.8um DRC)"

    def get_script_path(self) -> str:
        return os.path.join(os.path.dirname(os.path.abspath(__file__)), "remove_odd_rows.py")


@Step.factory.register()
class ApplyGDSKeepouts(Step):
    """
    Applies GDS-derived FEOL via-to-poly (rule 9.4.1) and Metal2 overhang (rule 10.1.1)
    master obstructions and synchronizes tie-cell Metal2 pins with foundry CELL_GDS
    in the OpenROAD ODB without modifying foundry PDK files.
    """

    id = "Odb.ApplyGDSKeepouts"
    name = "Apply GDS Keepouts & Pin Sync"

    inputs = [DesignFormat.ODB]
    outputs = [DesignFormat.ODB]
    config_vars = []

    def run(self, state_in: State, **kwargs) -> Tuple[ViewsUpdate, MetricsUpdate]:
        import json
        import sys

        script_path = os.path.join(
            os.path.dirname(os.path.abspath(__file__)), "scripts", "apply_gds_keepouts.py"
        )
        sys.path.insert(0, os.path.dirname(script_path))
        import apply_gds_keepouts  # type: ignore

        merged_keepouts: dict = {}
        for gds_file in self.config["CELL_GDS"] or []:
            merged_keepouts.update(
                apply_gds_keepouts.extract_keepouts_with_klayout(str(gds_file))
            )

        keepouts_json = os.path.join(self.step_dir, "gds_keepouts.json")
        with open(keepouts_json, "w", encoding="utf8") as fh:
            json.dump(merged_keepouts, fh)

        odb_in = state_in[DesignFormat.ODB]
        assert isinstance(odb_in, Path)
        odb_out = os.path.join(self.step_dir, f"{self.config['DESIGN_NAME']}.odb")

        kwargs, env = self.extract_env(kwargs)
        self.run_subprocess(
            [
                "openroad",
                "-exit",
                "-python",
                script_path,
                "apply",
                str(odb_in),
                odb_out,
                keepouts_json,
            ],
            env=env,
        )
        return {DesignFormat.ODB: Path(odb_out)}, {}


@Step.factory.register()
class FixTieCellVias(Step):
    """
    Post-route check that adds an M2_M1 via onto any routed tie-cell Metal2 landing
    that falls outside foundry GDS Metal2 bounds (preventing open circuits in LVS).
    """

    id = "Odb.FixTieCellVias"
    name = "Fix Tie-Cell Vias (SCL GDS/LEF Sync)"

    inputs = [DesignFormat.ODB]
    outputs = [DesignFormat.ODB]
    config_vars = []

    def run(self, state_in: State, **kwargs) -> Tuple[ViewsUpdate, MetricsUpdate]:
        import json
        import sys

        script_path = os.path.join(
            os.path.dirname(os.path.abspath(__file__)), "scripts", "apply_gds_keepouts.py"
        )
        sys.path.insert(0, os.path.dirname(script_path))
        import apply_gds_keepouts  # type: ignore

        merged_keepouts: dict = {}
        for gds_file in self.config["CELL_GDS"] or []:
            merged_keepouts.update(
                apply_gds_keepouts.extract_keepouts_with_klayout(str(gds_file))
            )

        keepouts_json = os.path.join(self.step_dir, "gds_keepouts.json")
        with open(keepouts_json, "w", encoding="utf8") as fh:
            json.dump(merged_keepouts, fh)

        odb_in = state_in[DesignFormat.ODB]
        assert isinstance(odb_in, Path)
        odb_out = os.path.join(self.step_dir, f"{self.config['DESIGN_NAME']}.odb")

        kwargs, env = self.extract_env(kwargs)
        self.run_subprocess(
            [
                "openroad",
                "-exit",
                "-python",
                script_path,
                "fix_tie_vias",
                str(odb_in),
                odb_out,
                keepouts_json,
            ],
            env=env,
        )
        return {DesignFormat.ODB: Path(odb_out)}, {}


@Step.factory.register()
class KLayoutLVS(KLayoutStep):
    """
    Runs KLayout LVS using the foundry scl_cp8d LVS runset (lvs_os_scl_cp8d.lvs)
    against the OpenROAD-exported CDL + foundry core_iolib_cp8d.cdl.
    """

    id = "SCL.KLayoutLVS"
    name = "Layout Versus Schematic (SCL KLayout)"

    inputs = [
        DesignFormat.CDL,
        DesignFormat.GDS,
        DesignFormat.ODB,
    ]
    outputs = [DesignFormat.SPICE, DesignFormat.CDL]

    config_vars = KLayoutStep.config_vars + [
        Variable(
            "KLAYOUT_LVS_SCRIPT",
            Optional[Path],
            "Path to KLayout LVS script.",
            pdk=True,
        ),
        Variable(
            "CELL_CDLS",
            Optional[List[Path]],
            "CDL subcircuit library files.",
            pdk=True,
        ),
        Variable(
            "PAD_CDLS",
            Optional[List[Path]],
            "IO pad CDL subcircuit files.",
            pdk=True,
        ),
        Variable(
            "EXTRA_CDLS",
            Optional[List[Path]],
            "Additional CDL subcircuit files.",
        ),
        Variable(
            "VDD_NETS",
            Optional[List[str]],
            "Power net names.",
        ),
        Variable(
            "GND_NETS",
            Optional[List[str]],
            "Ground net names.",
        ),
    ]

    def _collect_tie_aliases(self, odb_path: Path, vdd_name: str, gnd_name: str) -> Dict[str, str]:
        """Query ODB for nets driven by VDDCON/TIEHI and VSSCON/TIELO.

        Foundry core_iolib_cp8d.cdl declares VDDCON/VSSCON with only (VDD, GROUND)
        while std_cells_cp8d.gds shorts their output metal2 pin directly to the
        corresponding power/ground rail. Aliasing the tied net to VDD/GROUND in
        the LVS reference CDL matches the physical layout accurately without
        editing foundry CDL files.
        """
        query_py = os.path.join(self.step_dir, "query_ties.py")
        aliases_txt = os.path.join(self.step_dir, "tie_aliases.txt")
        with open(query_py, "w", encoding="utf8") as f:
            f.write(
                f"""
import odb
db = odb.dbDatabase.create()
odb.read_db(db, {str(odb_path)!r})
block = db.getChip().getBlock()
aliases = []
for inst in block.getInsts():
    mname = inst.getMaster().getName()
    if mname == "VDDCON":
        it = inst.findITerm("TIEHI")
        if it and it.getNet():
            aliases.append((it.getNet().getName(), {vdd_name!r}))
    elif mname == "VSSCON":
        it = inst.findITerm("TIELO")
        if it and it.getNet():
            aliases.append((it.getNet().getName(), {gnd_name!r}))
with open({aliases_txt!r}, "w", encoding="utf8") as out:
    for src, dst in aliases:
        out.write(f"{{src}}\\t{{dst}}\\n")
""".lstrip()
            )
        self.run_subprocess(
            [OpenROAD.DetailedPlacement.get_openroad_path(), "-exit", "-no_splash", "-python", query_py],
            log_to=os.path.join(self.step_dir, "query_ties.log"),
        )
        aliases: Dict[str, str] = {}
        if os.path.isfile(aliases_txt):
            with open(aliases_txt, "r", encoding="utf8") as fh:
                for line in fh:
                    parts = line.rstrip("\n").split("\t")
                    if len(parts) == 2 and parts[0]:
                        aliases[parts[0]] = parts[1]
        return aliases

    @staticmethod
    def _rewrite_cdl_with_aliases(cdl_text: str, aliases: Dict[str, str]) -> str:
        """Apply token-level net aliases to logical lines in the top CDL."""
        if not aliases:
            return cdl_text
        # Flatten Spice line continuations first so token replacement is safe.
        logical_lines: List[str] = []
        for raw_line in cdl_text.splitlines():
            if raw_line.startswith("+") and logical_lines:
                logical_lines[-1] += " " + raw_line[1:].strip()
            else:
                logical_lines.append(raw_line)
        rewritten: List[str] = []
        for line in logical_lines:
            stripped = line.strip()
            if stripped.startswith("X"):
                tokens = stripped.split()
                new_tokens = [tokens[0]] + [
                    aliases.get(tok, tok) for tok in tokens[1:-1]
                ] + [tokens[-1]]
                rewritten.append(" ".join(new_tokens))
            else:
                rewritten.append(line)
        return "\n".join(rewritten) + "\n"

    def run(self, state_in: State, **kwargs) -> Tuple[ViewsUpdate, MetricsUpdate]:
        lvs_script_path = self.config["KLAYOUT_LVS_SCRIPT"]
        if not lvs_script_path:
            warn("KLAYOUT_LVS_SCRIPT is unset; skipping SCL.KLayoutLVS.")
            return {}, {}

        kwargs, env = self.extract_env(kwargs)
        reports_dir = os.path.join(self.step_dir, "reports")
        mkdirp(reports_dir)
        lvsdb_report = os.path.join(reports_dir, "lvs.klayout.lvsdb")
        merged_cdl = os.path.join(self.step_dir, f"{self.config['DESIGN_NAME']}_merged.cdl")

        vdd_name = (self.config["VDD_NETS"] or ["VDD"])[0]
        gnd_name = (self.config["GND_NETS"] or ["GROUND"])[0]

        odb_path = state_in[DesignFormat.ODB]
        cdl_path = state_in[DesignFormat.CDL]
        gds_path = state_in[DesignFormat.GDS]
        assert isinstance(odb_path, Path)
        assert isinstance(cdl_path, Path)
        assert isinstance(gds_path, Path)

        aliases = self._collect_tie_aliases(odb_path, vdd_name, gnd_name)
        info(f"Resolved {len(aliases)} tie-cell net alias(es) for LVS CDL.")

        with open(cdl_path, "r", encoding="utf8") as fh:
            design_cdl = self._rewrite_cdl_with_aliases(fh.read(), aliases)

        aliased_cdl = os.path.join(self.step_dir, f"{self.config['DESIGN_NAME']}.cdl")
        with open(aliased_cdl, "w", encoding="utf8") as alias_fh:
            alias_fh.write(design_cdl)

        with open(merged_cdl, "w", encoding="utf8") as out_fh:
            out_fh.write(design_cdl)
            out_fh.write("\n")
            for extra_list in (
                self.config["CELL_CDLS"] or [],
                self.config["EXTRA_CDLS"] or [],
                self.config["PAD_CDLS"] or [],
            ):
                for lib_cdl in extra_list:
                    with open(lib_cdl, "r", encoding="utf8") as in_fh:
                        out_fh.write(in_fh.read())
                        out_fh.write("\n")

        subprocess_result = self.run_subprocess(
            [
                "klayout",
                "-b",
                "-zz",
                "-r",
                str(lvs_script_path),
                "-rd",
                f"input={os.path.abspath(str(gds_path))}",
                "-rd",
                f"topcell={self.config['DESIGN_NAME']}",
                "-rd",
                f"schematic={os.path.abspath(merged_cdl)}",
                "-rd",
                f"report={os.path.abspath(lvsdb_report)}",
                "-rd",
                f"target_netlist={os.path.abspath(os.path.join(self.step_dir, self.config['DESIGN_NAME'] + '.spice'))}",
                "-rd",
                f"lvs_sub={gnd_name}",
            ],
            env=env,
        )

        matched = False
        with open(subprocess_result["log_path"], "r", encoding="utf8") as fh:
            for line in fh:
                if "INFO : Congratulations! Netlists match" in line:
                    matched = True
                    break

        output_spice = os.path.join(self.step_dir, f"{self.config['DESIGN_NAME']}.spice")
        views_updates: ViewsUpdate = {
            DesignFormat.CDL: Path(aliased_cdl),
        }
        if os.path.isfile(output_spice):
            views_updates[DesignFormat.SPICE] = Path(output_spice)
        metrics_updates: MetricsUpdate = {
            "design__lvs_error__count": 0 if matched else 1,
            "design__lvs_unmatched_pin__count": 0 if matched else 1,
            "design__lvs_unmatched_net__count": 0 if matched else 1,
        }
        return views_updates, metrics_updates


@Step.factory.register()
class SCLKLayoutLVSChecker(Checker.LVS):
    id = "Checker.SCLKLayoutLVS"
    name = "SCL KLayout LVS Checker"
    long_name = "SCL KLayout Layout vs. Schematic Checker"


@Step.factory.register()
class SCLFixMetal2PinNotches(Step):
    """
    Heals <= 2.0 um corner-notch Metal2 width errors on core pin stubs (DRC rule 10.2.1)
    before KLayout.DRC so LibreLane's built-in Checker.KLayoutDRC passes cleanly with 0 errors.
    """

    id = "SCL.FixMetal2PinNotches"
    name = "Fix Metal2 Pin Notches (DRC 10.2.1)"

    inputs = [DesignFormat.GDS]
    outputs = [DesignFormat.GDS]
    config_vars = []

    def run(self, state_in: State, **kwargs) -> Tuple[ViewsUpdate, MetricsUpdate]:
        import klayout.db as db  # type: ignore

        scripts_dir = os.path.join(os.path.dirname(os.path.abspath(__file__)), "scripts")
        if scripts_dir not in sys.path:
            sys.path.insert(0, scripts_dir)
        from integrate_padframe import heal_core_m2_pin_notches  # type: ignore

        gds_in = str(state_in[DesignFormat.GDS])
        gds_out = os.path.join(self.step_dir, f"{self.config['DESIGN_NAME']}.gds")

        ly = db.Layout()
        ly.read(gds_in)
        target_cell = ly.cell(self.config["DESIGN_NAME"]) or ly.top_cell()
        assert target_cell is not None, f"Could not find target cell in {gds_in}"
        healed = heal_core_m2_pin_notches(target_cell, ly.layer(10, 0))
        info(f"Healed {healed} Metal2 pin-overlap notch(es) for rule 10.2.1 -> {gds_out}")
        ly.write(gds_out)
        return {DesignFormat.GDS: Path(gds_out)}, {}


@Step.factory.register()
class SCLWriteSimVerilog(OpenROADStep):
    """
    Exports a filler/corner-free post-layout gate-level Verilog netlist (<DESIGN_NAME>.sim.v)
    compatible with foundry cp8d.v + iverilog -gspecify SDF simulation (Readme Section G).
    """

    id = "SCL.WriteSimVerilog"
    name = "Write Post-Layout Simulation Verilog"

    inputs = [DesignFormat.ODB]
    outputs = []

    def get_script_path(self) -> str:
        return os.path.join(
            os.path.dirname(os.path.abspath(__file__)), "scripts", "scl_write_sim_verilog.tcl"
        )


@Step.factory.register()
class SCLGlobalPlacement(OpenROAD.GlobalPlacement):
    id = "SCL.GlobalPlacement"

    def get_script_path(self) -> str:
        return os.path.join(
            os.path.dirname(os.path.abspath(__file__)), "scripts", "scl_gpl.tcl"
        )


@Step.factory.register()
class SCLDetailedPlacement(OpenROAD.DetailedPlacement):
    id = "SCL.DetailedPlacement"

    def get_script_path(self) -> str:
        return os.path.join(
            os.path.dirname(os.path.abspath(__file__)), "scripts", "scl_dpl.tcl"
        )


@Step.factory.register()
class SCLCTS(OpenROAD.CTS):
    id = "SCL.CTS"

    def get_script_path(self) -> str:
        return os.path.join(
            os.path.dirname(os.path.abspath(__file__)), "scripts", "scl_cts.tcl"
        )


@Step.factory.register()
class SCLResizerTimingPostCTS(OpenROAD.ResizerTimingPostCTS):
    id = "SCL.ResizerTimingPostCTS"

    def get_script_path(self) -> str:
        return os.path.join(
            os.path.dirname(os.path.abspath(__file__)), "scripts", "scl_rsz_postcts.tcl"
        )


@Step.factory.register()
class SCLGlobalRouting(OpenROAD.GlobalRouting):
    id = "SCL.GlobalRouting"

    def get_script_path(self) -> str:
        return os.path.join(
            os.path.dirname(os.path.abspath(__file__)), "scripts", "scl_grt.tcl"
        )


@Step.factory.register()
class SCLIRDropReport(OpenROAD.IRDropReport):
    id = "SCL.IRDropReport"

    def run(self, state_in: State, **kwargs) -> Tuple[ViewsUpdate, MetricsUpdate]:
        kwargs, env = self.extract_env(kwargs)
        if not env.get("LIB_VOLTAGE"):
            env["LIB_VOLTAGE"] = "5.0"
        return super().run(state_in, env=env, **kwargs)


Classic = Flow.factory.get("Classic")
assert Classic is not None

SCLCP8DClassic = Classic.Substitute(
    {
        "Yosys.JsonHeader": "SCL.JsonHeader",
        "Yosys.Synthesis": "SCL.Synthesis",
        "+OpenROAD.Floorplan": "Odb.RemoveOddRows",
        "OpenROAD.GlobalPlacement": "SCL.GlobalPlacement",
        "OpenROAD.DetailedPlacement": "SCL.DetailedPlacement",
        "OpenROAD.CTS": "SCL.CTS",
        "OpenROAD.ResizerTimingPostCTS": "SCL.ResizerTimingPostCTS",
        "-OpenROAD.GlobalRouting": "Odb.ApplyGDSKeepouts",
        "OpenROAD.GlobalRouting": "SCL.GlobalRouting",
        "+OpenROAD.DetailedRouting": "Odb.FixTieCellVias",
        "OpenROAD.IRDropReport": "SCL.IRDropReport",
        "-OpenROAD.FillInsertion": "SCL.WriteSimVerilog",
        "+OpenROAD.FillInsertion": "OpenROAD.WriteCDL",
        "+KLayout.StreamOut": "SCL.FixMetal2PinNotches",
        "+Checker.KLayoutDRC": "SCL.KLayoutLVS",
        "+SCL.KLayoutLVS": "Checker.SCLKLayoutLVS",
        "Magic.StreamOut": None,
        "Magic.WriteLEF": None,
        "Odb.CheckDesignAntennaProperties": None,
        "Magic.DRC": None,
        "Magic.SpiceExtraction": None,
        "Netgen.LVS": None,
        "Checker.LVS": None,
        "KLayout.XOR": None,
        "Checker.MagicDRC": None,
        "Checker.XOR": None,
        "Checker.IllegalOverlap": None,
    }
)


def resolve_pdk_root(explicit: Optional[str] = None) -> str:
    candidates = [
        explicit,
        os.environ.get("PDK_ROOT"),
        os.path.expanduser("~/.ciel"),
        "/home/navneet/my_dtech_cp8d/Open_Source_SCL_0.8micron_PDK_digital/open_source_scl_cp8d/open_pdks",
    ]
    for c in candidates:
        if c and os.path.isdir(os.path.join(c, "scl_cp8d")):
            return os.path.abspath(c)
    raise FileNotFoundError("Could not locate scl_cp8d PDK root.")


def _export_sim_verilog(flow: Flow, run_dir: str) -> Optional[str]:
    design_name = str(flow.config["DESIGN_NAME"])
    for step_obj in getattr(flow, "step_objects", []):
        if step_obj.id == "SCL.WriteSimVerilog":
            src = os.path.join(step_obj.step_dir, f"{design_name}.sim.v")
            if os.path.isfile(src):
                dst_dir = os.path.join(run_dir, "final", "nl")
                os.makedirs(dst_dir, exist_ok=True)
                dst = os.path.join(dst_dir, f"{design_name}.sim.v")
                shutil.copy2(src, dst)
                info(f"Copied post-layout simulation Verilog -> {dst}")
                return dst
    return None


def _run_padframe_submission(
    flow: Flow,
    final_state: State,
    run_dir: str,
    args: argparse.Namespace,
) -> None:
    design_name = str(flow.config["DESIGN_NAME"])
    sub_dir = os.path.join(run_dir, "submission")
    os.makedirs(sub_dir, exist_ok=True)

    integrate_py = os.path.join(
        os.path.dirname(os.path.abspath(__file__)), "scripts", "integrate_padframe.py"
    )
    core_lib_cdls = flow.config["CELL_CDLS"] or []
    assert core_lib_cdls, "CELL_CDLS not defined in PDK config"

    cmd = [
        sys.executable,
        integrate_py,
        "--frame-gds",
        os.path.abspath(args.padframe_gds),
        "--frame-cdl",
        os.path.abspath(args.padframe_cdl),
        "--out-dir",
        sub_dir,
        "--core-gds",
        str(final_state[DesignFormat.GDS]),
        "--core-def",
        str(final_state[DesignFormat.DEF]),
        "--core-cdl",
        str(final_state[DesignFormat.CDL]),
        "--core-lib-cdl",
        str(core_lib_cdls[0]),
        "--design-name",
        design_name,
        "--silicon-pos",
        args.silicon_pos,
        "--version",
        args.version,
    ]
    if args.pad_map:
        cmd += ["--pad-map", os.path.abspath(args.pad_map)]
    if args.silicon_gds:
        cmd += ["--silicon-gds", os.path.abspath(args.silicon_gds)]
    if args.silicon_no:
        cmd += ["--silicon-no", args.silicon_no]
    if args.date:
        cmd += ["--date", args.date]

    subprocess.run(cmd, check=True)

    if args.silicon_no and args.date:
        base = f"{args.silicon_no}_{design_name}_{args.date}_{args.version}"
        top_name = args.silicon_no
    else:
        base = f"{design_name}_chip"
        top_name = args.silicon_no if args.silicon_no else f"{design_name}_chip"

    chip_gds = os.path.join(sub_dir, f"{base}.gds")
    chip_cdl = os.path.join(sub_dir, f"{base}.cdl")
    drc_lyrdb = os.path.join(sub_dir, f"{base}_drc.lyrdb")
    lvs_lyrdb = os.path.join(sub_dir, f"{base}_lvs.lyrdb")
    lvs_spice = os.path.join(sub_dir, f"{base}_extracted.spice")

    drc_script = str(flow.config["KLAYOUT_DRC_RUNSET"])
    lvs_script = str(flow.config["KLAYOUT_LVS_SCRIPT"])

    subprocess.run(
        [
            "klayout",
            "-b",
            "-zz",
            "-r",
            drc_script,
            "-rd",
            f"input={chip_gds}",
            "-rd",
            f"topcell={top_name}",
            "-rd",
            f"report={drc_lyrdb}",
        ],
        check=True,
    )
    tree = ET.parse(drc_lyrdb)
    drc_items = tree.getroot().findall(".//items/item")
    if drc_items:
        raise RuntimeError(f"Full-chip KLayout DRC reported {len(drc_items)} violation(s) in {drc_lyrdb}")
    info(f"Full-chip KLayout DRC passed cleanly (0 violations): {drc_lyrdb}")

    lvs_proc = subprocess.run(
        [
            "klayout",
            "-b",
            "-zz",
            "-r",
            lvs_script,
            "-rd",
            f"input={chip_gds}",
            "-rd",
            f"topcell={top_name}",
            "-rd",
            f"schematic={chip_cdl}",
            "-rd",
            f"report={lvs_lyrdb}",
            "-rd",
            f"target_netlist={lvs_spice}",
            "-rd",
            "lvs_sub=GROUND",
        ],
        check=True,
        capture_output=True,
        text=True,
    )
    if "INFO : Congratulations! Netlists match" not in lvs_proc.stdout:
        raise RuntimeError(f"Full-chip KLayout LVS did not match cleanly! Check {lvs_lyrdb}")
    info(f"Full-chip KLayout LVS matched cleanly: {lvs_lyrdb}")

    with open(chip_gds, "rb") as fh:
        md5_hex = hashlib.md5(fh.read()).hexdigest()
    md5_path = f"{chip_gds}.md5"
    with open(md5_path, "w", encoding="utf8") as fh:
        fh.write(f"{md5_hex}  {os.path.basename(chip_gds)}\n")
    info(f"Submission GDS MD5: {md5_hex} -> {md5_path}")


def _collect_stage_reports(run_dir: str) -> None:
    """Collect key reports from every completed stage into <run_dir>/reports_summary/."""
    import glob
    import shutil

    out_dir = os.path.join(run_dir, "reports_summary")
    os.makedirs(out_dir, exist_ok=True)

    # Patterns: (stage_glob, relative_report_globs, dest_prefix)
    report_specs = [
        ("*-verilator-lint", ["verilator-lint.log"], "01_lint"),
        ("*-scl-synthesis", ["reports/stat.rpt", "scl-synthesis.log"], "02_synthesis"),
        ("*-openroad-staprepnr", ["summary.rpt", "*/checks.rpt"], "03_sta_prepnr"),
        ("*-odb-removeoddrows", ["odb-removeoddrows.log"], "04_odd_rows"),
        ("*-openroad-generatepdn", ["openroad-generatepdn.log"], "05_pdn"),
        ("*-checker-powergridviolations", ["*.log"], "06_power_grid_check"),
        ("*-openroad-stamidpnr*", ["wns.min.rpt", "wns.max.rpt", "violator_list.rpt", "checks.rpt"], "07_sta_midpnr"),
        ("*-scl-detailedplacement", ["scl-detailedplacement.log"], "08_detailed_placement"),
        ("*-scl-cts", ["cts.rpt", "scl-cts.log"], "09_cts"),
        ("*-scl-resizertimingpostcts", ["scl-resizertimingpostcts.log"], "10_resizer_postcts"),
        ("*-scl-globalrouting", ["scl-globalrouting.log"], "11_global_route"),
        ("*-openroad-detailedrouting", ["openroad-detailedrouting.log"], "12_detailed_route"),
        ("*-openroad-checkantennas*", ["*antenna*.rpt", "*.log"], "13_antennas"),
        ("*-openroad-stapostpnr", ["summary.rpt", "*/checks.rpt"], "14_sta_postpnr"),
        ("*-scl-irdropreport", ["*.log", "*ir*.rpt"], "15_ir_drop"),
        ("*-klayout-drc", ["reports/drc.klayout.lyrdb"], "16_core_drc"),
        ("*-scl-klayoutlvs", ["reports/lvs.klayout.lvsdb", "tie_aliases.txt"], "17_core_lvs"),
        ("*-misc-reportmanufacturability", ["manufacturability.rpt"], "18_manufacturability"),
        ("submission", ["*_drc.lyrdb", "*_lvs.lyrdb", "*.md5"], "19_submission"),
        ("final", ["metrics.json"], "20_final_metrics"),
    ]

    collected = []
    for stage_glob, rel_globs, prefix in report_specs:
        stage_dirs = sorted(glob.glob(os.path.join(run_dir, stage_glob)))
        for sdir in stage_dirs:
            stag_name = os.path.basename(sdir)
            for rglob in rel_globs:
                for src in sorted(glob.glob(os.path.join(sdir, rglob))):
                    if not os.path.isfile(src):
                        continue
                    rel = os.path.relpath(src, sdir).replace(os.sep, "_")
                    dst_name = f"{prefix}__{stag_name}__{rel}"
                    dst = os.path.join(out_dir, dst_name)
                    shutil.copy2(src, dst)
                    collected.append((prefix, stag_name, dst_name))

    index_path = os.path.join(out_dir, "INDEX.md")
    with open(index_path, "w", encoding="utf8") as fh:
        fh.write(f"# Stage Reports Summary ({os.path.basename(run_dir)})\n\n")
        fh.write("| Category | Stage | Report File |\n")
        fh.write("| :--- | :--- | :--- |\n")
        for prefix, stag_name, dst_name in collected:
            fh.write(f"| `{prefix}` | `{stag_name}` | `{dst_name}` |\n")
    info(f"Collected {len(collected)} stage report(s) into {out_dir}")


def main() -> None:
    parser = argparse.ArgumentParser(description="Run LibreLane RTL-to-GDS on SCL 0.8um CP8D")
    parser.add_argument("--config", default=os.path.join(os.path.dirname(__file__), "config.json"))
    parser.add_argument("--pdk-root", default=None)
    parser.add_argument("--tag", default=None)
    parser.add_argument("--frm", default=None)
    parser.add_argument("--to", default=None)
    parser.add_argument("--overwrite", action="store_true")
    parser.add_argument("--padframe-gds", default=None, help="Path to foundry padframe GDS (e.g. frame5mmx5mm.gds)")
    parser.add_argument("--padframe-cdl", default=None, help="Path to foundry padframe CDL (e.g. frame5mmx5mm.cdl)")
    parser.add_argument("--pad-map", default=None, help="JSON pad swap / signal assignment map for integrate_padframe.py")
    parser.add_argument("--silicon-gds", default=None, help="Optional official Silicon No. GDS (e.g. OS0255.gds)")
    parser.add_argument("--silicon-no", default=None, help="Case-sensitive Silicon number (e.g. OS0255)")
    parser.add_argument("--silicon-pos", default="400,4570", help="Unscaled Silicon block origin X,Y in um")
    parser.add_argument("--date", default=None, help="Submission date ddmmyyyy (Section-3 filename)")
    parser.add_argument("--version", default="v0", help="Submission version tag (default: v0)")
    args = parser.parse_args()

    pdk_root = resolve_pdk_root(args.pdk_root)
    flow = SCLCP8DClassic(
        [args.config],
        pdk="scl_cp8d",
        pdk_root=pdk_root,
        scl="digital_cp8d",
    )
    final_state = flow.start(
        tag=args.tag,
        frm=args.frm,
        to=args.to,
        overwrite=args.overwrite,
    )
    run_dir = flow.run_dir
    if run_dir:
        _export_sim_verilog(flow, run_dir)
        if args.padframe_gds and args.padframe_cdl:
            _run_padframe_submission(flow, final_state, run_dir, args)
        _collect_stage_reports(run_dir)


if __name__ == "__main__":
    main()
