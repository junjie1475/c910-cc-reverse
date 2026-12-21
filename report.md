# S2: Can software clear or reset trained branch-predictor state? (gem5 O3, target `alpha`)

## Answer

None of the tested user-level actions clears or resets trained predictor state. That holds for the
direction predictor, the BTB (direct-jump targets), the indirect-target predictor and the return
stack (RAS). The trained state survives every one of them unchanged, within measurement spread.

| Action (between training and measurement) | Direction predictor | BTB (direct jumps) | Indirect predictor | RAS |
|---|---|---|---|---|
| `fence.i` x1 | no effect | no effect | no effect | no effect |
| `fence.i` x8 | no effect | no effect | no effect | no effect |
| `fence.i` x64 | no effect | no effect | no effect | no effect |
| `fence.i` x1024 | no effect | no effect | no effect | no effect |
| `fence rw,rw` x1 / x64 | no effect | no effect | no effect | no effect |
| `nop` x64 / x4096 | no effect | no effect | no effect | no effect |
| `nop` x16384 (64 KB of straight-line code) | not cleared (wrong-direction training still fully mispredicts); later pass about 110 cycles slower, consistent with L1I eviction | partly slowed (102 vs 32 trained / 137 evicted), likely from I-cache | not cleared (opp unchanged) | +20 cycles, I-cache-like |
| syscalls: `getpid` x1/x16/x64, `sched_yield`, `write(fd,buf,0)`, `brk(0)`, `clock_gettime` | no effect (the small rise for x64 equals that of an empty 16-iteration loop) | no effect | no effect | no effect, even when called at the bottom of a call chain |
| combo (64x(`fence.i`+`fence rw,rw`) + 16 `getpid` + `sched_yield` + `brk`) | no effect (loop-sized wiggle only) | no effect | no effect | no effect |
| `riscv_flush_icache` syscall (259) | UNDETERMINED: the target aborts with `fatal: Syscall 259 out of range` | n/a | n/a | n/a |

- **Fully clear:** none of the tested actions. Only the positive-control pollution did: a 4096-site
  random-branch block, or a 2048-jump chain. Afterwards, training no longer predicts anything
  (opp−same ≈ 0).
- **Partially disturb:** none of the tested actions. Ordinary code with a large branch footprint
  does: `snprintf` cut the trained direction signal to about 30%, overflowed the RAS and partly
  evicted the BTB. 32 calls that never return (positive control) overflowed the RAS and partly
  evicted the BTB/direction state.
- **No effect:** every `fence.i` count (1, 8, 64, 1024), `fence rw,rw`, `nop` runs up to 4096, and
  every tested system call.
- The only user-reachable way to make the predictors cold-equivalent is to overwrite them by
  running enough other branches (capacity/aliasing pollution). No instruction or syscall is a
  reset.
- Side finding: `fence.i` does not invalidate the L1 I-cache on this target. A 16 KB code block runs
  equally fast with or without 64 `fence.i` in front of it (7039 vs 7039 cycles; a truly cold pass
  takes 30404).

## Evidence

Timer check (`results/s2a/gem5_S2_179788487420860`, runs 1–4):
- `rdcycle` counts exactly 1 per dependent add (100000 adds → 100012–100030).
- `rdinstret` works; `rdtime` runs at cycle/200; `clock_gettime` gives ns = cycle/2.
- All measurements use `csrr cycle`. gem5 is deterministic, so the spread comes only from state and
  alignment differences between trials.

**Method.** Each trial does the following:
1. Train the structure 16 times with a fresh random pattern P.
2. Run the action.
3. Time one pass with P ("same") or with its complement P' ("opp").

The code, addresses, data footprint and I-cache lines are identical in both cases. Only a register
mask or table pointer differs.
- If trained state survives, same is fast and opp mispredicts at every site.
- If state were cleared, same and opp would both fall to the "uncorrelated" level. That level is the
  `UNTRAINED` same value or the pollution control.
- So for direction and indirect, a falling opp value marks clearing, and that signal does not depend
  on cache effects.

Mean cycles. n=12 per cell for s2c, n=20 for s2d (2 training polarities x R reps; the warm-up rep is
discarded).

### Direction predictor: 32 random conditional branches (d32)

Data from s2c `results/s2c/gem5_S2_179788520017884` run 2 and s2d `results/s2d/gem5_S2_179788528327705` runs 1 and 7.

| action | same | opp | opp−same |
|---|---|---|---|
| none (s2c / s2d / s2d seed2) | 53 / 35 / 35 | 422 / 433 / 433 | 369 / 398 / 398 |
| fence.i x1 / x8 / x64 (s2c) | 60 / 50 / 60 | 416 / 421 / 417 | 356 / 371 / 357 |
| fence.i x1024 (s2d) | 36 | 433 | 398 |
| fence rw,rw x1 / x64 | 60 / 58 | 417 / 415 | 357 / 357 |
| nop x64 / x4096 | 56 / 58 | 418 / 420 | 362 / 362 |
| getpid x1 / x16 (s2c) | 56 / 63 | 417 / 412 | 361 / 349 |
| getpid x64 vs empty 16-iter loop (s2d) | 46 vs 43 | 426 vs 429 | 380 vs 386 |
| sched_yield / write0 / brk0 / clock_gettime | 54 / 58 / 56 / 67 | 418 / 418 / 418 / 413 | 363 / 360 / 362 / 346 |
| combo (s2d) | 41 | 428 | 387 |
| nop x16384 (s2d) | 147 | 439 | 292 |
| snprintf (partial control) | 179 | 293 | 114 |
| ras_garbage32 (32 unreturned calls) | 111 | 363 | 252 |
| **pollute_dir4k (positive control)** | 237 / 242 | 244 / 235 | **7 / −7** |
| **pollute_jc2048 (positive control)** | 231 | 239 | **9** |
| UNTRAINED (fresh pattern, no training) | 224 / 232 | — | — |

