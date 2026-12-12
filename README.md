# Low-Latency Integer Wavelet-Based Speech Enhancement Processor (SE-ASIC-001)

Real-time integer LeGall 5/3 lifting wavelet speech-enhancement processor targeting the **RealDigital Boolean Board** (`xc7s50csga324-1`) and **SCL Tapeout (`OS0255` / `speechasic`)**.

---

## Repository Structure (`main`)

The repository is organized into two frequency domains:

```text
.
├── 01_16MHz_FPGA_Prototype/
│   └── topv5_NOV28/                           # 16.384 MHz full-feature FPGA prototype (Boolean Board)
│       ├── rtl/                               # 13 Verilog/header RTL sources
│       ├── constraints/boolean_board.xdc      # Pinout & 100 MHz -> 16.384 MHz constraints
│       ├── scripts/                           # build_vivado.tcl, run_sim.sh
│       ├── tb/                                # 6-layer verification testbenches
│       ├── sim/                               # Layer 1–6 simulation logs
│       ├── build/                             # Routed bitstream (boolean_top.bit) & Vivado reports
│       └── Boolean_Board_Technical_Specification.pdf
│
└── 02_12MHz_Reduced_Freq_Tapeout/
    ├── reduced_clk_12MHz/                     # Final 12.000 MHz FPGA implementation of the tapeout RTL
    │   ├── rtl/asic/                          # 14 RTL files (byte-identical to OS0255 submission 02_rtl)
    │   ├── rtl/fpga/                          # FPGA wrapper (boolean_top_dft.v, reset sync, LUTRAM buffer)
    │   ├── ip/clk_12m/clk_12m_mmcm.v          # MMCME2_BASE: 100 MHz -> 12.000 MHz (M=9, D=1, O=75)
    │   ├── constraints/boolean_board_dft.xdc  # Boolean Board pinout & 12 MHz timing constraints
    │   ├── scripts/                           # create_project.tcl, build.tcl, build_nonproject.tcl
    │   ├── tb/                                # Equivalence, DFT self-test, & board comparison TBs
    │   ├── sim/                               # Icarus regression runner (run_all.sh) & Python tools
    │   ├── reports/                           # Vivado bitstream (boolean_top_dft.bit), timing/util & sim logs
    │   ├── asic_original_snapshot/            # Pristine RTL snapshot + MD5 checksums
    │   ├── reference_topv6_rtl/               # Simulation comparison baseline used by sim/run_all.sh
    │   └── README.md
    │
    └── OS0255_speechasic_submission_01122026/ # Final 12.000 MHz SCL Tapeout Submission Package
        ├── 01_submission/                     # Final GDS (OS0255_speechasic_01122026_v0.gds), CDL, SPICE, DRC/LVS
        ├── 02_rtl/                            # 14 signoff ASIC RTL files
        ├── 03_constraints_and_config/         # speechasic.sdc (83.333 ns / 12 MHz), LibreLane config & scripts
        ├── 04_final_views/                    # DEF, GDS, KLayout GDS, LEF, LIB, ODB, PNL, SDF, SPEF, etc.
        ├── 05_reports/                        # STA (TT/SS/FF), IR-drop, DRC, LVS, & final metrics JSON
        ├── 06_postlayout_sim/                 # Post-layout gate simulations (TT & SS @ 12 MHz)
        └── gds.jpeg                           # Final layout preview
```

---

## Comparison Summary

| Metric | `01_16MHz_FPGA_Prototype/topv5_NOV28` | `02_12MHz_Reduced_Freq_Tapeout/reduced_clk_12MHz` | `OS0255_speechasic_submission_01122026` |
|---|---|---|---|
| **Clock Frequency** | 16.384 MHz (61.034 ns) | 12.000 MHz (83.333 ns) | 12.000 MHz (83.333 ns) |
| **Audio I2S Rates** | BCLK = 1.024 MHz, Fs = 16 kHz | BCLK = 750 kHz, Fs = 11.71875 kHz | BCLK = 750 kHz, Fs = 11.71875 kHz |
| **Target Platform** | Spartan-7 `xc7s50csga324-1` | Spartan-7 `xc7s50csga324-1` | SCL ASIC Tapeout (`speechasic`) |
| **Timing Slack** | WNS +36.775 ns, WHS +0.055 ns | WNS +58.206 ns, WHS +0.117 ns | 0 setup/hold violations (TT / SS / FF) |
| **Resource / Area** | 1,319 LUTs, 875 FFs | 843 LUTs, 589 FFs | 13,065 std cells, 4100 × 4100 µm die |
| **Verification** | 6-layer sim + routed `.bit` | Bit-exact vs pure ASIC RTL, DFT PASS (`34D4`), routed `.bit` | DRC 0, LVS 0, Antenna 0, Gate sim PASS (`34D4`) |

---

## Quick Rebuild Commands

### 16.384 MHz Prototype (`01_16MHz_FPGA_Prototype/topv5_NOV28`)
```bash
cd 01_16MHz_FPGA_Prototype/topv5_NOV28
vivado -mode batch -source scripts/build_vivado.tcl
bash scripts/run_sim.sh
```

### 12.000 MHz Reduced-Clock Tapeout FPGA (`02_12MHz_Reduced_Freq_Tapeout/reduced_clk_12MHz`)
```bash
cd 02_12MHz_Reduced_Freq_Tapeout/reduced_clk_12MHz
vivado -mode batch -source scripts/create_project.tcl
bash sim/run_all.sh 4096
```
