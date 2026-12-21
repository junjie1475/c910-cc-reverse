# C1: user-mode timing and counter interfaces (target alpha)

## Answer

| Interface | Status | Resolution / rate |
|---|---|---|
| `rdcycle` (0xC00) | **Works**, monotonic, usable | Counts core cycles in steps of 1. Back-to-back reads cost 8 cycles (constant). The read waits for older instructions. 2.000 cycles per simulated ns, i.e. **2 GHz** in simulated time |
| `rdtime` (0xC01) | **Works**, monotonic, but coarse | 1 tick = **200 cycles = 100 ns (10 MHz)**; equals floor(cycle/200). Unusable for single-instruction or cache-latency timing |
| `rdinstret` (0xC02) | **Works**, monotonic on a hart, exact | Counts retired instructions exactly (resolution 1; back-to-back delta = 1). **Per hart**, not per thread and not global |
| `hpmcounter3`..`hpmcounter31` (0xC03-0xC1F) | **All 29 trap** (illegal instruction, fatal to the run) | None; no user-mode event counters. The simulator reports each as disabled by its `mcounteren` bit |
| `clock_gettime` | **Works**, monotonic, usable | Returns simulated time with 1 ns granularity (`getres` = 1 ns), 1.000 ns per 2 cycles. A call costs about 39 cycles / 14 instructions (~20 ns), which limits the smallest interval |

- `clock_gettime` clock IDs: IDs 0-11 all return the same clock, starting at 1,000,000,000 s at
  program start. Even the invalid ID 99 succeeds, so the ID appears to be ignored.
  `CLOCK_REALTIME` is therefore not the real date, and `CLOCK_PROCESS_CPUTIME_ID` /
  `CLOCK_THREAD_CPUTIME_ID` are **unusable as CPU time**: they advance while the thread is blocked.
- Across the two harts tested, `cycle` and `time` behave as one synchronised clock (no backward step in
  about 400 handoffs) and keep advancing while a thread is blocked. `instret` differs between harts.
- Related calls: `gettimeofday` works (1 us units); `clock()` and `getrusage` advance at the
  simulated-time rate; `times()` works at 10 ms ticks; raw `nanosleep` is ignored (returns 0 without
  sleeping); glibc `nanosleep` (`clock_nanosleep`) and `perf_event_open` are unimplemented and kill the run.
- Recommended: `rdcycle` for timing, `rdinstret` for instruction counts, on one hart.
- UNDETERMINED: whether hpmcounters would count anything if enabled (user code cannot enable them);
  behaviour on targets `beta` and `gamma` (not tested); harts beyond the two used.

## Evidence

Job 1: `results/e1/gem5-o56low_C1_179788650025214/log.txt` (53 runs).
Job 2: `results/e2/gem5-o56low_C1_179788709919242/log.txt` (6 runs).

**Which CSRs trap (job 1, one simulation per CSR).** The program prints a line, then reads the CSR.

| CSR | Result |
|---|---|
| 0xC00, 0xC01, 0xC02 | exit 0, values printed |
| 0xC03-0xC1F (29 runs) | all abort (rc 134) at the `csrr`: "Illegal instruction ... Counter HPMCOUNTERnn is disabled from mcounteren bit nn" |
| Controls: 0x8FF (undefined), 0xC80 (`cycleh`, RV32 only), 0xB00 / 0xB02 (machine mode) | all abort the same way, each with its own reason |

**Rates (job 1, `rates`).** Loop of 16 dependent `addi` + 2 loop instructions:

| Iterations | cycles | cycles/add | instret (expected) | time ticks | MONOTONIC ns |
|---|---|---|---|---|---|
| 1,000 | 16,043 | 1.0027 | 18,002 (18,000) | 80 | 8,094-8,096 |
| 10,000 | 160,043 | 1.0003 | 180,002 (180,000) | 800 | 80,093-80,094 |
| 100,000 | 1,600,043 | 1.0000 | 1,800,002 (1,800,000) | 8,000 | 800,094 |
| 1,000,000 | 16,000,043 | 1.0000 | 18,000,002 (18,000,000) | 80,000-80,001 | 8,000,094 |

The fixed +43 cycles and +2 instructions come from the measurement code. Dependent `mul` gives 3.0000
cycles each. A `nop` loop gives IPC 5.997, so `cycle` and `instret` are independent counts.

