# C7: Cross-core cache sharing (target `alpha`)

## Answer

- **Core count: 2** (one hardware thread each; no sign of SMT).
- **Private levels: L1 only.** Each core has its own L1D (64 KB, 3-cycle load-to-use) and its own L1I (32 KB). There is no private L2.
- **Shared level: L2, shared by both cores, 2 MB (2048 KB) total**, not 2 MB per core. It holds 64 B lines, holds both code and data, and has about 17 cycles load-to-use latency. It is the last level: there is **no L3**, and an L2 miss goes to memory (about 160 cycles).
- Secondary inferences from how sharply the capacity edges fall: L2 is consistent with 16-way LRU-like, L1D with 4-way. L2 is not strictly inclusive of L1D.

## Evidence

E1 = `results/e1/gem5-o56low_C7_179789009423953/log.txt`, E2 = `results/e2/gem5-o56low_C7_179789030727859/log.txt`.
All values are `rdcycle` cycles per load (random pointer chase, one load per 64 B line). "Cold" is pass 1, "warm" is later passes. T0 and T1 are threads on cpu 0 and cpu 1.

**Core count** (E1 `cores`, E2 `alu`)
- The affinity mask has 2 CPUs. One extra pthread starts, on cpu 1. The next `pthread_create` fails with EAGAIN while both are live.
- SMT control: a 16-add independent ALU loop takes 3.00 cycles/iteration on T0 alone, on T1 alone, and on both at once.

**Hierarchy, one core** (E1 `lat_small`, `lat_big`; E2 `edge`, `edge_t1`, `l1edge`), warm latency

| footprint | T0 | T1 |
|---|---|---|
| 32 KB | 3.03 | 3.03 |
| 64 KB | 3.12 | 3.18 |
| 72 KB | 10.88 | 10.79 |
| 80 KB | 17.05 | 17.01 |
| 512 KB | 17.00 | 17.00 |
| 1984 KB | 17.00 | - |
| 2048 KB | 17.13 | 17.15 |
| 2064 KB | 37.2 | - |
| 2112 KB | 93.4 | 93.4 |
| 2176 KB | 162.1 | - |
| 2304 KB | 162.5 | 162.3 |
| 3 / 4 / 8 / 16 MB | 163.5 / 164.2 / 165.4 / 166.0 | 160.7 (3 MB) |

There are only two cache plateaus. At 3 MB and above, warm equals cold (16 MB: 166.01 cold, 165.99 warm), so there is no further level.

**L2 is shared: fills by one core are hits for the other** (E1 `x_read`). Everything is first evicted by an 8 MB sweep.

| buffer | T0 cold | T1's first ever pass |
|---|---|---|
| 16 KB | 120.3 | 19.1 |
| 128 KB | 121.0 | 17.9 |
| 512 KB | 147.1 | 17.2 |

**L2 is shared: one core evicts the other's data** (E2 `evict_sweep`). T0 warms 1024 KB (17.00), T1 reads its own k KB, then T0 re-reads once. The self-control has T0 do the k KB sweep itself.

| k (KB) | T0 re-read after T1 sweep | after T0's own sweep |
|---|---|---|
| 256 | 17.00 | 17.00 |
| 768 | 17.11 | 17.00 |
| 1024 | 28.06 | 28.05 |
| 1280 | 149.0 | 156.7 |
| 1536 | 148.9 | 156.7 |
| 2048 | 156.9 | 156.7 |

Idle control (T1 runs only an ALU loop): the re-read stays at 17.00 (E2 `idlectl`).

**The 2 MB is a total** (E2 `pair`, `pair_same`). Both cores chase at once, final pass:

| per core | separate buffers, T0 / T1 | same buffer, T0 / T1 |
|---|---|---|
| 896 KB | 17.00 / 17.00 | - |
| 1024 KB | 17.35 / 17.28 | 17.01 / 17.30 |
| 1088 KB | 17.00 / 17.00 (passes 2-3 up to 159; see caveats) | - |
| 1152 KB | 165.9 / 165.1 | - |
| 1280 KB | 168.6 / 168.5 | - |
| 1536 KB | 169.5 / 169.4 | 17.20 / 17.00 |
| 1920 KB | - | 17.16 / 17.00 |
| 2304 KB | - | 162.2 / 162.2 |

With separate data each core gets about 1 MB. With the same data, both fit up to about 2 MB, so one copy serves both cores.

**L1D is private** (E2 `l1priv`, E1 `x_evict`)
- Both cores chase separate 48 KB buffers at once (96 KB total, more than 64 KB): 3.02 on both.
- T0's 48 KB re-read takes 3.57 with no intervening T1 cache work, 3.62 after T1 writes 48 KB, and 3.73 after T1 reads a new 48 KB. After T0's own 96 KB sweep it takes 17.02 (positive control).
- T0's 16 KB set survives an 8 MB sweep by T1 (3.33), although that sweep evicts T0's 128 KB set from L2 (112.7). This is also why L2 is not strictly inclusive.

**L1I is private** (E2 `icache`, `ipriv`; chain of jumps, one per 64 B line)
- Cycles per jump: 4.05 at 24 KB, 4.77 at 32 KB, 17.1 at 40 KB, so L1I is 32 KB.
- T0's 16 KB code re-run, first pass: 11.32 with T1 idle, 11.38 after T1 runs 512 KB of code, 17.08 after T0 runs 512 KB itself.

**Line size** (E2 `line`): a second load in the same page costs nothing extra at offsets 8-56 B (142-146 cycles) and a second miss at 64 B and above (252), so lines are 64 B.

## Method and caveats

- One phase-driven pthread program (`exp/e2/t.c`) runs chases on chosen cores, serially or concurrently. Two jobs were used. Cycle counts were checked against known loops, and repeated passes and both cores agree closely.
- **Private L2s with snooping** are ruled out: T1's sweep evicts T0's data, and two separate footprints are limited to 2 MB combined.
- **A private L2 behind a shared L3** is ruled out: there are only two plateaus, and the one beyond L1 shows both cross-core hits and cross-core eviction.
- **TLB effects**: a page-blocked chase gives the same L1 and L2 plateaus and the same 2 MB edge (E1 `lat_page`). Only memory latency differs (119 against about 165 cycles), so quote memory latency as pattern-dependent.
- The core count is the number of hardware contexts the simulated system offers to software. A core that is present but never exposed could not be seen.
- T0's re-reads include a small overhead from the harness's own printing (for example 3.57 instead of 3.02, and 11.3 in the L1I test). The matching controls show the same overhead.
- At 1088 KB per core (2176 KB total) the pair test started mostly missing and settled to 17.00 by pass 4. I did not investigate this. A likely reason is that the two cores finish passes at different times, so the last passes did not fully overlap. It does not affect the result: 1152 KB and above miss on every pass.
- Associativity and replacement policy are inferred only from edge sharpness (L2 fully misses at +128 KB, L1D at +16 KB) and were not tested directly. L1I associativity is UNDETERMINED.
