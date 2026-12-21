# R4: Does direction-predictor state persist across address spaces and process switches? (TH1520 / C910)

## Answer

- **YES. Training crosses address spaces.** Process A trains a conditional branch. After a context switch, process B (a separate address space, created by fork or by fork+exec, with its own JIT copy of the code on its own physical pages) runs a branch at the same VA on the same core, and its predictions follow A's training. B's mispredictions per 32-branch block:
  - A trained the same directions as B: about 3 (all-taken pattern) or 15-17 (random pattern).
  - A trained the opposite directions: about 33-47.
  - The Mann-Whitney z is about 44 in every run.
  - The effect is about as large as when one thread trains itself with no switch at all (inline: 3 vs 34-38).
- **Same core only.** With the trainer pinned to another core, the effect is zero: match = mismatch to within ±1 miss, |z| < 2 in all 24 cross-core runs. So the state is per-core predictor state. It is not shared memory or a timing side effect.
- **The kernel does not flush the predictor** on a context switch or address-space switch (vendor Linux 5.10.113). There is some decay, though. After a round trip through another process, B's baseline is higher (random pattern: about 16 misses instead of about 4).
- **There is no process or ASID tagging, and the VA does not even have to match exactly.** A trainer whose code sits at VA+0x10000 or VA+0x100000 has the full effect, branch for branch. So the predictor index seems to use only low VA bits, below bit 16. Shifts of 0x10 or 0x1000 break exact per-branch aliasing: the random-pattern effect drops from z≈44 to z≈3-22.
- **Caveat on "direction" vs BTB:** the cleanest case is a victim branch that is always taken being predicted not-taken. That case is strong across processes and is a direction prediction. The reverse case (a victim branch that is never taken being predicted taken because of the other process's training) is significant in thread, fork_sep and exec runs (z 18-42). But it is weaker and not reproduced in fork_shared, so that half is less clean.

Jobs used: 4 of 12.

## Evidence

All numbers below are mispredictions of the victim's first run of the block after the handoff, counted with `perf_event_open(PERF_COUNT_HW_BRANCH_MISSES)`. This is a raw syscall: there is no perf binary, it is user-only and per-thread. Cycle counts (rdcycle) were recorded at the same time and agree.

Setup: N=32 test branches, each preceded by H=32 always-taken filler branches, with each branch in its own 16-byte-aligned chunk (CHUNK=16). The trainer runs the block K=8 times per round. Each mode/control has R=4000 rounds; the first 100 are discarded. The trainer's choice of match, mismatch or idle is randomised per round, about 1300 rounds each. Victim on CPU2; trainer on CPU2, or CPU3 for the cross-core control.

Source: `results/xproc4/t179783939621433/log.txt`, seeds 77 and 88.

### Victim always taken; trainer trains all-taken (match), all-not-taken (mismatch), or nothing (idle)

| mode (same core unless noted) | s77 match / mismatch / idle | s88 match / mismatch / idle | z (miss, mismatch > match) |
|---|---|---|---|
| inline (same thread, no switch) | 3.1 / 34.7 / 2.7 | 2.2 / 34.1 / 2.1 | 45, 47 |
| inline + syscalls + sched_yield | 4.3 / 35.2 / 3.8 | 3.8 / 36.3 / 4.0 | 45, 45 |
| thread (same mm, context switch) | 5.3 / 37.9 / 5.1 | 5.0 / 38.3 / 4.2 | 44, 45 |
| fork, shared JIT page (different mm) | 3.4 / 34.6 / 3.8 | 3.5 / 34.1 / 3.4 | 45, 45 |
| **fork, separate JIT pages, same VA** | **4.0 / 34.9 / 3.3** | **3.1 / 35.3 / 3.1** | 45, 45 |
| **fork+exec trainer** | **3.7 / 35.5 / 3.4** | **3.7 / 34.8 / 2.9** | 45, 45 |
| control: fork_sep, trainer on other core | 4.8 / 5.7 / 5.2 | 5.8 / 5.4 / 5.9 | 0.6, -0.2 |
| control: exec, trainer on other core | 4.9 / 5.1 / 5.2 | 4.1 / 5.5 / 4.2 | 0.6, -0.9 |
| control: thread, trainer on other core | 7.1 / 6.9 / 7.0 | 8.5 / 8.4 / 8.4 | -1.4, -0.2 |
| exec, K=1 / K=2 / K=32 (mismatch) | 3.6 / 7.7 / 35.7 | 3.4 / 6.3 / 35.6 | (K dependence) |

The cycle cost agrees (s77 medians, match → mismatch):
- fork_sep: 10841 → 11124
- exec: 10582 → 11039
- inline: 3616 → 3896
- cross-core: 7832 → 7796

That is about 9-14 cycles per extra miss, a plausible misprediction penalty.

### Random per-branch pattern P; victim runs P or ~P at random; trainer runs the same, the opposite, or nothing

| mode | s77 match / mismatch / idle | s88 match / mismatch / idle | z |
|---|---|---|---|
| inline | 3.6 / 34.4 / 18.9 | 5.6 / 34.6 / 20.0 | 45, 45 |
| thread | 15.1 / 40.5 / 26.9 | 13.1 / 39.5 / 25.7 | 45, 44 |
| fork_shared | 17.0 / 36.7 / 25.6 | 16.2 / 34.6 / 24.3 | 44, 44 |
| **fork_sep** | **16.8 / 38.4 / 25.1** | **15.5 / 37.1 / 25.8** | 44, 44 |
| **exec** | **16.9 / 36.8 / 25.9** | **17.1 / 37.8 / 25.3** | 44, 44 |
| control: fork_sep / exec / thread on other core | 23.3/23.4/23.3, 25.3/25.1/24.6, 26.9/27.0/26.6 | 24.8/24.6/24.0, 24.6/24.1/25.0, 28.2/28.4/29.1 | -0.1 to 1.0 |
| fork_sep, trainer code at VA+0x10 | 30.7 / 35.7 / 23.5 | 30.2 / 34.1 / 23.2 | 9.4, 7.2 |
| fork_sep, trainer code at VA+0x1000 | 35.6 / 36.1 / 24.0 | 35.7 / 35.4 / 23.8 | 3.4, 3.9 |
| fork_sep, trainer code at VA+0x10000 | 16.3 / 37.4 / 25.4 | 17.3 / 36.2 / 24.8 | 44, 44 |
| fork_sep, trainer code at VA+0x100000 | 15.9 / 36.6 / 24.9 | 17.7 / 37.0 / 25.2 | 44, 44 |

Cycles, s77, fork_sep: 7912 → 8311 for match → mismatch; cross-core 7839 → 7840.

### Victim never taken; trainer trains all-taken (mismatch) or all-not-taken (match)

This is the "predicted taken" half. Same job, CHUNK=16:
- inline: 6.6 vs 35.8 and 5.5 vs 34.5 misses
- thread: 18.7 vs 39.1 and 18.5 vs 35.2
- fork_sep: 32.2 vs 36.3 and 24.7 vs 36.0 (z 25, 42)
- exec: 29.4 vs 36.1 and 33.0 vs 36.0 (z 34, 19)
- fork_shared: 38.8 vs 35.7 and 35.9 vs 35.2 (z -16, -6): no effect, or reversed
- cross-core: |z| ≤ 1.7

Across processes, the victim's not-taken branches already mispredict heavily in the match/idle conditions (about 30 of 32). So this half has little room to show an effect and is less conclusive.

### Replications with other layouts and sizes

- `results/xproc4/...`, CHUNK=0 (dense layout, N=32): always-taken victim, cross-process:
  - fork_sep: 4.6 → 40.2 and 4.3 → 42.1
  - exec: 3.2 → 46.6 and 4.2 → 41.8
  - cross-core: no effect
- `results/xproc2/t179783899632315/log.txt` (dense, N=64, seeds 33 and 44), always-taken victim:
  - fork_sep: 3.9 → 38.4 and 3.8 → 38.5
  - exec: 4.3 → 39.8 and 3.9 → 38.9
  - cross-core: 4.5 / 4.4 and 5.0 / 5.2
- `results/xproc2/t179783899632315/log.txt`, random pattern:
  - fork_sep: 47.6 → 63.2 and 46.0 → 63.8
  - cross-core: 43.9 / 44.3
- `results/xproc1/t17978387284340/log.txt` (timing only, N=64, dense). Median cycles mismatch − match:
  - inline: +280
  - fork_sep: +354 and +395
  - exec: +208 and +279
  - cross-core: +67 and −134 (spread is about ±70 SE)
- `results/xproc3/t179783919926903/log.txt`: CHUNK=32, 64 and 128 layouts. In these layouts the core cannot learn the not-taken test branches even within one thread (always-NT victim alone ≈ 34-40 misses of 32), and the training effect mostly disappears, even inline. That is a property of the layout. Its cross-process results are consistent: where the inline effect exists (the always-taken victim, a small effect), it also appears across processes and not across cores.

Counter sanity check (each job prints a `# perf` line): about 1238 branches per block counted, against 1057 static branches plus libc read() overhead. Steady-state misses with fixed data ≈ 3; with fresh random data ≈ 24 per 32 branches. Miss differences and cycle differences agree everywhere.

## Method and caveats

**Method.** A JIT block is placed at fixed VA 0x20100000 (`mmap MAP_FIXED_NOREPLACE`, RWX). It has N test branches, `lbu t0,i(a0); bnez t0`, and the direction of each comes from a data array. Each test branch is preceded by H=32 always-taken fillers, so the global history at every test branch is the same whatever the earlier test directions were.

Each round:
1. The victim writes a token to a pipe and blocks.
2. The trainer wakes up and runs the block K times with its own data array, or does nothing.
3. The trainer writes back and blocks.
4. The victim wakes up and times and counts misses on one run of the block, then two more runs (to see recovery).

The shared PRNG picks the victim pattern and the trainer condition (same, opposite, idle) for each round, so slow drift cannot masquerade as an effect. Both tasks are pinned with `sched_setaffinity`.

Trainer variants:
- same thread (no switch)
- same thread plus syscalls
- a pthread (same mm)
- fork after JIT (shared physical page)
- fork before JIT (separate physical pages, same VA)
- fork+execve of a fresh image
- the same set pinned to another core (control)
- code placed at VA offsets

**Ruled out.**
- Shared-memory or cache effects: the cross-core control is null.
- I-cache, TLB or data footprint differences: match and mismatch execute identical code and footprint and differ only in the direction data. The large idle-vs-match cycle differences, from i-cache refill when the pages differ, do not appear in the match-vs-mismatch contrast.
- Generic disturbance from the trainer's activity: also covered by the cross-core control.
- Drift: conditions are randomised per round.
- Seed dependence: two seeds per job, and replicated across jobs, layouts (dense/16 B), N (32/64), and timing vs counter.

**Uncertain.**
1. What exactly the generic `BRANCH_MISSES` event counts on this core. It is not documented here, so I used it only comparatively, cross-checked with cycles.
2. Separating the direction predictor from the BTB. The always-taken victim's branches mispredicted as not-taken is a direction outcome. But a BTB-eviction story (the trainer's not-taken runs removing entries) is not fully excluded. The opposite case (predicted taken from foreign training) is positive in thread, fork_sep and exec but not fork_shared.
3. The exact index function. The data suggest low VA bits only (bits ≥16 ignored, bit 12 and low bits matter). I did not map it.
4. Only same-core time-sliced sharing was tested, with an immediate handoff. Persistence after long delays or many intervening processes was not measured.

**Platform identification.** I read only `uname` (5.10.113-scw1) and the `/proc/cpuinfo` isa line. No kernel-reported cache or predictor parameters were used.
