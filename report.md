# R2: RAS overflow and empty-stack behaviour (TH1520 / C910 cores, measured as a black box)

## Answer

- **RAS capacity:** 12 return addresses. That count includes the return address of the outermost (driver) call.
- **Overflow policy: circular overwrite of the oldest entries, plus a depth count that keeps running past 12.** It is not "drop new pushes", not "freeze/saturate" and not "reset on overflow".
  - At depth D = 12 + k, the 12 innermost returns are predicted correctly.
  - Each of the k outermost returns is predicted with the address that overwrote its slot, which is the return address of the call 12 levels deeper. So it is right only if that deeper call came from the same call site. Example: recursion whose call-site pattern has a period P that divides 12 (P = 1, 2, 3, 4, 6, 12) still predicts the overflowed returns correctly. With P = 5, 7, 8, 9, 11, 13 or 24, or with all-distinct sites, every overflowed return mispredicts. This gives k mispredicts per round trip, never D and never 12.
  - The overflow tracking is bounded. In the clean recursion layout (no conditional mispredicts), up to D = 35 (12 + 23 overflowed) is tracked. At D = 36 and again at D = 60 (period 24), about 23–24 extra outer returns per round trip stop being predicted. This matches a counter of overflowed pushes that wraps modulo 24: those returns are then treated as if the stack were empty.
  - When a conditional branch mispredicts at the deepest point, the step moves to D = 32–35, depending on code timing. In one layout (self-recursion with no padding) no step appeared up to D = 80. The exact counter mechanism is UNDETERMINED.
- **Empty-stack (underflow) behaviour:** a `ret` executed with no valid RAS entry is in effect not predicted.
  - **Fallback to BTB or indirect predictor: NO.** A constant, BTB-trainable return target still costs a full redirect, and in a cache side channel the trained target was never executed speculatively (0 % of trials). Caveat: on this machine a plain `jr t1` with a constant target was not predicted either, in timing or in the side channel. So "falls back to an indirect predictor that never hits here" cannot be told apart from "no fallback".
  - **Straight-line speculation: NO.** A fall-through target (pc+4) costs the same as a far target. A load placed at the fall-through was never executed speculatively (0 %), while a load on a RAS-predicted wrong path in the same window was executed in about 100 % of trials.
  - **Stale entry: NO.** Stale slots that held exactly the right targets did not help, and neither did the most recently popped entry or the one popped before it.
  - **Something else: YES.** The front end appears to wait until the `ret` resolves. The penalty is about 7–15 cycles, the same as an unpredicted `jr` in the same code, and it is smaller when `ra` is ready earlier.
- **Side results:**
  - A mispredicted `ret`, or a mispredicted conditional branch, at depth k does not damage the k outer entries.
  - The generic `branch-misses` perf event counts only conditional branches, so all RAS conclusions rest on cycle counts and the cache side channel.

Jobs used: **6** of 12.

## Evidence

All numbers are cycles per loop iteration from `perf` HW_CPU_CYCLES, user-only, on a core pinned to CPU 2. Each is the median of 9 runs × 3000–4000 iterations, and each value appeared in 2–3 independent passes or jobs. Kernels are generated assembly built with `.option norvc, norelax`; each `exp/rasN/gen.py` produces the `kern.S` that is committed next to it.

**Mispredict cost (calibration):** a random conditional branch costs about 13 cycles (`CAL_rand` vs `CAL_const`, ras1). A `ret` whose RAS entry is valid but wrong costs about 15.6 cycles (`V2ret` 373–381 vs `V2j` 124–126 per 16 blocks, ras1). Correct call/return pairs are cheap (`V1`: 154 cycles per 16 call+ret).

### 1. Capacity and overflow count: chain of distinct call sites (results/ras1/t1797838206607, `CHAIN`)

| D (calls in flight) | 10 | 11 | 12 | 13 | 14 | 16 | 24 | 32 | 64 |
|---|---|---|---|---|---|---|---|---|---|
| cycles (pass 0) | 79.8 | 85.7 | 91.8 | 105.6 | 120.6 | 148.3 | 280.7 | 387.3 | 859.1 |

