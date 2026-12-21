# C7 — Cross-core cache sharing (target: alpha)

## Answer

- **Core count: 2.** `sysconf(_SC_NPROCESSORS_ONLN)` = 2 and `sched_getaffinity` gives 2 CPUs. Exactly one extra pthread can be created; the second `pthread_create` fails with EAGAIN, because there is no free thread context. NPROCESSORS_CONF reports 8, but only 2 contexts can be used.
- **Private levels:** the **L1D** (about 64 KiB, 3 cycles) and the **L1I** (about 32 KiB) are private to each core. A thread on the other core that thrashes 8 MiB of data, or streams 256 KiB of code, does not change L1 hit timing at all.
- **Shared level: the L2 (second level, last level), shared by both cores, size 2 MiB** (2048 KiB fits and 2112 KiB does not). Its load-to-use latency is about 17 cycles (8.5 ns at 2 GHz), against about 165 cycles (about 82 ns) for DRAM. Two threads on different cores both hit in L2 as long as their combined footprint is at most about 2 MiB. Above that, one of them falls to DRAM latency. A single thread chasing the same two buffers crosses over at the same total. No further cache level appears between 2 MiB and 16 MiB.
- **Clock:** 2 GHz (`rdcycle`/`clock_gettime` = 2.000; both report simulated time). `rdtime` ticks at 10 MHz.
- **UNDETERMINED:** associativity of any level; whether a cache exists beyond 16 MiB (not tested); exact L1D capacity (between 60 and 64 KiB, see caveats); line size (64 B was assumed, not measured).

## Evidence

All runs use target alpha. Pointer chasing uses a random cyclic permutation over 64 B lines, with 2–4 warm-up passes and at least 100k–200k timed dependent loads.

### Cores and timers (results/g1/gem5_C7_179787556624898, runs probe, thr1..thr15)
| test | result |
|---|---|
| nproc_onln / conf | 2 / 8 |
| sched_getaffinity count | 2 |
| pthread_create of K = 1, 2, 3, 4, 7, 8, 15 extra threads | 1 succeeds every time; the 2nd fails with errno 11 (EAGAIN) |
| main spin alone vs main + 1 thread spinning | 450 us vs 457 us (they ran in parallel) |
| rdcycle / clock_gettime ns | 2.0000 |

### Single-thread latency sweep (g1 sweep_cyc / sweep_ns; fine sweeps in results/g2/gem5_C7_179787616813378 fineL1 / fineL2), in cycles
| footprint | lat (cyc) |
|---|---|
| 4–60 KiB | 3.00 |
| 64 KiB | 7.4 (in g1 inter runs, with a different heap layout: 3.0) |
| 68 / 80 KiB | 11.3 / 14.2 |
| 96 KiB – 1920 KiB | 17.00 |
| 2048 KiB | 17.01 |
| 2112 KiB | 93.3 (partial) |
| 2176 KiB | 162.3 |
| 3–16 MiB | 163.6 – 166.4 (flat: no third level) |

This shows two cache levels, with a sharp cliff for the second level at 2048→2112 KiB. The g1 and g2 jobs used different seeds and layouts and give the same result.

### Cross-core interference (main on core 0, helper thread on core 1; latencies in ns, L2 hit = 8.5, DRAM about 82)
g1 inter_* runs: the helper is idle, chases 16 KiB (L1-only control), or chases 8 MiB:
| main footprint | helper idle | helper 16 KiB | helper 8 MiB |
|---|---|---|---|
| 16 KiB (L1) | 1.50 | 1.50 | 1.50 |
| 64 KiB (L1) | 1.50 | 1.50 | 1.50 |
| 256 KiB – 1 MiB | 8.50 | 8.50 | 8.52 |
| 2048 KiB | 8.55 | 8.54 | **85.50** |
| 4096 KiB | 82.27 | 82.26 | 85.77 |

g2 pair_h* runs. Both threads chase their own L2-sized buffers at the same time; each cell is main / helper latency:
| helper \ main | 256 KiB | 512 KiB | 1024 KiB |
|---|---|---|---|
| 512 | 10.0 / 10.0 | 8.5 / 8.5 | 8.5 / 8.5 |
| 768 | 10.0 / 10.0 | 8.5 / 8.5 | 8.5 / 8.5 (sum 1792) |
| 896 | 8.5 / 8.5 | 8.5 / 8.5 | 8.5 / 8.5 (sum 1920) |
| 1024 | 10.0 / 10.0 | 10.0 / 10.0 | 8.7 / **12.2** (sum 2048, edge) |
| 1152 | 10.0 / 10.0 | 8.5 / 8.5 | 8.5 / **80.2** (sum 2176) |
| 1280 | 10.0 / 10.0 | 9.9 / 9.9 | 8.5 / **80.2** |
| 1536 | 10.0 / 10.0 | 8.6 / **27.4** (sum 2048, edge) | 8.5 / **81.2** |
| 1792 | 8.6 / **15.8** (sum 2048, edge) | 8.5 / **82.2** | 8.5 / **82.2** |
| 2048 | 8.5 / **81.2** | 8.5 / **82.2** | 8.5 / **82.2** |
| 8192 | 8.5 / 83.2 | 8.5 / 84.3 | 8.5 / 84.3 |

