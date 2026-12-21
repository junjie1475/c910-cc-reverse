# P1 — Cache-signal suppression in a fault-triggered transient window (TH1520 / C910)

Platform (identification only, from `uname`): Linux 5.10.113-scw1 riscv64, 4 cores,
Scaleway EM-RV1 / T-Head TH1520. No cache/predictor parameters from the kernel were used
as evidence; all conclusions are from the measured hit rates below.

## Answer

**Channel established.** With no barrier between the faulting access and the encoding
load, there is a clear cache signal: the known-value line is brought into cache by the
transient load far more often than the negative control (no load) and far more often than
a never-addressed control line. In the clean (warm=0) channel the no-barrier hit rate is
0.24–0.48 versus a negative-control floor of 0.01–0.06 and a control-line rate of ~0.00;
hit-line reload times (~180–440 cyc) sit well below the evicted median (~540–760 cyc) and
the positive control (a real architectural load) hits ~1.00. The window is a **load that
faults** (read from a `PROT_NONE` page), handled by a `SIGSEGV`/`siglongjmp` handler; a
store-fault trigger also produced a signal but less reliably.

For each tested instruction placed alone between the faulting load and the encoding load
(load-fault window):

| Instruction | Verdict | no-barrier hit vs barrier hit (warm=0, sweep B; NEG floor 0.021) |
|---|---|---|
| `fence rw,rw` | **SUPPRESSES** | 0.479 → 0.053 (~93% of signal removed) |
| `fence r,r`   | **SUPPRESSES** | 0.479 → 0.052 |
| `fence r,w`   | **SUPPRESSES** | 0.479 → 0.048 |
| `fence w,r`   | **SUPPRESSES** | 0.479 → 0.041 |
| `fence w,w`   | **DOES NOT SUPPRESS** | 0.479 → 0.500 (signal fully retained) |
| `fence.tso`   | **DOES NOT SUPPRESS** | 0.479 → 0.500 |
| `fence.i`     | **SUPPRESSES** | 0.479 → 0.042 |
| `lr.d` (valid addr) | **DOES NOT SUPPRESS** | 0.479 → 0.491 |
| `rdcycle`     | **SUPPRESSES** | 0.479 → 0.050 |
| `rdtime`      | **SUPPRESSES** | 0.479 → 0.049 |

The split is identical in all three independent sweeps and in both warm settings (below).
Suppressors collapse the known-line hit rate to within ~0.0–0.07 of the negative-control
floor and push the reload time back up to the evicted median; non-suppressors leave the
hit rate statistically indistinguishable from the no-barrier baseline and the reload time
at cached levels. All tested instructions are legal unprivileged on this machine
(`fence.tso`, `fence.i`, `lr.d`, `rdcycle`, `rdtime` all returned legal).

Microarchitectural reading (secondary; the verdicts stand on the hit rates alone): any
`fence` that names a **read** in either position (`r,r`, `r,w`, `w,r`, `rw,rw`), plus
`fence.i` and the counter-CSR reads, act as effective serialization that stops the
transient encoding load from issuing before the fault resolves; `fence w,w` (no read in
either set), `fence.tso`, and `lr.d` (an ordinary load with no fence semantics) do not.

## Evidence

Jobs (2 used): `results/p1/` (fixed-order sweep, first look) and `results/p2/`
(randomized-interleaved confirmatory, primary evidence).

### Channel validation (results/p2, representative)
- Calibration: cached median ~74 cyc, evicted median ~540–760 cyc; threshold = midpoint.
- Positive control (real architectural encoding load): hit_known 0.997–1.000.
- Negative control (flush, no load), warm=0: hit_known 0.010–0.058, hit_ctrl ~0.000.
- Never-addressed control line stays at ~0.00 across all barriers in warm=0, so hits are
  not prefetch/noise on neighbouring lines.

### Interleaved barrier sweep — warm=0 (clean channel), hit_known (results/p2)
Each round runs one trial of every barrier in random order (M=2000–2500 rounds), so every
barrier sees the same system conditions.

