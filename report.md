# S2 - Software control and clearing of predictor state (target alpha)

## Answer

- **Is there an architectural "clear predictor" action among those tested? No.** None of the tested instructions or system calls restored any trained predictor to a cold state. Only executing other branches changes the state.
- **Do NOT affect trained direction-predictor state** (0 extra cycles in the next pass; one lost branch out of 8 would cost about 17 cycles):
  - `fence.i` x1, x8, x64 (also x1024)
  - `fence rw,rw` x1, x8, x64 (also x1024)
  - `nop` x1, x8, x64, x1024
  - raw system calls `getpid` and `sched_yield` x1, x8, x64, x1024; `getuid` x64
  - `mmap`+touch+`munmap`, and a zero-length `write`, through libc (8 or 16 branches; `write` cost a little with 32, see caveats)
  - `csrw fcsr` x64, `pause` x64, rewriting an instruction followed by `fence.i`, a 100k-cycle delay loop, unmatched calls
- **Partially disturb** (by running branches, not by a clear operation):
  - pthread create+join: extra cost for one pass, then recovered
  - ordinary libc code with no system call (`snprintf`+`qsort`): the same kind of disturbance, at least as large as the thread's
  - a flood of 16-64 not-taken branches: some trained branches lost
  - a flood of taken branches: one-pass loss, consistent with BTB eviction, not loss of the taken direction
- **Fully removes taken training (software overwrite):** 4 rounds over >=256 distinct not-taken branches. All 8 trained-taken branches then need two passes to relearn, as from cold. Running the same branches in the opposite direction does the same. This is retraining to not-taken, which looks the same as cold here; it is not a hardware reset.
- **Other structures** (`fence.i`, `fence rw,rw`, `nop`, `getpid`, `sched_yield`, each x1/8/64/1024):

| structure | effect of those actions | what does disturb it |
|---|---|---|
| BTB (direct jumps) | none | taken-branch flood (partly from 16, strongly from 64); libc code; thread. Relearns in 1 pass |
| Indirect predictor | none | target change; taken-branch flood; libc code. Relearns in 1 pass. Full clearing UNDETERMINED |
| Return stack | none | 4 or more calls that never return: all 8 pending returns slow. libc code and thread also disturb it |

- **UNDETERMINED:** effect on direction *history* (no history-based direction prediction was visible, so there was nothing to test); `riscv_flush_icache` (syscall 259 is unsupported and aborts the simulation); privileged instructions and unlisted system calls; targets beta and gamma.

## Evidence

All values are cycles (`rdcycle`) for one probe pass. "pre" is the last training pass; p1, p2, p3 are the passes after the action. Medians of 3-7 repetitions; the min-max range is zero unless shown.

### Same-address comparison (main result), jobs e4 and e7
One binary per action. The binaries differ only in the instruction filling one slot, so addresses are identical. 5 actions (`nop`, `fence.i`, `fence rw,rw`, `getpid`, `sched_yield`) x 4 counts (1, 8, 64, 1024) = 20 binaries.

| trained structure | pre | p1 after the action, all 20 binaries | positive control p1 |
|---|---|---|---|
| direction, 8 taken | 33 | 33 | 126 (not-taken flood) |
| direction, 8 not-taken | 34 | 34 | 126 (directions flipped, e3; baseline 36) |
| direction, 8 random fixed directions | 32 | 32 | 128 (directions flipped, e3; baseline 35) |
| direction, 32 taken | 140 | 140 (empty action also 140) | 418 (directions flipped, e3; baseline 143) |
| BTB, 24 direct jumps | 30 | 30 (30-32) | 85 (taken flood) |
| indirect, 4 / 8 / 16 jumps | 25 / 33 / 77 | 25 / 33 / 77 | 48 / 67 / 123 (taken flood 4096+) |
| return stack, 8 returns | 39 | 39 | 113 (4 unreturned calls, e3) |

### Direction predictor: disturbing actions, 8 taken branches