The slope is about 6.0 cycles per level up to D = 12, then about 14.5 per level: one extra mispredict for each level beyond 12. That means k = D − 12 mispredicts.
- A saturating ("freeze") stack would mispredict about D returns, a jump of about 12 × 8 cycles at D = 13. That was not seen.
- A reset-on-overflow stack would mispredict about 12 returns at once. That was not seen either.

### 2. Which entries survive: periodic recursion rings (ras2 `RING`, ras1 `RING`, ras4 `RG R0`)

In a ring of P functions, each calls the next from its own single call site, so the return address at level L repeats with period P.

| D | P=1 | 2 | 3 | 4 | 6 | 12 | P=5 | 7 | 8 | 9 | 11 | 13 | 24 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 12 | 86 | 88 | 86 | 85 | 86 | 86 | 86 | 85 | 85 | 86 | 86 | 89 | 87 |
| 16 | 119 | 119 | 120 | 120 | 119 | 122 | 146 | 146 | 146 | 146 | 147 | 147 | 147 |
| 20 | 154 | 154 | 162 | 159 | 159 | 161 | 207 | 206 | 207 | 207 | 208 | 209 | 206 |
| 22 | 156 | 156 | 156 | 155 | 155 | 158 | 236 | 236 | 236 | 237 | 238 | 240 | 236 |

(results/ras2/t179783852312478. At D = 17–23 the conditional-branch miss count from perf was 0–1 per iteration for every P, the same in both groups.)

Only the divisors of 12 keep the cheap slope, which is exactly what circular overwrite in a 12-entry buffer predicts. A "drop new pushes" stack with an overflow count, or a BTB fallback for the overflowed returns, would not depend on P: all of these ring returns have a constant target per `ret` PC, and P = 8 still mispredicts.

### 3. Overflow tracking bound: lap rings, where only one function per lap has the exit branch (0.0 conditional misses per iteration)

From results/ras5/t17978395944692 (`LO0/12`, `LO0/8`, and padded variants `LO4`, `LO8`, `LO16`):

| D | 13 | 20 | 30 | 35 | 36 | 37 | 48 | 59 | 60 | 61 |
|---|---|---|---|---|---|---|---|---|---|---|
| P=12, no padding | 104 | 144 | 205 | 235 | **427** | 434 | 499 | 570 | **768** | 774 |
| P=12, 4 nops | 127 | 186 | 268 | 310 | **529** | 535 | 633 | 740 | **976** | 978 |
| P=12, 16 nops | 241 | 369 | 559 | 639 | **897** | 895 | 1099 | 1311 | **1570** | 1576 |
| P=8, no padding (reference) | 102 | 201 | 343 | 414 | 428 | 443 | 610 | 754 | 769 | 783 |

- The steps sit at exactly D = 36 and D = 60, whatever the padding.
- In the no-padding row the step is about 192 cycles. With a marginal cost of about 8.3 cycles per extra mispredict in this loop (P = 8 vs P = 12 slope), that is about 23 extra mispredicts. Between steps the slope returns to the cheap value.
- The same steps appear with 5 extra outer call frames (ras6 `RG N5`, P = 12: 35→273, 36→417; without nesting: 266→415). Nesting by 3 or 9 frames (ras4 `RG N3/N9`) did not move the thresholds of the per-level rings either.
- Per-level self-recursion (P = 1), which has one conditional mispredict at the leaf per iteration, steps by about 220 cycles at timing-dependent depths: D = 32/56/80 with 2 nops, 34/58 with 4 nops, 33/57 with 8 nops, 35/59 with 16 nops. With no padding there was no step up to 80 (ras4 `R0`, ras5 `R10`).
- Because every return in a P = 1 ring has the same target, these steps cannot come from wrong data. Those returns are being treated as unpredicted.

