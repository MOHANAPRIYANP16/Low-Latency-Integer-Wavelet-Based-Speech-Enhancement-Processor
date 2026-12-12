"""Generate the deterministic stimulus used by tb_board_compare.v.

Writes (in the current directory):
  stim.hex    NSEG*NSAMP 16-bit two's-complement noisy input samples
  clean.txt   matching noise-free reference (for SNR analysis)
  seg_sw.hex  switch word per segment (same bit positions in both designs:
              sw[2:0]=THR_SEL, sw[3]=SOFT_HARD, sw[5]=BYPASS, others 0)
"""
import sys
import numpy as np

NSAMP = int(sys.argv[1]) if len(sys.argv) > 1 else 2048
FS = 16000.0

# (name, thr_sel, soft, bypass, full_scale)
SEGMENTS = [
    ("bypass",         0, 0, 1, False),
    ("preset0_hard",   0, 0, 0, False),
    ("preset3_hard",   3, 0, 0, False),
    ("preset3_soft",   3, 1, 0, False),
    ("preset7_hard",   7, 0, 0, False),
    ("preset7_soft",   7, 1, 0, False),
    ("fs_preset0",     0, 0, 0, True),
    ("fs_preset5_soft",5, 1, 0, True),
]


def segment_signal(seg_idx, full_scale):
    rng = np.random.default_rng(1234 + seg_idx)
    t = np.arange(NSAMP) / FS
    if full_scale:
        clean = 30000.0 * np.sin(2 * np.pi * 440 * t) + 1500.0 * np.sin(2 * np.pi * 2500 * t)
        noise = rng.normal(0.0, 300.0, NSAMP)
    else:
        clean = (3000.0 * np.sin(2 * np.pi * 300 * t)
                 + 2000.0 * np.sin(2 * np.pi * 700 * t + 1.0)
                 + 1000.0 * np.sin(2 * np.pi * 150 * t + 0.3)
                 + 600.0 * np.sin(2 * np.pi * 1500 * t + 2.0))
        noise = rng.normal(0.0, 150.0, NSAMP)
    noisy = np.clip(np.round(clean + noise), -32768, 32767).astype(np.int64)
    clean = np.clip(np.round(clean), -32768, 32767).astype(np.int64)
    return clean, noisy


def main():
    with open("stim.hex", "w") as fs, open("clean.txt", "w") as fc, open("seg_sw.hex", "w") as fw:
        for i, (name, thr, soft, byp, full) in enumerate(SEGMENTS):
            clean, noisy = segment_signal(i, full)
            for c, n in zip(clean, noisy):
                fs.write("%04x\n" % (int(n) & 0xFFFF))
                fc.write("%d %d\n" % (i, int(c)))
            fw.write("%02x\n" % ((thr & 7) | (soft << 3) | (byp << 5)))
    with open("segments.txt", "w") as f:
        for i, s in enumerate(SEGMENTS):
            f.write("%d %s %d %d %d %d\n" % (i, s[0], s[1], s[2], s[3], int(s[4])))
    print("stimulus: %d segments x %d samples" % (len(SEGMENTS), NSAMP))


if __name__ == "__main__":
    main()
