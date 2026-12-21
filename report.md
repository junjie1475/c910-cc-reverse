# C2 — Cache-maintenance operations and cache timing channels (target: alpha)

## Answer

**Timers (all usable from user mode):** `rdcycle` counts 1 per core cycle and has a 30-cycle back-to-back delta. `rdinstret` is exact. `rdtime` ticks once every ~200 cycles (too coarse for single-access timing). `clock_gettime(CLOCK_MONOTONIC)` returns simulated ns (0.5 ns/cycle, i.e. a 2 GHz clock) at ~23 ns per call, which is still fine enough for Flush+Reload.

**Cache-maintenance instructions that work in user mode:**
- `cbo.flush` (Zicbom): works on heap, .rodata and .text. It writes dirty data back and removes the line. A reload then costs 78–162 cycles, against 24–28 for an L1 hit.
- `cbo.clean`: works. It writes dirty data back (the data survives a later `cbo.inval`) and keeps the line cached, so a reload is still an L1 hit.
- `cbo.inval`: works in user mode **and really discards dirty data**. After it, the line goes back to its older memory value. It also works on read-only data and code. This is a data-loss/integrity hazard: a pointer chain I had just written became garbage, and the program crashed with a page fault at 0x0101010101010101. It is not just a flush.
- `cbo.zero` (Zicboz): works. It zeroes the aligned 64-byte block (block size = 64 B) and leaves the line cached. It also succeeds on .rodata, because SE mode does not enforce page write permission (an ordinary store to .rodata also succeeds).
- `prefetch.r` / `prefetch.w` (Zicbop, ORI hints): run and really prefetch. A flushed line reloads as an L1 hit (24 cycles) after a prefetch, against 78 cycles without one.
- `fence`, `fence.i`: execute. `fence.i` does not write back or flush the D-cache.

**Ones that trap or misbehave:**
- `th.dcache.civa` and `th.dcache.call` (T-Head custom): unknown instruction. The simulator panics and the process is killed.
- `sfence.vma`: illegal in user mode, which also panics the simulator.
- `cbo.inval`: misbehaves in the sense above (allowed in user mode, destructive).

**Flush+Reload: WORKS.**
- Same thread: hit 24–28 cycles vs. flushed 78/133/162 cycles (rare outliers up to ~880). The two distributions never overlap (thousands of trials).
- Across threads on the 2 online cores: reload 40 cycles when the victim touched the line vs. 80 when it did not. 0 bit errors out of 1984 bits.
- Also works with `clock_gettime`: 30 ns vs. 85 ns.
- Also works on .text and .rodata lines.

**Other channels:**
- **Prime+Probe, L1D, same core: WORKS.** It needs 4 lines spaced 16 KiB apart (the L1D looks 4-way with a 16 KiB set-index span). Probe takes 142 cycles if the victim used the same set, vs. 38 cycles for another set or no access. 1/900 trials misclassified.
- **Evict+Reload: WORKS.**
  - L1, same core: 4–16 congruent lines give a reload of 38 (L2) vs. 24.
  - Cross-core: a ≥2 MiB sweep plus the victim touching the line gives 40 cycles; victim idle gives 133–135.
  - Caveat: one variant (c2d, repeated in c2f) did not evict, even single-threaded. That is unexplained.
- **Flush+Flush: NOT USABLE on clean lines.** `cbo.flush` takes the same time on a cached-clean and an uncached line (56 cycles including ~20 cycles of timer overhead). A dirty line costs only +5 cycles.
- **`cbo.zero` timing:** reveals presence: 24 cycles if the line is cached vs. 56 if not. But it destroys the data, so it is only a curiosity.
- **Cross-core Prime+Probe on L2: UNDETERMINED.** It was not demonstrated: either no signal, or noise at chance level.

## Evidence

All numbers are cycles from `rdcycle` (each measured load is fenced on both sides), unless marked otherwise. Results are in `results/<exp>/<tag>/log.txt`.