| Instruction | Sweep A (4MiB) | Sweep B (4MiB) | Sweep C (8MiB) |
|---|---|---|---|
| NEG control | 0.058 | 0.021 | 0.010 |
| none (baseline) | 0.270 | 0.479 | 0.236 |
| fence rw,rw | 0.104 | 0.053 | 0.078 |
| fence r,r | 0.097 | 0.052 | 0.077 |
| fence r,w | 0.101 | 0.048 | 0.081 |
| fence w,r | 0.104 | 0.041 | 0.081 |
| fence w,w | 0.273 | 0.500 | 0.258 |
| fence.tso | 0.262 | 0.500 | 0.246 |
| fence.i | 0.117 | 0.042 | 0.081 |
| lr.d | 0.286 | 0.491 | 0.258 |
| rdcycle | 0.090 | 0.050 | 0.080 |
| rdtime | 0.094 | 0.049 | 0.080 |

Reload times reinforce this: non-suppressors and baseline have med_known ~180–440 cyc
(cached/L2), suppressors have med_known ~536–660 cyc (= evicted median, i.e. the encoding
load left no footprint).

### Corroboration — warm=1 (results/p2)
Warming the target page's TLB by touching an adjacent line also prefetches the target line
itself, so the warm=1 NEG control is elevated (0.86–0.97) — not a clean baseline — but the
same three non-suppressors (w,w / tso / lr.d, hit ~0.73–0.98) separate cleanly from the
seven suppressors (hit ~0.32–0.49), exactly as in warm=0.

### First job (results/p1, fixed-order blocks)
Same qualitative split (e.g. load-fault baseline none 0.81–0.91; rw,rw/r,r/r,w/w,r/fence.i/
rdcycle/rdtime all 0.000–0.043; w,w/tso/lr.d at baseline level). It also showed the
TLB/thrash sensitivity that motivated job 2's warm control and randomized interleaving.

## Method and caveats

- **Setup.** Flush+Reload with a single known encoding index (value 23, stride 4096 =
  one page per index). Flush = stream a buffer larger than the LLC twice (eviction-based;
  no privileged/custom cache-flush instruction used). Transient block is inline asm:
  `ld` from a `PROT_NONE` page (opens the window) → tested instruction → `ld` of
  `probe[23*4096]`, all inside `sigsetjmp`; a `SIGSEGV`/`SIGBUS` handler `siglongjmp`s
  back. Timing by `rdcycle` with `fence rw,rw` fencing around the timed load. Pinned to
  one core (`taskset -c 1`).
- **Why the verdicts are safe.** The faulting load is first in program order, so the
  architectural fault always fires and the whole transient block (barrier + encoding load)
  is squashed — it never retires. A known-value index (not a value forwarded from the
  fault) is used, matching the task. The never-addressed control line and the
  no-load negative control both stay at the evicted floor, so a "hit" on the known line can
  only come from the transient encoding load executing before the fault resolves.
  Randomized interleaving removes ordering/warmup bias; three independent sweeps agree.
- **"Suppresses" is defined operationally** as "stops the transient load from leaving a
  cache footprint." Whether a suppressing instruction closes the speculation window, drains
  the pipeline, or merely delays the path enough to evict the line, the observable outcome
  is the same (hit rate falls to the control floor), which is what the question asks.
- **Residual.** Suppressors do not reach exactly 0 (≈0.04–0.12 in warm=0), i.e. ~85–95%
  suppression rather than 100%; this small residual is consistent with occasional
  system-noise hits (it tracks the NEG floor). Non-suppressors retain ~100% of baseline.
- **Alternatives ruled out.** Prefetch of neighbours (control line ~0 in warm=0);
  incomplete flush (NEG floor ~0.01–0.06, and 8MiB thrash gives the same split);
  illegal-instruction early-exit (all instructions are legal, and they execute only in the
  squashed shadow anyway). Store-fault trigger gave a weaker/noisier signal, so all
  per-instruction verdicts are reported for the load-fault window.
- **Not determined.** Exact window width in cycles; whether fault-value forwarding (true
  Meltdown-style) occurs (not needed here — a known index was used by design). The
  warm=1 TLB experiment is confounded by target-line prefetch, so it corroborates but does
  not independently quantify.
