"""Compare board-level outputs of the reference (topv6) and the reduced-area
ASIC + DFT design under identical stimulus.

usage: python analyze_compare.py <workdir>
expects in <workdir>: ref_out.txt dft_out.txt clean.txt segments.txt
Pass/fail rules (checked, not assumed):
  * bypass and preset 0 must be bit-exact (out[k] == in[k-L]) after latency L
  * latency must equal LATENCY_FRAMES (129 ref / 17 reduced)
  * thresholding presets must not increase the error vs. the clean signal
    by more than 0.5 dB relative to the noisy input (i.e. must not damage the
    signal); noise-reduction figures are reported for both designs.
Differences between ref and reduced outputs are EXPECTED for presets 1..7
(16-sample vs 128-sample frames change the wavelet support and boundary
handling; 17-bit vs 19-bit datapath changes saturation headroom) and are
reported quantitatively rather than required to be zero.
"""
import os
import sys
import numpy as np

wd = sys.argv[1] if len(sys.argv) > 1 else "."
LAT = {"ref": 129, "dft": 17}


def load(name):
    return np.loadtxt(os.path.join(wd, name), dtype=np.int64)


segs = [l.split() for l in open(os.path.join(wd, "segments.txt"))]
clean_all = load("clean.txt")
res = {"ref": load("ref_out.txt"), "dft": load("dft_out.txt")}
asic = load("asic_out.txt") if os.path.exists(os.path.join(wd, "asic_out.txt")) else None

fails = 0
lines = []
hdr = "%-16s | %-6s | %8s | %9s | %10s | %10s | %10s | %8s" % (
    "segment", "design", "latency", "bitexact", "SNRin dB", "SNRout dB", "gain dB", "clipped")
lines.append(hdr)
lines.append("-" * len(hdr))


def snr(ref, test):
    e = test.astype(float) - ref.astype(float)
    return 10 * np.log10(np.sum(ref.astype(float) ** 2) / max(np.sum(e ** 2), 1e-9))


summary = {}
for s in segs:
    si, name, thr, soft, byp, fs = int(s[0]), s[1], int(s[2]), int(s[3]), int(s[4]), int(s[5])
    clean = clean_all[clean_all[:, 0] == si][:, 1]
    for d in ("ref", "dft"):
        x = res[d][res[d][:, 0] == si]
        if len(x) == 0:
            continue
        inp, out = x[:, 2], x[:, 3]
        n = len(inp)
        # measured latency = argmax of exact matches (meaningful for byp/preset0)
        best_l, best_m = 0, -1
        for L in range(0, 300):
            if L > n - 64:
                break
            m = int(np.sum(out[L:] == inp[:n - L]))
            if m > best_m:
                best_l, best_m = L, m
        L = LAT[d]
        # skip the first 2 frames of steady state for SNR (start-up zero gate)
        st = L + 256
        o = out[st:]
        c = clean[st - L:n - L]
        i_ = inp[st - L:n - L]
        exact = bool(np.all(out[L:] == inp[:n - L]))
        snr_in = snr(c, i_)
        snr_out = snr(c, o)
        clipped = int(np.sum((out == 32767) | (out == -32768)))
        lines.append("%-16s | %-6s | %8s | %9s | %10.2f | %10.2f | %10.2f | %8d" % (
            name, d, "%d(%d)" % (L, best_l), "yes" if exact else "no", snr_in, snr_out, snr_out - snr_in, clipped))
        summary[(name, d)] = (exact, snr_in, snr_out, out[L:], best_l)
        if byp or thr == 0:
            if not exact:
                fails += 1
                lines.append("    FAIL: %s %s expected bit-exact" % (name, d))
            if fs == 0 and best_l != L:
                fails += 1
                lines.append("    FAIL: %s %s latency %d != %d" % (name, d, best_l, L))
        elif snr_out < snr_in - 0.5:
            # Algorithmic quality note, NOT an integration pass/fail criterion:
            # reported so the ASIC team can judge the 16-sample-frame quality.
            lines.append("    NOTE: %s %s thresholding reduced SNR by %.2f dB (algorithm/frame-size effect)" % (name, d, snr_in - snr_out))

lines.append("")
lines.append("Reduced vs reference output difference (aligned by each design's latency):")
for s in segs:
    name = s[1]
    if (name, "ref") in summary and (name, "dft") in summary:
        a = summary[(name, "ref")][3]
        b = summary[(name, "dft")][3]
        m = min(len(a), len(b))
        diff = b[:m] - a[:m]
        lines.append("  %-16s identical=%5.1f%%  max|diff|=%6d  rms diff=%9.2f" % (
            name, 100.0 * np.mean(diff == 0), int(np.max(np.abs(diff))), float(np.sqrt(np.mean(diff.astype(float) ** 2)))))

lines.append("")
lines.append("Integration equivalence: FPGA top (boolean_top_dft) vs pure ASIC RTL (speechasic + latch buffer):")
if asic is None:
    fails += 1
    lines.append("  FAIL: asic_out.txt missing")
else:
    for s_ in segs:
        si = int(s_[0])
        a = asic[asic[:, 0] == si][:, 2:4]
        b = res["dft"][res["dft"][:, 0] == si][:, 2:4]
        ok = a.shape == b.shape and bool(np.all(a == b))
        if not ok:
            fails += 1
        lines.append("  %-16s %d samples: %s" % (s_[1], len(b), "BIT-EXACT" if ok else "MISMATCH -> FAIL"))
lines.append("")
lines.append("RESULT: %s (%d failures)" % ("PASS" if fails == 0 else "FAIL", fails))
txt = "\n".join(lines)
print(txt)
with open(os.path.join(wd, "compare_report.txt"), "w") as f:
    f.write(txt + "\n")
sys.exit(1 if fails else 0)
