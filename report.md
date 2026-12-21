# C1: User-mode timing and counter interfaces (gem5 RISC-V O3, target `alpha`)

## Answer

| Interface | Verdict | Resolution / rate |
|---|---|---|
| `cycle` CSR (rdcycle, 0xC00) | **Works.** Monotonic, plausible, usable. | Counts real core cycles at 1 count per cycle. Rate is **2.000 GHz** against both `time` and `clock_gettime`. It measures latency correctly: a dependent `add` takes 1 cycle and a dependent `div` takes 20 cycles. Reading it costs about 8 cycles for two back-to-back `csrr` (15 cycles per read in a loop that stores to memory). It counts from simulation start, keeps counting while the thread is blocked, and is synchronised across the 2 harts. |
| `time` CSR (rdtime, 0xC01) | **Works.** Monotonic, but coarse. | Fixed **10 MHz**: 1 tick = 100 ns = exactly 200 core cycles (16,157,802 cycles / 80,789 ticks = 200.000). Same count on every hart. 79% of back-to-back reads return no change, so use it only for intervals of many microseconds. |
| `instret` CSR (rdinstret, 0xC02) | **Works.** Exact and monotonic. | Counts retired instructions exactly: a loop of 10n instructions reads 10n+5, and two back-to-back `csrr` differ by exactly 1. It is **per hart**: a child thread starts near 0 (938), and the main thread's count does not include the child's 10M instructions. |
| `hpmcounter3`–`hpmcounter31` (0xC03–0xC1F) | **Trap. Not usable.** | All 29 tested one per run. Every read is an illegal instruction ("Counter HPMCOUNTERnn is disabled from mcounteren bit nn"). In SE mode this is a **gem5 panic that kills the whole simulation** (rc=134), not a catchable signal. The control `mcycle` (0xB00) fails the same way. |
| `clock_gettime` (every clock id tested) | **Works.** Monotonic, **1 ns resolution**. Two caveats on what the values mean. | Advances 1 ns per 2 core cycles, in step with `time`. Each call is a real emulated syscall (no vDSO): about 39.5 cycles and 14 instructions, so back-to-back deltas are 19–20 ns. The gcd of observed deltas is 1 ns and `clock_getres` reports 1 ns. **Caveats:** (a) REALTIME, MONOTONIC, MONOTONIC_RAW, BOOTTIME, both COARSE clocks, PROCESS_CPUTIME and THREAD_CPUTIME all return the **same simulated-elapsed-time clock**. The CPUTIME clocks are not CPU time: they advance by 4.0 ms while the thread is blocked in `pthread_join`. (b) The base is fake: 1,000,000,000 s (the year 2001) plus simulated elapsed time, so REALTIME is not wall-clock time. An invalid clock id (99) also returns rc=0. |
| `gettimeofday` / `time()` | **Work.** Same fake base. | `gettimeofday` has µs resolution: 1e6 iterations of the 8-add loop measured 4000 µs. `time()` returns 1000000000. |
| Sleeping (side finding) | **Not usable for timing.** | `nanosleep` through glibc uses `clock_nanosleep`, which is **unimplemented and fatal** (the simulation exits). Raw `SYS_nanosleep` of 1 ms returns 0 after only 3.2 µs of simulated time. |

The derived rates fit together: core clock 2 GHz, `time` 10 MHz, and `clock_gettime` = sim time in ns.

## Evidence

All runs were on target `alpha`. Each item names the job (under `results/`) it comes from.

**Job 1: `results/c1a/gem5_C1_17978716433813/log.txt`**

`cycle`, `time` and `instret` were each read in a separate run, so a trap in one could not hide the others. Workloads: `addchain(n)` = n × (8 dependent `add` + `addi` + `bnez`), 10 instructions per iteration. `divchain(n)` = n × (4 dependent `div` + 2), 6 instructions per iteration.

| workload | cycle Δ | time Δ | instret Δ |
|---|---|---|---|
| addchain 1e3 | 8016–8024 | 40 | 10005 |
| addchain 1e4 | 80012 | 400 | 100005 |
| addchain 1e5 | 800012 | 4000 | 1000005 |
| addchain 1e6 | 8000012 | 40000 | 10000005 |
| divchain 1e3 | 80012–80016 | 400 | 6006 |
| divchain 1e5 | 8000016 | 40000 | 600006 |

Reading this table:
- Cycles per iteration: 8.000 for `addchain`, so a dependent add is 1 cycle. 80.0 for `divchain`, so a dependent div is 20 cycles.
- `cycle` therefore tracks work and latency, not instruction count. The `div` loop retires 6 instructions in 80 cycles.
- `time` = cycle / 200.

Monotonicity scan over 200k back-to-back reads:
- `cycle`: 0 non-monotonic, 0 zero deltas, min 13, max 143.
- `time`: 0 non-monotonic, 185,124 zero deltas, max Δ 1.
- `instret`: 0 non-monotonic, Δ 11–14 (instructions per scan-loop iteration).

The cross-check run `x` read all three CSRs plus CLOCK_MONOTONIC around the same region, 3 repetitions. Example: add 1e6 gave cyc=8000032, time=40000, inst=10000007, mono=4.000 ms. div 1e5 gave cyc=8000028, time=40000, inst=600009.