- The mispredict cost is about 12 cycles (398/32).
- Every tested action leaves opp at the fully-trained-wrong level (412–439). It would drop to about
  230 if the state were cleared.
- The same pattern holds in three more tests:
  - d16, 16 sites: s2c run 1 and s2d run 6. none: 27 / 223. Every action: same 26–30, opp 222–224.
    Pollution: 126 / 129.
  - z32, 32 sites all-taken vs all-not-taken (bias only): s2c run 3 and s2d run 2. none: 42–64 /
    415–433. Every fence, nop and syscall action: same 41–70, opp 409–433. Pollution: same = opp.
  - Reversed action order (s2c run 8) and TRAIN=4 (s2c run 9): unchanged.

### Indirect predictor: 32 `jalr` sites, each with two possible targets (i32)

Data from s2c run 4 and s2d run 3.
- **Trained:** none gives same 80–83, opp 277–278. UNTRAINED gives 275–284.
- **Tested actions:** every fence, nop and syscall action gives same 75–95 and opp 262–294.
- **Partial disturbance:** pollute_dir4k gives same 137–146, i.e. heavy conditional-branch activity
  does disturb it. nop x16384 gives 163.
- **No effect from jump pollution:** pollute_jc2048 gives 86, so this predictor is separate from the
  BTB.

### BTB: chain of 32 direct `j` (j32)

The reference is "trained, then evicted by a 2048-jump chain" = 137 cycles.

Data from s2c runs 5–6 and s2d run 4:

| action | j32 | j64 |
|---|---|---|
| none | 32–37 | 68 |
| fences, nops ≤4096, syscalls | 34–50 | 67–77 |
| combo | 34 | — |
| snprintf | 73 | 140 |
| nop x16384 | 102 | — |
| evicted reference | 137 | 261 |

### RAS: 4 returns timed after the action runs at the bottom of a depth-4 call chain

Data from s2a run 8, s2c run 7 and s2d run 5.
- Every fence, nop (≤4096) and syscall action: 18–19.5 cycles, identical to none.
- Positive controls work:
  - 32 calls without returns (RAS overflow): 56.5.
  - snprintf (deep library calls): 58.
  - nop x16384: 39.5 (I-cache).
- Return targets alternate between two call sites per parity, yet same = opp. So the returns are
  predicted by the RAS, not by the BTB.

### Why the first attempt failed, and the capacity sweep

s2a used 1024 and 256 sites (runs 5, 6, 9): there was no same/opp difference.

s2b (`results/s2b/gem5_S2_17978851032302`) showed why. Taken conditional branches miss in a
limited-capacity target structure:
- Taken conditional branches 16 B apart: fast up to 32 taken, slow at 64.
- `j` chains 8 B apart: fast up to 64, slow at 128.

Every taken branch beyond that limit mispredicts no matter how it was trained, so the test was
redone with 16 and 32 sites. s2a's indirect and RAS data agree with the later jobs.

## Method and caveats

**Alternative explanations ruled out**
- *The action itself costs cycles:* the timer starts after the action.
- *I-cache flush by `fence.i`:* the s2a mid block shows no slowdown, and opp, which is a
  predictor-only signal, is unchanged.
- *Order or carry-over effects:* reversed order and a fresh random pattern every trial give the
  same results.
- *Insufficient training:* TRAIN=4 is identical to TRAIN=16.
- *Seed dependence:* three seeds give the same results.
- *Syscall loops:* the slight rise with `getpid` x64 and the combo also appears with an empty
  16-iteration loop. It comes from the loop branch, not the syscall.

**Caveats**
- This is gem5 SE mode. System calls are emulated by the simulator and no kernel code runs on the
  simulated core. "Syscalls don't disturb predictors" therefore means the trap itself leaves the
  predictor alone; a real kernel's own branches would add pollution.
- `riscv_flush_icache` (259) is not implemented, so it is UNDETERMINED.
- For nop x16384 and for the BTB, I-cache effects cannot be fully separated from predictor effects.
  For direction and indirect, the unchanged opp value shows the trained state survived.
- Whether pollution erases the direction counters themselves, or only BTB targets, is not separated
  for taken branches. In z32, after jump-chain pollution, all-not-taken stays fast and all-taken
  mispredicts, which fits BTB-target loss. Either way, pollution is a control, not one of the tested
  actions.
- Partial effects below about 1 mispredict (about 12 cycles) cannot be resolved; the spread within
  cells is up to about 15–25 cycles.

Jobs used: 4 (s2a, s2b, s2c, s2d).