### Timers (c2a, `results/c2a/gem5_C2_179787854926352`)
| timer | back-to-back delta | 100k-iteration 1-cycle loop |
|---|---|---|
| rdcycle | 30 | 100046 (1.000/iter) |
| rdtime | 0 | 501 (1 tick ≈ 200 cycles) |
| rdinstret | 26 | 300028 (3 insns/iter, exact) |
| clock_gettime | 23–25 ns | 50033 ns (0.5 ns/iter) |

### Instruction tests (c2a, c2b sem, c2c ro)
| instruction | result |
|---|---|
| cbo.flush | runs. Dirty value kept (written back). Reload 137 (c2a) / 133 (c2b) vs. hit 28 / 24 |
| cbo.clean | runs. Reload stays 24–28. Dirty 0x22 survives a later cbo.inval, so it was written back |
| cbo.inval | runs. Dirty 0x22 → 0x11 (old memory value). Exactly one 64 B block affected. Pointer chase crashed (c2a fr_c_inval) |
| cbo.zero | zeroes exactly the aligned 64 B block containing p+8. A load right after it is a 24-cycle hit |
| prefetch.r/.w | flush, prefetch, wait 2000, reload = 24. Control without prefetch = 78 |
| fence.i | runs. Dirty data then lost by cbo.inval (so no write-back) |
| th.dcache.civa / th.dcache.call | `panic: Unknown instruction` (gem5_rc=134) |
| sfence.vma | `panic: Illegal instruction ... sfence in user mode` |
| cbo.flush/clean/inval/zero on .rodata, cbo.flush/inval on .text | all execute. Flush/inval reload 133–134. The function still runs correctly afterwards |

### Latency hierarchy (c2b lat, TLB kept warm)
| eviction sweep size | target reload |
|---|---|
| 0–32 KiB | 24 |
| 48 KiB–1 MiB | 38 (L2) |
| 2–32 MiB | 133 (memory) |

Reload latency after the different operations:

| operation | reload latency |
|---|---|
| cbo.flush of a clean line | 133 (sometimes 162) |
| dirty line + cbo.flush | 78 |
| clean line + cbo.inval | 78 |

c2c `delay` controls (40 trials per delay value; delays 0–10000 cycles):
- **A** (clean line, cbo.flush, reload): 133 at every delay.
- **B** (dirty line, flush): 78.
- **C** (clean flush followed by an unrelated memory miss): 78.
- **D** (reflush of an already-uncached line): 78.
- **E** (inval): 78.

So the 78-vs-133 split depends on the preceding memory-side activity, not on elapsed time. Its cause is UNDETERMINED, but every variant is ≥3x the hit latency.

### Flush+Flush (c2b ff, 100 trials each, timer overhead 20)
| op | cached-clean | cached-dirty | uncached |
|---|---|---|---|
| cbo.flush | 56 | 61 | 56 |
| cbo.clean | 56 | 61 | 56 |
| cbo.inval | 56 | 56 | 56 |
| cbo.zero | 24 | 24 | 56 |

### Cross-thread Flush+Reload (c2c xt0/xt1; c2e share)
| condition | reload |
|---|---|
| victim touched (secret bit 1), n=899 | 40 (min = max) |
| victim idle (bit 0), n=1085 | 80 (min = max) |
| 0/1984 bit errors after 64 warm-up rounds; xt1 control (victim never touches) | 80 for all 1984 rounds |
| c2e: victim touched then evicted its own L1 | 38–40 (consistent with a shared L2) |
| c2e: victim touched then swept 4 MiB | 162 |

`sysconf(_SC_NPROCESSORS_ONLN)` = 2 and `_SC_NPROCESSORS_CONF` = 8.

c2b (first attempt, no warm-up) had 11/512 bit errors, all in the first ~24 rounds.

### L1 geometry and Prime+Probe (c2b geom/pp, c2c pp)
Pointer-chase cycles per load (×100), showing how many lines fit before misses start:

| stride | lines that fit |
|---|---|
| 1 KiB | ≥64 |
| 2 KiB | 32 |
| 4 KiB | 16 |
| 8 KiB | 8 |
| ≥16 KiB | 4 |