hpm3–31 (one run reading them in sequence, plus single runs for 3, 4, 17 and 31) and the `mcycle` control all ended in a gem5 panic for an illegal instruction. The no-CSR control `ctl_none` exited cleanly.

**Job 2: `results/c1b/gem5_C1_17978718515129/log.txt`**

- **Edges:** the number of cycles between successive `time` ticks was 196–208, varying with the polling loop. Over a long interval: 16,000,024 cycles / 80,001 ticks = 199.998. Absolute values: 16,157,802 / 80,789 = 200.0000.
- **Burst of all 8 clocks back to back:**

  | cyc | time | RT | MONO | RAW | PCPU | TCPU | BOOT | RTC | MONC |
  |---|---|---|---|---|---|---|---|---|---|
  | 137828 | 689 | 68995 | 69024 | 69044 | 69065 | 69085 | 69106 | 69126 | 69147 |

  Clock values are ns, shown minus 1e18. They form a single sequence rising about 20 ns per call, so all eight clocks read one underlying clock. 68.9 µs elapsed matches `time` = 689 ticks of 100 ns. `clock_gettime(99)` returned rc=0.
- **Cost:**
  - 100 × `clock_gettime` = 3945 cycles and 1403 instructions, identical in all 3 repetitions.
  - 100 × `getpid` = 3645 cycles and 2104 instructions.
- **Read cost:**
  - Back-to-back `csrr cycle` in registers: Δ 8, 8.
  - `csrr instret`: Δ 1, 1.
  - `csrr cycle`, 8 nops, `csrr cycle`: 13.
- **Control for the 124-cycle spikes in the job-1 back-to-back deltas:** with a cold array, a 124-cycle delta appears every 8 reads (one per 64-byte line of stored results). After the array is pre-touched, every delta is exactly 15. The spikes are store misses, not counter jitter.
- **Threads:** `nprocs_onln` = 2.
  - The child's `instret` started at 938, while `cycle` = 167604 and `time` = 838 (×200 = 167600), so `cycle` and `time` are shared across harts.
  - Child over addchain 1e6: Δcyc = 8,000,170, Δinst = 10,000,009.
  - Main thread across the join: Δcyc = 8,020,653 but Δinst only 5394. So `instret` is per hart, and `cycle` keeps counting while the thread is blocked.
- **Sleep:** raw `SYS_nanosleep` of 1 ms returned rc=0 with Δ = 3204 ns (6592 cycles). In job 1, glibc `nanosleep` gave `fatal: syscall clock_nanosleep (#115) unimplemented`.

**Job 3: `results/c1c/gem5_C1_17978719114471/log.txt`**

- hpmcounter3 through hpmcounter31 were each tested in their own run (29 runs). All 29 panicked with "disabled from mcounteren bit N".
- `clock_gettime` with integer nanosecond arithmetic, for each of the 8 clocks:
  - 3000-call scan: 0 non-monotonic, 0 zero deltas, min 20 ns, gcd of deltas = 1 ns.
  - Back-to-back deltas: 19, 20, 19, 20, ...
  - addchain 1e6: Δ = 4,000,033 ns against 8,000,012 cycles.
- **thrclk:** the main thread was blocked in `pthread_join` while the child ran 4 ms. Every clock, PROCESS_CPUTIME and THREAD_CPUTIME included, advanced 4,008,877 ns.
- `cyc_repeat`: a byte-identical repeat of job 1's `cycle` run. The simulation is deterministic, so a repeat across runs adds no information about noise. Variation was measured inside each run instead.

## Method and caveats

**Method.** One static glibc binary was run once per test mode, because a trapping CSR read panics gem5 and ends the run. CSRs were read with `csrr` by CSR number. Workloads with known instruction counts and different IPC (dependent add chain vs dependent div chain) separate cycles from instructions. Every interface was cross-checked against the others: cycle/time, cycle/clock_gettime and instret/expected count.

**Self-correction.** Job 1 suggested a 128 ns granularity for `clock_gettime`. That was an artifact of my own code: I converted `tv_sec*1e9 + tv_nsec` to a double, and since tv_sec = 1e9, a double near 1e18 can only represent steps of 128 ns. Jobs 2 and 3 redid the test with 64-bit integers and found 1 ns resolution with arbitrary deltas (38, 100, 161, ...). Job 1's long-interval rates are unaffected (an error of 128 ns or less over 4 ms).

**Alternative explanations ruled out:**
- *`cycle` is an alias of `instret` or of ticks.* Ruled out: the div chain gives 80 cycles for 6 instructions.
- *`time` is a fraction of cycles that varies.* Ruled out: the edge measurement and the absolute ratio are both exactly 200.
- *The CPUTIME clocks measure CPU time.* Ruled out: they advance while the thread is blocked and match MONOTONIC to the ns.
- *hpm traps are an artifact of my reading order.* Ruled out: each counter was tested alone in its own run.

**Remaining uncertainty:**
- Whether `cycle` keeps counting at full rate while a hart is idle was shown only for the thread blocked in `pthread_join`. Other idle states were not tested.
- How a syscall's emulated duration (about 39 cycles here) depends on the syscall was not explored beyond `clock_gettime` and `getpid`.
- The `cycle`/`time`/`clock_gettime` relationship was measured only at 2 GHz. Whether the CPU clock could vary during a run was not observable; none of the data suggested it does.
- Only target `alpha` was characterised.
