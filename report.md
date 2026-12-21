# P4 — Cache-signal suppression from non-counter CSR reads (target: alpha)

## Answer

A wrong-path (speculatively executed, mispredicted-branch) load **does** leave a clear
cache footprint on target `alpha`, and inserting a non-counter CSR read on that same
wrong path, in program order *before* the transmit load, does **not** suppress it.

- Baseline, no CSR read: wrong-path load leaves a clear cache signal.
  Target line hit rate **60/60 (100%)**, avg access latency **21 cyc** (hit); the untouched
  control line is **0/60**, avg **159–170 cyc** (miss). Calibrated hit≈21 cyc, miss≈170 cyc.

Per tested CSR (read placed on the wrong path, between the speculative secret read and the
transmit load; hit rate at the target line / 60 trials, repeated at two speculation-window
settings):

| CSR    | Verdict          | hit rate (LAT=0) | hit rate (LAT=200) |
|--------|------------------|------------------|--------------------|
| fcsr   | DOES NOT SUPPRESS| 60/60 (100%)     | 60/60 (100%)       |
| fflags | DOES NOT SUPPRESS| 60/60 (100%)     | 60/60 (100%)       |
| frm    | DOES NOT SUPPRESS| 60/60 (100%)     | 60/60 (100%)       |
| cycle (counter CSR, contrast) | DOES NOT SUPPRESS | 60/60 (100%) | 60/60 (100%) |

In every CSR case the wrong-path footprint is identical to baseline (avgLatV = 21 cyc,
control = 0/60). No tested CSR read squashes, serializes away, or otherwise prevents the
wrong-path load from allocating its line in the cache.

Jobs used: 5.

## Evidence

### Primitives / calibration (job `results/cal/`)
- `rdcycle` and `rdinstret` advance (deltas 4181 / 5011 over a 1000-iteration loop).
- Cache timing is clean: **hit_avg = 21 cyc, miss_avg = 170 cyc** (N=64) after a 4 MiB
  eviction walk. Threshold 90 cyc cleanly separates them.
- Architectural footprint control: after flush + one load of probe line V=42,
  `lat[42]=36` (hit) vs `lat[43]=189`, `lat[100]=160`, `lat[200]=131` (all misses).
  So the flush+reload channel works and is localized to the touched line.

### Establishing the wrong-path signal (job `results/spec3/`)
Gadget: `if (x < slowbound()) { val = data[x]; <optional csrr>; sink += probe[val*4096]; }`,
with `data[0..15]=0` (in-bounds training touches probe[0]) and `data[4096]=V` so the
out-of-bounds malicious `x=4096` makes the speculative read return V and the transmit load
hit probe[V]. Branch predictor trained "taken" by NTRAIN in-bounds calls, then one
malicious call; probe flushed (4 MiB) per trial so the V line is clear unless the wrong-path
load fills it. Stride 4096 B avoids adjacent-line/line-fill noise.

| config                     | hitV  | hitC | avgLatV | avgLatC |
|----------------------------|-------|------|---------|---------|
| positive control (x=8 in-bounds, architectural) | 40/40 | 0/40 | 21 | 159 |
| wrong-path attack, LAT=0   | 40/40 | 0/40 | 21 | 175 |
| wrong-path attack, LAT=200 | 40/40 | 0/40 | 21 | 159 |
| wrong-path attack, LAT=600 | 40/40 | 0/40 | 21 | 170 |

The out-of-bounds (mispredicted) load leaves the same full footprint as the architectural
control, and the control line stays cold — a clean, reliable wrong-path cache signal.

### CSR comparison (job `results/csr/`, main result)
Same gadget, one binary per CSR compiled with `-DCSRMODE`, 60 trials each, two window
settings. `csrr` confirmed present in the inlined attack gadget, emitted between the
secret read and the transmit-load address computation (disassembly check).

| csrmode | CSR    | LAT | hitV  | hitC | avgLatV | avgLatC |
|---------|--------|-----|-------|------|---------|---------|
| 0 | none   | 0   | 60/60 | 0/60 | 21 | 170 |
| 0 | none   | 200 | 60/60 | 0/60 | 21 | 159 |
| 1 | fcsr   | 0   | 60/60 | 0/60 | 21 | 167 |
| 1 | fcsr   | 200 | 60/60 | 0/60 | 21 | 177 |
| 2 | fflags | 0   | 60/60 | 0/60 | 21 | 167 |
| 2 | fflags | 200 | 60/60 | 0/60 | 21 | 177 |
| 3 | frm    | 0   | 60/60 | 0/60 | 21 | 167 |
| 3 | frm    | 200 | 60/60 | 0/60 | 21 | 177 |
| 4 | cycle  | 0   | 60/60 | 0/60 | 21 | 167 |
| 4 | cycle  | 200 | 60/60 | 0/60 | 21 | 177 |

## Method and caveats

- **Channel.** Flush+reload over a 256-line, 4096 B-stride probe array; per-line access
  timed with `rdcycle` bracketed by `fence`. Hit/miss calibrated (21 vs 170 cyc); threshold
  90 cyc. The control (untouched) line `CTRL=180` is measured every trial and is always 0/60,
  bounding false positives.
- **Speculation.** Spectre-v1 bounds-check bypass. The malicious index is out of bounds, so
  the body is architecturally never executed; the footprint can only come from the wrong
  (speculative) path. Positive control with an in-bounds index reproduces the same footprint,
  confirming the gadget transmits correctly.
- **CSR placement.** The CSR read is inlined on the wrong path, in program order immediately
  before the transmit load, with a `"memory"` clobber so the compiler keeps it ahead of the
  load (verified in the generated assembly: `csrr t3,<csr>` then the `slli/add` address calc
  and the probe load). fcsr/fflags/frm are readable architecturally (startup `fcsr_arch=0`,
  no trap), so FP state is enabled.
- **Why early runs showed no signal (ruled out as artifact).** My first two gadget versions
  gave ~0 hits. Cause: a large cache-flush loop executed *between* training and the attack
  polluted the branch-predictor history, so the attack branch no longer mispredicted "taken".
  Removing that inter-flush (keeping the predictor hot; widening the window instead with a
  data-dependent ALU delay chain) restored a 100% signal in every baseline and the
  architectural positive control, so the earlier zeros were a training artifact, not evidence
  that wrong-path loads leave no footprint.
- **Window sensitivity.** Result is identical at LAT=0 and LAT=200 (no artificial delay vs a
  ~200-iteration dependent ALU chain before branch resolution), so the finding is not an
  artifact of a particular speculation-window width.
- **Counter contrast.** A counter CSR (`cycle`) was tested alongside; it too does not
  suppress, so the non-suppression is not specific to FP CSRs.
- **Scope / uncertainty.** Measured on target `alpha` only. The effect of a CSR read is
  all-or-nothing here (60/60 vs the baseline 60/60, with the control pinned at 0/60), so the
  verdicts are unambiguous for these CSRs under this gadget; I did not test every CSR, only
  the three required FP CSRs plus one counter CSR.