Every pair whose combined footprint is at most 1920 KiB hits in L2 on both cores. Every pair whose sum is above 2048 KiB pushes one thread to DRAM. Pairs that sum to exactly 2048 KiB are partial. On their own, a 1152–2048 KiB buffer hits in L2 (single-thread sweep), so the misses come from the other core's data.

### Same-core control: one thread interleaving two chains (g2 mix_*; ns per step)
| S + H (KiB) | sum | ns/step |
|---|---|---|
| 1024 + 0 | 1024 | 8.50 |
| 1024 + 768 | 1792 | 8.50 |
| 1024 + 960 | 1984 | 8.50 |
| 1024 + 1152 | 2176 | 80.9 |
| 1024 + 1536 | 2560 | 82.0 |
| 512 + 1280 | 1792 | 8.50 |
| 512 + 1664 | 2176 | 80.4 |

The same-core threshold (between 1984 and 2176 KiB) matches the cross-core threshold. The other core's lines therefore occupy the same 2 MiB.

### L1I privacy (results/g3/gem5_C7_179787658179; straight-line code blocks of independent addi, ns per KiB of code executed)
| main code size | no thread | helper idle | helper runs 16 KiB code | helper runs 256 KiB code |
|---|---|---|---|---|
| 8–24 KiB | 21.37 | 21.37 | 21.37 | 21.37 |
| 32 KiB | 21.54 | 21.53 | 21.53 | 21.53 |
| 48–128 KiB | 120.1–120.3 | same | same | same |

The L1I holds about 32 KiB, and code streamed from the other core does not evict main's 32 KiB of code, so the L1I is private.

## Method and caveats

- **Timers:** `clock_gettime` and `rdcycle` both advance with simulated time at an exact 2:1 ratio. Every latency table agrees under both (g1 sweep_cyc vs sweep_ns).
- **Core count:** gem5 SE gives each thread its own hardware context. The 2nd extra `pthread_create` fails, and onln/affinity both report 2, so there are 2 cores. CONF = 8 is only the reported sysconf value. The fact that main and the helper made progress at the same time (helper iteration counts during main's timed windows, parallel spin timing) confirms they really ran on separate cores.
- **Shared, not private, L2:** with a private L2, nothing on core 1 could evict core 0's 1–2 MiB working set. Instead, core 0's 2 MiB set drops to DRAM latency (8.5 → 85.5 ns) only when core 1 is touching more than 2 MiB. Core 1 chasing 16 KiB (the L1-only control) or idling has no effect.
- **Bandwidth contention ruled out:** a helper streaming 8 MiB from DRAM leaves main's 256 KiB – 1 MiB L2 hits at 8.52 ns (vs 8.50). The thread that loses sits at the full DRAM latency, not at a moderately raised one, so this is capacity eviction.
- **Small effects:** concurrent L2 hits from both cores sometimes cost 10.0 ns instead of 8.5. This looks like contention on a shared L2 port or bus, and agrees with the L2 being shared. In over-subscribed pairs, which thread loses depends on access-rate and LRU dynamics; usually it is the helper.
- **Private L1D:** L1 hits stay at 3 cycles while the other core thrashes 8 MiB. Because L1 hits are unaffected, any inclusion back-invalidation from L2 victims is also absent or irrelevant at these sizes.
- **L1D size:** 60 KiB fully hits. 64 KiB fully hits in one heap layout (g1 inter) and only partly in another (sweep). The degradation from 64 to 96 KiB is gradual, which fits a 64 KiB L1D whose capacity is partly used by stack and other data, and/or non-LRU replacement. Associativity was not measured.
- **Second-level replacement:** the cliff at 2048→2112→2176 KiB is very sharp (17 → 93 → 162 cycles), which fits a 2 MiB cache with LRU-like replacement.
- **Not covered:** caches beyond a 16 MiB footprint, the TLB (memory latency rises slowly from 163.6 to 166.4 cycles over 3–16 MiB, probably from TLB/page-walk effects), and line size.

Jobs used: 3 (g1, g2, g3).