### 4. Underflow: timing (ras1 `U*`, ras2 `UQ*`/`UH*`/`ST*`, ras3 `UF*`/`VC*`/`STld*`)

The loops contain no calls, so after the first iteration every `ret` executes with an empty RAS. Each `ret` has `ra` set to a target; the controls replace the `ret` with a direct `j` to the same target (no prediction needed) or with `jr t1` (non-RAS indirect).

| kernel (cycles per iteration) | ret | jr t1 | j (control) |
|---|---|---|---|
| UQ1: 1 site, constant far target, `la` just before | 26.5 | 27.6 | 14.7 |
| UQ1ft: 1 site, target = fall-through (pc+4) | 26.2 | 27.3 | 14.2 |
| UF1_sreg: target in register set before loop, 8 nops | 29.3 | 29.2 | 21.8 |
| UF1_ldF: target loaded from memory, 8 nops | 28.3 | 28.6 | 20.3 |
| UQ16: 16 sites, constant targets | 341–352 | 330–331 | 102–103 |
| UH16: as UQ16 but each site has a distinct 4-branch history tag | 364–381 | 365–378 | 155–167 |
| U3: random choice of 2 far targets (×16) | 457–492 | 463–471 | 234–292 (LFSR only) |

Controls showing that `la ra` right before a `ret` is harmless when the entry is valid:
- `VC_la_ret` 188–200 vs `VC_la_j` 173–174 (16 blocks).
- `VC_none_ret` 175–178 vs `VC_none_j` 160–162.

Stale-slot test (ST, ras2/ras3):
- Setup: push n frames, return them normally, then execute n fake `ret`s whose targets equal, in order, the stale contents of the circular buffer below the stack pointer. These are exact matches when n = 12.
- Extra cycles per fake `ret` (ret minus j control):

| n | 8 | 11 | 12 | 13 |
|---|---|---|---|---|
| `la` targets (ras2) | 11.8 | 11.5 | 11.2 | 11.2 |
| table-loaded targets + 8 nops (ras3) | 7.6 | 7.3 | 8.1 | 8.4 |

- There is no dip at n = 12, so stale entries are not used after the RAS is empty.
- The ascending-order control (ras2 `ST_asc`) costs the same.

Last-popped test (ras1 `U5`):
- Setup: call a leaf at a random one of two sites, return normally, then a fake `ret` to the same site (matched) or to the other site (mismatched).
- Matched costs +14.4 cycles per fake `ret`; mismatched costs +14.3.
- So the just-popped entry is not reused.

### 5. Underflow: speculative-execution side channel (results/ras4/t179783924516676, results/ras5/t17978395944692)

Procedure:
- Evict 32 MB.
- Train the kernel 20 times with `sel = 0`, so the `ret` goes to A and A's load touches a dummy line.
- Run once with `sel = 1`: the `ret` goes to B, and its `ra` is delayed by a chain of 8 dependent `div` instructions.
- Time single loads to each probe line. L1 hit is about 47–49 cycles; lines not in L1 are 280–850 cycles. In ras5 a line counts as "hot" below 150 cycles.

| condition (`sel = 1`, 500 trials, ras5 `spec_pop`) | hot |
|---|---|
| load at fall-through of the underflowed ret | 0 % |
| load at the BTB-trained target A | 0 % |
| load at the most recently popped return point (Y) | 0 % |
| load at the return point popped before that (X) | 0 % |
| control: architecturally executed load at A (`sel = 0`) | 100 % |

ras4 (400 trials × 2 passes):
- Underflowed `ret`, A trained: p10 = 303 cycles, i.e. not in L1 in at least 90 % of trials.
- Non-RAS `jr`, A trained: p10 = 304, not in L1 either.
- Positive control for the window: a `ret` with a valid but wrong RAS entry W. W's load was L1-hot with p50 = 47 and p90 = 70 in pass 1; p50 = 47 and p90 = 256 in pass 2. So the window is wide enough for wrong-path loads, and the RAS-predicted wrong path does execute.