The L1 hit costs 3 cycles per load and a miss to L2 17 cycles per load. This fits a 4-way L1D with a 16 KiB set-index span (64 KiB if indexed linearly). The L2 looks 16-way with a 128 KiB span (strides of 128/256 KiB fit 16 lines). That fits the 2 MiB eviction threshold.

Prime+Probe (300 trials each):

| configuration | same-set victim | other-set victim | no victim | misclassified |
|---|---|---|---|---|
| W=4, stride 16K | 142 | 38 | 38 | 1/900 |
| W=4, stride 16K, other set at 0x2400 | 142 | 38 | 38 | 1/900 |
| W=16, stride 4K | 127–130 | 71–74 | 71–74 | 0/900 |
| W=3 (too few) | 37 | 37 | 37 | no signal |
| W=5 (self-evicting) | 108 | 176 | 176 | inverted |

### Evict+Reload
- c2b, same core: W=16 congruent lines at 4K stride give a reload of 38 vs. 24 for non-congruent lines.
- c2e, cross-thread (15 trials per row):

| condition | reload |
|---|---|
| victim had X, attacker swept 4 MiB, victim idle | 135 |
| X was never in the victim, attacker swept, idle | median 135 (some 40s) |
| victim swept its own caches, attacker swept, victim touched | 40 |
| same, victim idle | 133 |

- c2d `er4M`/`er256K` and c2f `er4M_rep` (a different program layout): reload was always 30, and also 30 single-threaded after join ("sweep then reload" = 30 vs. own L1 hit 24). So in that binary the sweep failed to evict the target, even without a second thread. I do not count this as evidence against E+R, but it is unexplained.

### Cross-core Prime+Probe on L2 (c2d, c2f)
| configuration | result |
|---|---|
| W=16, stride 128K, victim not self-evicting | probe 311 / 295 in both cases (no signal; victim's line stays in its L1) |
| victim self-evicting its L1 | accessed median 887 vs. idle 849, wide overlap, 276/592 errors (chance level) |
| control: offset 0x40 | 295 both |
| W=15 | 773 vs. 638, 179/592 errors |

The victim's self-eviction accesses themselves disturb the attacker's set, so this test is inconclusive.

## Method and caveats

**Jobs.** Six jobs: c2a (timers, instruction legality, first F+R), c2b (latency hierarchy, semantics, Flush+Flush, geometry, P+P, cross-thread F+R), c2c (delay controls, proper P+P congruence, repeated cross-thread F+R with warm-up and a never-touch control, CMOs on .rodata/.text), c2d (cross-core E+R and L2 P+P), c2e (shared-L2 and E+R controls), c2f (reproducing the c2d E+R oddity, L2 P+P with victim self-eviction).

**How each instruction was tested.** Each instruction ran in its own simulation, because a trap kills the whole SE process (gem5 panics on illegal or unknown instructions). The CMOs are encoded with `.insn i 0x0F, 2, x0, rs1, funct12` (inval=0, clean=1, flush=2, zero=4); I checked the encodings with objdump.

**Measurement.** Latencies are medians over 15–300 trials, with min, p10, p90 and max reported. gem5 runs are deterministic, so the distributions are very tight. Controls:
- flushing a different line, to cancel the cost of the instruction itself;
- no-op runs;
- TLB warming by touching another line in the same page;
- a victim that never touches the line;
- same-set vs. other-set victims;
- under- and over-sized eviction sets.

**What remains uncertain:**
1. Why a reload after flushing a clean line costs 133 in some sequences and 78 in others (probably DRAM-controller or memory-side state; not settled).
2. Whether the 40-cycle cross-core hit comes from a shared L2 or from a cache-to-cache transfer. It matches the single-core L2 latency of 38, and a victim that evicted its own L1 still gives 38–40, which favours a shared L2. L2 inclusivity is not settled.
3. Cross-core Prime+Probe on the L2: not demonstrated, so UNDETERMINED.
4. The c2d/c2f Evict+Reload variant failed for an unexplained reason. The c2e variant with explicit controls works.

**Interpretation limits.** Cache geometry is inferred from virtual addresses; SE-mode physical mapping looked contiguous enough for congruence to hold within an allocation. Nothing here was taken from gem5 defaults or source; every claim comes from these measurements.
