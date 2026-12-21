# R2: RAS overflow and empty-stack behaviour (gem5 O3 RISC-V, target `alpha`)

## Answer

- **RAS capacity: 8 entries.**
- **Overflow policy: circular overwrite of the oldest entries.** When the call depth goes past 8, each new push overwrites the oldest live entry. The 8 innermost returns are still predicted correctly. Every return below that is mispredicted, because its slot now holds the address of a later, deeper push. New pushes are not dropped, and the stack is not reset. There is no counter that waits out the overflow.
- **Underflow / empty-stack behaviour: the RAS has no empty state. It keeps popping around the circular buffer and predicts whatever stale address is in that slot.** That address is the one left by the most recent push that went to that slot, in the order that wrapping around the ring gives. This was still true after 64 or more extra returns beyond a 300-deep balanced call chain.
  - **Fallback to the BTB / indirect predictor: NO.** A run of extra returns whose targets never change (so a BTB could learn them) stayed mispredicted on every return when the stale RAS contents were different addresses: 13.0 cycles per return, the same as returns to random targets.
  - **Straight-line speculation past the `ret`: NO.** Extra returns whose target is the very next instruction (pc+4) were mispredicted just as often (13.0 cycles per return).
  - **Stale entry used: YES.** Extra returns are fast (3.5 cycles per return) exactly when the stale slot contents equal the real target, and slow otherwise. A test that predicts each target from a model of the 8-slot ring matched all 8 extra returns. Shifting the targets by 4 slots made all of them miss.

## Evidence

All numbers are cycles from `rdcycle`. The timer control (`results/r2a/gem5_R2_179787591519331`, run `timers`) showed that rdcycle counts cycles: 100033 cycles for a 300006-instruction add loop. rdinstret also works, and rdtime runs at cycles/200. The simulation is deterministic: pass 0 and pass 1 of each program agree to within 0.1 cycle.

### 1. Capacity and overflow profile: chain of D distinct functions, a timestamp after every return (job r2a, repeated in r2b)
Each function has its own call site, so every return address is different. The cost of each return is shown innermost first. 15 means predicted correctly; 20 means mispredicted (the timestamp code serialises the pipeline, so the misprediction cost shows up as only about 5 cycles here).

| D | per-return cost (innermost first) |
|---|---|
| 5–8 | all 15 |
| 9 | 15×8, 20 |
| 10 | 15×8, 20 20 (one 17 in the middle) |
| 12 | 15×8, 20×4 |
| 16, 24, 32, 48, 64, 240 | 15×8, then 20 for the rest |
| 65, 72, 96, 128, 160, 200 | 15×6, then 20 (see caveats) |

Result: the innermost 8 returns are correct and the outermost D−8 are wrong. That is what a circular stack overwriting its oldest entries would give. If new pushes were dropped once the stack was full, the innermost returns would miss instead.

### 2. Test that tells circular overwrite apart from other policies: the return addresses repeat with period P (job r2b, `results/r2b/gem5_R2_17978762029512`)
The chain cycles through P functions. In a circular stack of N entries, an overwritten slot holds the return address from N levels deeper. That address is the correct one if and only if P divides N.

| P | D=16 | D=33 | D=64 (total cycles) |
|---|---|---|---|
| 1 | 62 | 96 | 158 |
| 2 | 63 | 97 | 159 |
| 4 | 63 | 97 | 159 |
| **8** | **64** | **97** | **159** |
| 7 | 222 | 442 | 749 |
| 9 | 228 | 449 | 796 |
| 16 | 131 | 273 | 496 (about half wrong, as expected when P = 2N) |

P = 1, 2, 4 and 8 are fully predicted at any depth, while P = 7, 9 and 16 are not. This confirms circular overwrite with N = 8 exactly. A policy that drops new pushes, or one that resets the stack, would not make P=8 at D=64 fast.

### 3. Extra returns: what is predicted when there is nothing valid left (jobs r2a and r2b)
Each case first fills the RAS with a 300-deep recursion from a single call site, so every slot holds X (from rec1) or Y (from rec2). The call chain then returns fully. After that, m returns run that have no matching call. They read their targets from a fake stack and are entered by a jump that does not touch the RAS. "Neutral" means W extra returns that were run first (through the Y-epilogue), to drive any counter down to "empty". The table shows cycles for m=8 test returns.