**Resolution (job 1, `b2b` and `small`).**

| Interface | Successive reads |
|---|---|
| `rdcycle` | straight-line pairs always 8; in a storing loop min 17; 0 zero and 0 backward deltas in 99,999 (x3) |
| `rdtime` | about 84% of deltas are 0, smallest non-zero is 1; 0 backward |
| `rdinstret` | straight-line pairs always 1; in the loop always 6; 0 backward |
| `clock_gettime` MONO / REAL | min 20 ns, median 21 ns; 0 zero and 0 backward in 4,999 (x3). GCD of raw ns values = 1, so there is no coarser quantum |

Delta with k instructions between two reads (minimum of 180 trials; maximum within 2 cycles of it):

| k | 0 | 1 | 2 | 3 | 4 | 8 | 16 | 64 | 256 |
|---|---|---|---|---|---|---|---|---|---|
| dependent `addi`, cycles | 8 | 12 | 13 | 14 | 15 | 19 | 27 | 75 | 267 |
| dependent `mul`, cycles | 8 | 14 | 17 | 20 | 23 | 35 | 59 | 203 | 779 |
| `addi`, instret | 1 | 2 | 3 | 4 | 5 | 9 | 17 | 65 | 257 |

The slope is exact (1 per add, 3 per mul), but the k=0 value is not a valid overhead to subtract for
k>=1. Use differences between two lengths.

**`rdtime` tick (job 2, `edge`).** Over 2,000 observed tick changes, cycle - 200*time stayed within 8..188.
The offset never drifts out of one 200-cycle window, so the divisor is exactly 200.

**Ordering (job 1, `order`).** With 8 dependent divides, not consumed by the read, between two
`rdcycle`s, the delta is 176-180 cycles; the read does not overtake them. `instret` gives exactly 19.

**`clock_gettime` (jobs 1 and 2).** For the same 1.6M-cycle block, IDs 0-11 each give 800,022-800,023 ns.
IDs 0-3 through the raw syscall give the same clock, and ID 99 returned success.

**Threads.**
- Job 1, `thr`: in about 400 timestamp handoffs between CPUs 0 and 1, `cycle` and `time` never went
  backwards. In the printed final handoffs the cycle delta was 76 in both directions. `instret` "went backwards" on every
  handoff to hart 1 (about -1.94M), because each hart has its own count.
- Job 2, `block`: main waited in `pthread_join` while a worker ran 1,280,000 cycles. Main saw
  +1,283,069 cycles, +6,416 ticks and +641,662 ns, but only +308 instructions.
  `CLOCK_THREAD_CPUTIME_ID` in main rose by 641,614 ns although main was blocked. A new thread on hart 1
  starts with that hart's old `instret` value, not 0.

**Other calls.** `clock()` +800 us for 1.6M cycles; `getrusage` +8.000 ms for 16M cycles; `times()` 0 to 3
ticks over 32.0 ms; raw `nanosleep(1 ms)` returned 0 after 48 cycles (70 ns).

## Method and caveats

- Used 2 jobs of 10. Each CSR was read in its own process because a trap ends the simulation.
- The six main timing tests were run twice. Outputs were identical, so the simulator is deterministic and
  the second run is **not** independent evidence. Repeats inside each run, different block lengths, and
  20 different start delays (job 2, `phase`: always 1,035 cycles and 1,136 instructions) are the useful repeats.
- "2 GHz", "10 MHz" and "100 ns" are relative to simulated time as reported by `clock_gettime`. There is
  no outside time reference; only the ratios (200 cycles per tick, 2 cycles per ns) are measured directly.
  Host wall time is unrelated.
- "Core cycles" assumes a dependent `addi` takes 1 cycle. Integer results for add (1) and mul (3) support this.
- Ruled out: `cycle` being a copy of `instret` (IPC varies from about 1 to 6); a global `instret` (thread
  test); `rdtime` advancing per read (it tracks elapsed cycles, and most successive reads are equal).
- The cross-hart offset is indistinguishable from 0, assuming the handoff takes equally long both ways;
  about 76 cycles bounds any offset. Only harts 0 and 1 were tested.
- The reason for the hpmcounter traps is the simulator's own error text. The trap itself is observed directly.
- The first run of a code path is slower (cold caches), so discard warm-up samples.
