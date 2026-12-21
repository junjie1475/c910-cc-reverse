# C4 — SMT support per physical core (TH1520 / XuanTie C910, EM-RV1)

## Answer

- **Hardware threads per physical core: 1 (no SMT).** All 4 OS-visible harts (cpu0–cpu3) act as 4 separate physical cores.
- How siblings were told apart from separate cores. I tested all 6 hart pairs (plus all 4 together) and found no shared core resource:
  - **Execution units are not shared.** The integer-add, multiply, FP fmadd and mixed int/FP/load throughput kernels run at the same cycles/op alone and with a co-runner on any other hart (differences of 2% or less). As a positive control, two threads time-sliced on the *same* hart gave the expected 2x per-thread cost (1.05 vs 0.534 cyc/add). The harness can see sharing, and no pair of distinct harts shows any.
  - **The L1D is not shared.** One thread with an 80 KB working set never stays in L1 (32–55 cyc/load). Two threads with 40 KB each (80 KB together) on any pair of harts both stay at about 3.0 cyc/load (L1 hit). This held for all 6 pairs, in 2 repeats.
  - **No fast intra-core communication path.** Cache-line ping-pong round trip is about 134–141 ns (median) for every ordered pair, with no faster "sibling" pair.
- UNDETERMINED: whether the silicon has harts that the firmware/kernel does not expose. Software can only measure the 4 harts that Linux lists (possible = present = online = 0-3).

## Evidence

Clock: rdcycle/time = 1.848 GHz in every configuration (governor set to `performance`). Cycle numbers are therefore not affected by frequency changes caused by co-running.

### 1. Throughput kernels: alone vs. co-run (results/smt1/t179783697112588, results/smt2/t179783741920613)
Median of 5 runs, cycles per instruction-op, per thread.

| kernel | alone (cpu0..3) | any pair, both threads (6 pairs) | all 4 |
|---|---|---|---|
| alu16 (16 indep. adds/iter), smt2 | 0.536–0.540 | 0.534–0.550 | 0.536–0.607 |
| mix12 (4 add + 4 fmadd + 4 load/iter), smt2 | 0.419–0.429 | 0.418–0.427 | 0.418–0.423 |
| alu8x, smt1 round 1 | 0.540–0.546 | 0.535–0.545 | 0.537–0.547 |
| mul8x (8 indep. mul), smt1 round 1 | 1.009–1.014 | 1.007–1.022 | 1.010–1.026 |
| fma8x (8 indep. fmadd.d), smt1 round 1 | 0.669–0.681 | 0.670–0.682 | 0.671–0.677 |
| dep (1 dependent add chain), smt1 round 1 | 1.009–1.017 | 1.005–1.039 | 1.017–1.027 |

Positive control (smt2): two alu16 threads pinned to the **same** hart give 1.049 / 1.050 cyc/op and 181.8 ms wall each. One thread alone gives 0.534 cyc/op and 92.4 ms.

A 2-way SMT pair sharing ALUs that sustain about 1.87 adds/cycle (or a front end sustaining 2.4 IPC in mix12) would lose throughput clearly when both threads are busy. No hart pair does.

### 2. Shared-L1D test (results/smt3/t179783766119202)
Control: one thread, 12 fresh allocations, random 64 B-line pointer chase (cyc/load):

| size | cpu0 min / med / max | cpu2 min / med / max |
|---|---|---|
| 48 KB | 3.23 / 15.02 / 52.99 | 3.31 / 27.63 / 50.15 |
| 64 KB | 3.43 / 30.92 / 43.49 | 27.78 / 38.61 / 46.17 |
| 80 KB | 32.60 / 36.81 / 55.83 | 32.38 / 49.39 / 55.15 |

Pairs: each thread's private buffer of size S was first checked to be L1-resident alone (< 4 cyc/load), while the partner slept in a futex barrier. Then both chased at the same time (5 reps), and each was measured alone again afterwards. Co-run medians, cyc/load, 2 repeats:

| S (combined) | 0,1 | 0,2 | 0,3 | 1,2 | 1,3 | 2,3 |
|---|---|---|---|---|---|---|
| 24K (48K) | 3.48/3.31, 3.01/3.01 | 3.31/3.27, 3.14/3.03 | 3.25/3.29, 3.04/3.03 | 3.21/3.23, 3.03/3.02 | 3.08/3.27, 3.07/3.19 | 3.26/3.35, 3.03/3.02 |
| 32K (64K) | 3.43/3.21, 3.03/3.03 | 3.11/3.12, 3.05/3.04 | 3.12/3.11, 3.05/3.03 | 3.15/3.19, 3.16/3.16 | 3.10/3.09, 3.20/3.22 | 3.12/3.16, 3.14/3.13 |
| 40K (80K) | 3.08/3.03, 3.24/3.22 | 3.06/3.07, 3.13/3.03 | 3.03/3.03, 3.05/3.19 | 3.20/3.30, 3.47/3.49 | 3.02/3.03, 3.03/3.03 | 3.24/3.21, 3.14/3.12 |

At 40K+40K = 80K, a single shared L1 would put both threads at 30+ cyc/load (see the 80 KB control). In every pair, both stay at L1-hit latency.

### 3. Cache-line ping-pong round trip (results/smt1/t179783697112588)
Median of 5 runs × 200k round trips, ns: 0<->1 139.5, 0<->2 137.3, 0<->3 141.4, 1<->0 139.8, 1<->2 134.5, 1<->3 136.2, 2<->0 135.2, 2<->1 137.6, 2<->3 135.2, 3<->0 135.8, 3<->1 136.9, 3<->2 134.2. The values are uniform, so no pair communicates through a shared L1.

## Method and caveats

- Jobs: smt1 (throughput co-run matrix plus ping-pong), smt2 (positive control, mixed kernel, L1 size sweep), smt3 (shared-L1 test with verified-resident buffers). Threads were pinned with sched_setaffinity and released together through a barrier. Medians come from 5 repetitions, and smt1 ran the whole matrix twice.
- Identification only, not used as evidence: I read /proc/cpuinfo (hart/isa lines), the sysfs topology files and cpufreq. sysfs reports `core_id=-1`, `thread_siblings_list=0-3` for every CPU and `smt/control=notimplemented`. These are generic defaults that carry no topology information, so I did not use them. The conclusion rests only on the measurements above.
- Alternatives ruled out:
  - (a) Frequency coupling hiding contention: cycles were measured with rdcycle, and the clock was flat at 1.848 GHz.
  - (b) A harness too insensitive to see sharing: the same-hart control doubled the cost.
  - (c) An SMT design with statically partitioned execution units: that would still share the L1D and give a fast sibling ping-pong path, and neither shows up.
  - A design that replicates every execution unit and cache per thread cannot be told apart from separate cores, and in practice is separate cores.
- Side observation, not resolved and not needed for the answer: pointer-chase latency for 16–48 KB buffers depends strongly on the particular allocation. The same size can measure about 3 or about 20–40 cyc/load depending on which pages it gets (smt2 sweep). The likely cause is physical-page placement and L1 set conflicts. smt3 avoids this by checking each buffer alone before the co-run and again after it. Early smt1/smt2 chase co-run numbers are confounded by this and are not used.
- Noise: the runner's own agent processes were active (load average about 1.5–2.3 before the jobs). This explains occasional outliers in the 4-thread runs. Pairwise medians were stable across repeats.
- Hidden or disabled harts cannot be detected from user space (see UNDETERMINED above).
- Jobs used: 3 of 12.