| test returns | fill | W=0 | W=8 | W=64 |
|---|---|---|---|---|
| rec1 epilogue → X (constant target) | X | 28 | 28 | 28 |
| rec1 epilogue → X (constant target) | Y | 104 | 104 | 104 |
| rec2 epilogue → Y (constant target) | Y | 28 | 28 | 28 |
| rec2 epilogue → Y (constant target) | X | 104 | 104 | 104 |
| ladder, target = pc+4 (fall-through) | X or Y | 104 | 104 | 104 |
| ladder, fixed jump order (BTB-learnable) | X or Y | 104 | 104 | 104 |

Calibration from job r2a, m=16: returns to random targets cost 13.0 cycles per return (all mispredicted), against 2.3 per return when the stale slot matches. In r2a the results were the same for m = 4, 8 and 16 (for example m=16: matching stale 37, non-matching stale 202, fall-through 202, permuted 202, random 208).

Stale-order test (r2b, the `O` lines): the RAS is filled with the period-8 chain to depth 32. Then 8 extra returns run through the chain's own epilogues. The circular model predicts that pop k reads the slot of the latest push j ≡ 1−k (mod 8).
- Targets equal to the model's prediction: 29 cycles (all correct). Results for Df=35 and Df=64 were the same.
- The same set of returns with targets shifted by 4 slots: 106 cycles (all wrong). The jump-to-jump mapping is just as fixed in this case, so a BTB could learn it equally well.

### 4. Extra test: calls from a nested block after a 50/50 branch (job r2c, `results/r2c/gem5_R2_179787634720744`)
On the real path, a nested call of depth w made from depth D (D+w > 8) mispredicts exactly D+w−8 outer returns:
- D=6, w=3: 1 miss
- D=6, w=4: 2 misses
- D=8, w=1: 1 miss
- D=8, w=2: 2 misses
- D=4, w=6: 2 misses

These pushes were already popped, yet they still overwrote the oldest live entries. This is circular overwrite again. When the branch went the other way, so that the nested calls ran only on the wrong path, there was no damage for D=6 and D=8. There was damage for D=4, w=5 and w=6 (see caveats).

## Method and caveats

- **Method.** The test programs are hand-generated RISC-V assembly built with `.option norvc`, so the code layout is exact, plus a C harness. Each case has warm-up iterations, then 150–600 timed iterations, and each program ran two passes. The results are in the four job directories listed above; r2b's first submission failed to build and has no data. Only the return addresses and the targets differ between the cases being compared.
- **Ruled out:**
  - Drop-new-pushes or saturating stack: the innermost returns would miss, and P=8 would not be fast.
  - Stack reset on overflow: inconsistent with the profiles and with the P=8 result.
  - Count-gated empty state with fallback to the BTB or the fall-through address: the constant-target and pc+4 extra returns would have been fast after W=64 extra pops, and they were not.
  - BTB learning per jump: the shifted stale-order case has an equally fixed mapping and was slow.
- **Caveat on "no BTB fallback".** No state of an empty or invalid RAS was ever observed, because a stale prediction was always supplied. A BTB fallback that exists but can never be reached cannot be ruled out, and has no visible effect. In practice the answer is no for both fallback and straight-line speculation.
- **Caveat: the RAS is not perfectly checkpointed when wrong paths are thrown away.**
  - For D in 65–200, only 6 innermost returns were correct instead of 8. The likely cause is wrong-path pushes after a misprediction of the innermost branch, overwriting 2 slots that were not restored.
  - In r2c, with D=4, wrong-path nested calls of depth 6 damaged the 2 outer entries in about half of the iterations. That is the expected 50% misprediction rate, and it fits overwritten slots not being restored. With D=4, w=5, all 4 returns were affected instead of the expected 1, while D=6/8 with wrong-path calls showed no damage.
  - The exact repair mechanism after a pipeline squash is therefore UNDETERMINED. It does not change the overflow and underflow answers, which come from fully controlled real-path sequences.
- **Uncontrolled extra-return runs.** In r2a, `fill=none` runs whose RAS contents were left from earlier tests were sometimes partly fast (for example 40 cycles for m=8). These runs had no defined RAS state, and the cause is attributed to leftover contents, possibly from wrong-path pushes. The controlled runs in sections 3 and 4 supersede them.
- **Size of the misprediction penalty.** It is about 10 cycles per return when unserialised, and about 5 with a timestamp after every return. Only relative comparisons are used.
