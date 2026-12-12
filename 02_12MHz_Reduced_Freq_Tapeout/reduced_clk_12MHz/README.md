# reduced_clk_12MHz

The OS0255 SE-ASIC-001 submission RTL running on the RealDigital Boolean board (Spartan-7 XC7S50-CSGA324-1) at the **tape-out clock of 12.000 MHz**.

The FPGA integration method is copied from `../intergrated_testing_asic_dft`. The only difference is that the MMCM now makes 12 MHz instead of 16.384 MHz.

Both source projects (`OS0255_speechasic_submission_01122026` and `intergrated_testing_asic_dft`) were left unchanged.

## 1. ASIC RTL: preserved exactly
- `rtl/asic/` holds the 14 files from `OS0255_speechasic_submission_01122026/02_rtl`, **byte-identical**.
- A pristine copy and its MD5 sums are in `asic_original_snapshot/`.
- To check, run from `reduce_before_working`:
  ```
  diff -r ../../OS0255_speechasic_submission_01122026/02_rtl reduced_clk_12MHz/rtl/asic
  ```
  It returns no differences.
- The submission RTL matches the `intergrated_testing_asic_dft` ASIC RTL. The only difference is one comment in `speechasic.v`; the submission already has GOLDEN = 16'h34D4.

## 2. Clock: why 12 MHz
| Source | Value |
|---|---|
| `03_constraints_and_config/speechasic.sdc` | `create_clock -period 83.333` (12.000 MHz) |
| `03_constraints_and_config/config.json` | `CLOCK_PERIOD 83.333` |
| `06_postlayout_sim/tb_12m_tt.v` | `#41.6665` half period. The log shows TEST_PASS=1, TEST_SO=34d4 |
| Reference XDC / MMCM (`intergrated_testing_asic_dft`) | 16.38418 MHz. **Not used here** |

**MMCM:** MMCME2_BASE, the same structure as the reference (BUFG in, BUFG feedback, BUFG out).
- PFD = 100 MHz / D1 = 100 MHz, inside the 10–450 MHz range.
- VCO = 100 MHz × 9.000 = 900 MHz, inside the 600–1200 MHz range.
- CLKOUT0 = 900 / 75.000 = **12.000 MHz exactly**.
- Vivado confirms the generated clock `clk12_raw` has a period of **83.333 ns**.

**Effect on the audio interface.** The ASIC divides its clock by fixed ratios, so all rates scale by 12 / 16.384:

| Signal | 16.384 MHz build | 12 MHz build |
|---|---|---|
| BCLK | 1.024 MHz | **750 kHz** |
| WS / sample rate | 16 kHz | **11.71875 kHz** |
| Frame (16 samples) | 1 ms | 1.365 ms |
| LED15 blink | 15.6 Hz | **11.4 Hz** |
| Self-test duration | 17.96 ms | **24.5 ms** |
| Reset hold-off (2^16 cycles) | 4.0 ms | 5.46 ms |

## 3. Files added (FPGA-only, none of them go to the ASIC flow)
| File | Origin | Change vs `intergrated_testing_asic_dft` |
|---|---|---|
| `ip/clk_12m/clk_12m_mmcm.v` | from `clk_16m384_mmcm.v` | Module renamed; **M=9, D=1, O=75** (was 29/3/59) |
| `rtl/fpga/boolean_top_dft.v` | copy | Uses `clk_12m_mmcm` / `clk_12m`. Pins and LED mapping unchanged |
| `rtl/fpga/fpga_reset_sync.v` | copy | Comments only (clock name, 5.46 ms) |
| `rtl/fpga/frame_buffer_fpga.v` | copy, unchanged | LUTRAM replacement for the LTCH11 latch buffer |
| `constraints/boolean_board_dft.xdc` | copy | MMCM pin path `u_mmcm_12m`, comments. **All pins and IOSTANDARDs unchanged** |
| `tb/*.v` | copy | Clock period changed to 41.6667 ns; DFT timeout 120 ms; BCLK-running threshold changed to 70 edges per 100 µs |
| `sim/run_all.sh`, `scripts/*.tcl` | copy | Paths and project name only |
| `reference_topv6_rtl/` | copy | Comparison reference for simulation only |

Switches, LEDs, PmodA I2S and the 3.5 mm PDM jack are identical to `intergrated_testing_asic_dft`. Its `docs/BOARD_TEST_CONFIGURATION.md` applies here too, with the timings from the table in section 2.

## 4. Results (all actually run; **no hardware test yet**)
### Simulation (`bash sim/run_all.sh 4096`, Icarus; see `reports/sim/SUMMARY.txt`)
| # | Check | Result |
|---|---|---|
| 01/02 | Lint ASIC top and FPGA top | PASS, 0 warnings |
| 03 | Frame buffer: ASIC latch vs FPGA LUTRAM | PASS |
| 04 | DFT self-test, RTL GOLDEN, both buffers | **PASS**, 3 runs: sig 34D4, TEST_PASS=1, TEST_DONE after 24.5 ms |
| 05 | Negative check with 21D5 forced | Mismatch detected, as expected |
| 06/07/07b/08 | Board sim at 12 MHz, 8 segments × 4096 samples | **FPGA top bit-exact to the pure ASIC RTL on all 8 segments.** Bypass and preset 0 are bit-exact to the input |

### Vivado 2025.2 (`scripts/create_project.tcl`; reports in `reports/vivado/`)
| Item | Result |
|---|---|
| Errors / critical warnings | 0 / 0 |
| Latches / black boxes | 0 / 0 |
| Timing at 83.333 ns | **WNS +58.206 ns, WHS +0.117 ns**. All constraints met |
| Routing | All nets routed, 0 errors |
| Utilization | 843 LUTs (12 LUTRAM), 589 FFs, 1 MMCM, 3 BUFG, 0 BRAM, 0 DSP |
| Power | 0.174 W |
| DRC / methodology | CFGBVS-1 and 2 × LUTAR-1. Same as the reference, and same reasons |
| Bitstream | `reports/vivado/boolean_top_dft.bit` |

## 5. Integration issues found
1. **The clock differs from the reference.** The reference XDC and MMCM produce 16.384 MHz, but the submission was signed off at 12 MHz. That is why this project uses 12 MHz.
2. **The audio rates change with the clock.** BCLK is 750 kHz and Fs is 11.72 kHz.
   - Check that your I2S microphone accepts a 750 kHz BCLK. Many MEMS mics specify a minimum SCK, often about 1 MHz or higher. If yours does, it may not start.
   - Speech pitch is not affected, because the input and output use the same Fs. The bandwidth drops to about 5.9 kHz.
3. **A testbench threshold was tied to the old clock.** The DFT TB "BCLK running" check expected at least 90 edges per 100 µs, which is valid only at 16.384 MHz. I changed it to 70 (the correct count is 75). This is a testbench change only.
4. **Carried over from the reference:**
   - The audio output is not muted during the self-test (F5).
   - Noise reduction at strong presets is weak with the 16-sample frame.
   - CFGBVS is not set, because the reference does not state the bank-0 voltage.
   - These are unchanged, because the ASIC RTL must stay as supplied.

## 6. Rebuild
```
vivado -mode batch -source scripts/create_project.tcl      # project + synth + impl + bitstream
vivado -mode batch -source scripts/build_nonproject.tcl    # same build without the .xpr (works while the GUI has it open)
bash sim/run_all.sh 4096                                   # simulation regression (~15 min)
```