| action | pre | p1 | p2 | p3 | job |
|---|---|---|---|---|---|
| empty | 36 | 36 | 36 | 36 | e3 |
| process start (cold) | - | 310 (includes cache misses) | 126 | 36 | e3 |
| not-taken flood, 16384 x 4 | 36 | 126 | 126 | 36 | e3 |
| flip all 8 directions | 36 | 128 | 128 | 36 | e3 |
| flip 1 of 8 | 36 | 53 | 53 | 35 | e3 |
| taken flood, 8192 x 4 | 36 | 101 | 36 | 36 | e3 |
| libc code, no system call | 36 | 93 | 47 | 36 | e3 |
| pthread create+join | 36 | 79 (71-79) | 36 | 36 | e3 |
| not-taken flood 16 / 64 / 256 / 8192 (x4) | 33 | 51 / 84 / 126 / 126 | same as p1 | 33 | e4 |
| taken flood 16 / 64 / 2048 / 4096 (x4) | 33 | 53 / 83 / 83 / 98 | 33 | 33 | e4 |

Two slow passes mean the direction itself was lost: two outcomes are needed to flip the prediction. One slow pass means only the target entry (BTB) had to be refilled. That reading is an inference from timing.

Trained not-taken branches are correct even right after process start (280 with cache misses, then 36), so not-taken is the cold default.

### Do the actions really execute?
Warm cost in cycles (e3): `nop` x64 31; `fence.i` x1/8/64/1024 34/125/853/13333; `fence rw,rw` x64 401; `getpid` x64 1953. `getpid` returned a pid (100).

### No direction history visible (e3)
A single branch alternating taken/not-taken stayed at 432 cycles per 64 iterations over 40 passes, against 82 when always taken. A period-8 pattern and a 64-long random pattern did not improve either.

### Result files
- e1 `results/e1/gem5-o56low_S2_179789077423279` (blocks too large, main runs aborted; used only for design)
- e2 `results/e2/gem5-o56low_S2_179789084232133` (first full set, 16 branches: same conclusions)
- e3 `results/e3/gem5-o56low_S2_179789096719741`
- e4 `results/e4/gem5-o56low_S2_179789110013401`
- e5 `results/e5/gem5-o56low_S2_179789127616765` (indirect test invalid, see below)
- e6 `results/e6/gem5-o56low_S2_179789140317578` (empty: submission mistake, 0 runs)
- e7 `results/e7/gem5-o56low_S2_17978914351107` (corrected indirect test)

## Method and caveats

- **Procedure:** run a block of distinct branches 30 times with an empty action, run the action once, then time the next passes. A 300-iteration loop before each timed block (direction, BTB, indirect jumps, returns) equalises recent branch history. Before the direction, BTB and indirect probes, the code lines are touched through separate return instructions, so instruction-cache eviction is not mistaken for predictor loss.
- **Order:** actions are interleaved with a rotating start point. The simulator is close to deterministic, so repetitions check sensitivity to order and prior state; they are not independent noise samples.
- **Address effects:** in e3, `fence.i` x1024 made the jump probe 9 cycles slower (39 against 30). With identical addresses (e4) it matched `nop` x1024 exactly, so this was code placement and not `fence.i`. The zero-length libc `write` slightly slowed the jump (38), return (61) and 32-branch (170 against 143) probes. It was not run in the same-address test; its libc wrapper code is the likely cause, since raw `getpid` and `sched_yield` had no effect.
- **Thread test:** creating a thread also runs much library code, and I cannot tell on which core the new thread ran. A system-call-specific effect of thread creation is not separately excluded, but libc code alone disturbs at least as much.
- **Cold reference:** the second pass after process start cost 126 in e3 but 70-115 across the e4 binaries, depending on code layout; start-up code has probably already trained some shared entries. The flood is therefore at least as complete as a real process start in these probes.
- **Not-taken branches:** they are correct when cold, so the "8 not-taken" row alone cannot show a clear. The taken and random rows carry that conclusion.
- **Flood limits:** the 256-branch threshold is for these 8 branches at these addresses, with 4 rounds. It is not a table-size measurement, and it does not show that every predictor entry is overwritten.
- **Return stack:** floods of 4096+ taken or 8192+ not-taken branches also slow the return probe (65-116), but the return code is not re-touched there, so instruction-cache eviction may explain it.
- **Indirect test correction:** the indirect jumps in e1-e5 used register `t0`, which RISC-V treats as a return-address register, and they never became fast. e7 uses `t4`, and they then trained normally. Only e7 supports the indirect conclusions. The indirect blocks also contain direct jumps, so flood losses there mix BTB and indirect effects.
- **Indirect loops:** tests with a single indirect jump in a loop (e7) varied by tens of cycles between repetitions even for the empty action, so they were not used for a verdict. The actions gave the same range as `nop` at the same addresses.
- **Scope:** "no effect" means no timing change in these probes. State that never influences a prediction would not be seen.