### 6. A mispredict does not damage the outer RAS entries (results/ras6/t179783989811285, `RF`)

Setup: k nested calls, then at the leaf either a mispredicted `ret` (valid but wrong entry) or a correct inner call/ret pair, then k normal returns.

| k | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
|---|---|---|---|---|---|---|---|---|---|
| MR − OK (cycles) | 10.5 | 12.9 | 16.0 | 16.0 | 18.4 | 17.7 | 14.3 | 21.7 | 9.5 |
| random-cond − const-cond | 8.2 | 8.6 | 9.0 | 9.5 | 11.3 | 10.9 | 10.1 | 10.3 | 12.0 |

The difference stays at about one mispredict and does not grow by about 15 cycles per level. So neither kind of misprediction wipes or resets the stack. This also rules out "RAS reset on misprediction" as the reason the thresholds in section 3 do not move with nesting.

## Method and caveats

- **Platform identification:** `uname` only (Linux 5.10.113-scw1, riscv64). No cache or predictor parameters were read from `/proc/cpuinfo`, sysfs, the device tree or dmesg.
- **Counters:** `perf_event_open` works unprivileged (paranoid = 2). But HW_BRANCH_MISSES and HW_BRANCH_INSTRUCTIONS count only conditional branches: `ret`/`jr` mispredicts show 0.00 misses while costing about 13 cycles each. The conditional miss count was still useful to rule out conditional-predictor noise in the ring tests. `rdcycle` works in user mode but gave a few inconsistent values, so `perf` cycles were used.
- **Overflow:** inferred from three things.
  1. The k = D − 12 slope with distinct call sites.
  2. The P-divides-12 selectivity, replicated in ras1, ras2 and ras4, and in the lap rings of ras5 and ras6 that have no conditional misses.
  3. The bounded tracking steps at 36 and 60.

  Alternatives ruled out:
  - Saturating/frozen stack: would give about D misses.
  - Reset on overflow: would give about 12 misses at once.
  - Drop-new with an overflow counter, or a BTB fallback for overflowed returns: neither depends on P.
  - Wiping the stack on a mispredict: section 6.
- **Overflow tracking bound:** the modulo-24 description is an empirical fit, not a proven mechanism.
  - Fit: steps of about 23–24 mispredicts at D = 36 and 60, nothing in between, and no dependence on nesting depth. The nesting independence fits a saturating-at-zero counter that is re-synchronised by the first underflow.
  - Unexplained: with a conditional mispredict at the deepest level, the steps shift by 1–4 levels with code padding, and in one layout no step appeared up to D = 80. There are also isolated spikes at D ≈ 24/25, 48/49 and 72/73 in the per-level rings, which pair with conditional mispredicts.
  - The precise counter width, its wrap rule, and how mispredict recovery restores it are UNDETERMINED.
- **Underflow:** the "no prediction / wait for resolution" conclusion rests on three findings.
  1. No benefit for constant, fall-through, stale-matched or last-popped targets.
  2. No speculative execution at the fall-through, the trained target, or recently popped return points, with a positive control showing the window suffices.
  3. A penalty that depends on when `ra` is ready (about 7.5 cycles when `ra` is ready early vs about 15 cycles with `la` just before the `ret`).

  Limits:
  - A prediction to some other unprobed address (for example a never-written slot) cannot be excluded. It would be indistinguishable from a stall in these tests.
  - Non-RAS `jr`/`jalr` targets were not predicted in any test I ran: single-site loops, 16 sites with distinct branch-history tags, register or memory sources, and the side channel. So the claim "no BTB/indirect fallback" is relative to an indirect-prediction capability that I never observed working on this core in this configuration.
- **Not done:** I did not test whether an underflowed `ret` changes RAS pointer alignment for later overflow reads. It could not be observed with the tests above.
- **Code locations:**
  - Generators and harnesses: `exp/ras1` … `exp/ras6` (`gen.py`, `probe.c`, `run.sh`).
  - Raw logs: `results/rasN/<tag>/log.txt`.
