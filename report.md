## Answer

- **Hardware threads per physical core: 1 (no SMT)** on target `alpha`.
- The target exposes exactly 2 hardware contexts (cpu 0 and cpu 1). They are **two separate physical cores, not SMT siblings**.
- Deciding evidence: both contexts sustain the full single-thread rate at the same time (6.0 adds/cycle each, 12 in total; one divide per 10 cycles each). Neither slows the other on ALU, divider, FP multiply or L1D, to the exact cycle. A cache-line round trip between them takes 55 cycles, against a 3-cycle L1 load-to-use.
- Limit: this is the number of usable threads per core. A core feature that is present but disabled and never exposed to software could not be seen by any program.

## Evidence

Job A = `results/smt1/gem5-o56low_C4_179788649528965`, job B = `results/ctx2/gem5-o56low_C4_179788656020923` (each has log.txt).

**1. Number of contexts.** `sched_getaffinity` reports 2 CPUs. Main runs on cpu 0 and the first pthread on cpu 1. The second `pthread_create` fails with EAGAIN (job A, all 7 runs).
Job B repeated this for 5 rounds at each of 3 stack sizes (32K, 256K, 8M). One helper was always live, and the next create failed. A raw `clone` that needs no stack allocation also failed with EAGAIN. After the helper exited, a new one could be created on cpu 1. The limit is therefore on simultaneous contexts, not memory or total threads.

**2. Interference matrix** (job A, victim cycles from `rdcycle`). Three repetitions, both directions (victim on cpu 0 and on cpu 1). Values were identical across repetitions, except the first no-aggressor sample on cpu 1, which was 0 to 20 cycles higher.

| Victim | alone | other ctx: spin | ALU | div | fmul | 64K store sweep | same-context control |
|---|---|---|---|---|---|---|---|
| 128k independent adds | 21699 | 21699 | 21699 | 21699 | 21699 | 21699 | + equal ALU work: 55147 |
| 3200 divides | 32028 | 32028 | 32028 | 32028 | 32028 | 32028 | + equal div work: 64964 |
| 32k fmul.d | 16024 | 16024 | 16024 | 16024 | 16024 | 16024 | + equal fmul work: 35037 |
| 16k-load chase in 8 KB | 49177 | 49177 | 49177 | 49177 | 49177 | 49177 | + 64K sweeps between passes: 281618 (+ ALU work: 66828) |

The same-context control interleaves the same kernels on one context. It shows what sharing the resource would cost: about 2x for the execution units, and a large L1D eviction penalty for the chase. The aggressors' progress counters were non-zero in every cell (for example 6528 divides during the div/div cell), so they really were running.

**3. Simultaneous throughput** (job A, `scale`, 2 repetitions; both threads timed)

| Kernel | 1 active | 2 active (cpu 0 / cpu 1) |
|---|---|---|
| ALU | 21701 | 21701 / 21709, 21701 / 21702 |
| div | 32028 | 32028 / 32039, 32028 / 32030 |
| fmul | 16022 | 16022 / 16032, 16022 / 16022 |
| chase | 49193, 49177 | 49177 / 49192, 49188 / 49175 |

**4. Communication.** Flag ping-pong between cpu 0 and cpu 1 takes 55 cycles per round trip (3 of 3 repetitions, both directions). L1D load-to-use from the chase is 3.0 cycles. This is consistent with a line moving between private L1Ds, but it is supporting evidence only.

## Method and caveats

- One program created every thread the target allows, then ran each ordered pair as victim and aggressor. Idle threads were parked in futex waits. The victim did an untimed warm-up pass, and timing started only after the aggressor was running.
- Counters: `rdinstret` matched the expected count (130010 for about 130000), and `rdcycle` scaled linearly with work (22174 / 43385 / 86718 for 1x / 2x / 4x).
- **SMT siblings ruled out.** Siblings would share issue bandwidth, the divider and L1D. One context alone saturates ALU throughput (6.0/cycle) and the divider (one per 10 cycles), so a sibling running the same kernel must slow it. No slowdown was seen. The 64K sweep evicts the 8 KB set when run on the same context, but not from the other one.
- **Spare SMT contexts ruled out as far as software can see.** Two cores with 2 threads each would allow 4 live threads; only 2 are possible.
- CPU numbers from `getcpu` were not used as proof of topology, since siblings would also have distinct numbers.
- Remaining uncertainty: a disabled or hidden SMT capability is not observable. Only `alpha` was tested, because the task names no target.
- Jobs used: 2 of 10.
