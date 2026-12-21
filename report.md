# R5: Does direction-predictor state decay with time alone, and what do interfering branches do? (gem5 O3, target `alpha`)

## Answer

- **Does it decay with time alone: NO.** I trained 256 static conditional branches (random fixed pattern P). Then I waited up to **43.6 million cycles** running branch-free straight-line code. After the wait, the branches were predicted exactly as well as with no wait: 1137 vs 1138 cycles for P, 2336 vs 2337 for the inverted pattern ~P (jobs g03, g05), and repeat runs gave the same numbers. The *strength* of the trained state did not decay either. A "flip twice" test (run ~P two times in a row after the wait) gave 2796 → 2609 cycles after 43.6M cycles and 2796 → 2608 with no wait. If counters had relaxed toward weak, the second ~P run would have been much faster after the wait. I tested waits of 0.2M, 1.1M, 4.7M, 10.7M and 43.6M cycles. Nothing longer was tested: `nanosleep` is unimplemented in this SE setup.
- **Effect of interfering branches: they destroy trained state.** The damage depends on how many *distinct* static branches intervene, and on how their PCs map onto the predictor's tables. How often they execute does not matter, and neither do their directions or the global history they leave behind.
  - **Count of distinct branches:** about 16 to 64 cause almost no loss (0.5–7% of a full flip in timing). 256 cause partial loss (5–24%). **About 1024 distinct branches executed once saturate the effect.** Running 16384 distinct branches, or repeating them 4 to 8 times (up to 131k branch executions), does no more damage than 1024 run once.
  - **Repetition and history:** one static branch run 30,000 times in a loop (which fills global history with a loop pattern) has **no effect** (+11 cycles, about 1 mispredict).
  - **Directions:** all-taken, all-not-taken and random interfering branches do about the same damage.
  - **Layout (PC mapping) sets the size of the effect.** Interference code with an 18-byte stride erases the trained state *completely*: after it, P and ~P are predicted equally badly (0.56 vs 0.44 of the full-flip cost, where 0.5 means no information left). Strides of 12 and 20 bytes erase about 60–75%, and a 16-byte stride only about 35%. This shows the loss comes from destructive aliasing or capacity eviction in PC-indexed tables, not from any decay mechanism.
  - **Recovery:** state lost this way comes back after one more execution of the trained pattern.
- Side finding (not asked): when the probe branches sit on a power-of-two stride of 16 or 32 bytes, the predictor could not learn them at all. Block time then grew linearly with the number of taken branches (about 11 cycles each), whatever the training. This is a PC-indexing or aliasing artifact, and all the measurements above use 12- or 20-byte strides, where training works.

## Evidence

Timing uses `rdcycle`. It behaves like a cycle counter: deterministic, and repeated runs give identical values to the cycle. The probe is a block of 256 conditional branches (`lbu; addi; bnez; addi`), each with a fixed direction from pattern P (117 not-taken / 139 taken). Each trial trains P 16 times, runs one "slot" (wait and/or interference), then times the measured execution(s). The only thing that differs between conditions is the *data* (the pointer-chain target or the interference count). The control flow and the global-history path are the same for training and measurement. Per-mispredict cost is about 5–8 cycles: P costs about 755–1150 cycles and ~P (all 256 mispredicted) about 2300–2800, depending on the build.

### Time alone (branch-free waits)

The wait is one unrolled chain of 262,144 dependent loads with no branches. The chain's data footprint (1 cycle / 1 MB / 32 MB) sets the wait length. A branch-free "rewarm" (loads over the probe's code and data) follows the wait, so that cache misses do not hide the mispredict penalty.

`results/g03/gem5_R5_17978767308220/log.txt`, run `long_rvc_rw`:

| wait (cycles, measured) | P (trained) | ~P (inverted) | Q (random) |
|---|---|---|---|
| 786,636 (hot chain, baseline) | 1138, 1138 | 2337 | 1716 |
| ~4,736,000 (1 MB chain) | 1137, 1138 | 2336 | 1714 |
| ~43,565,000 (32 MB chain) | 1137, 1137 | 2336 | 1714 |

`results/g05/gem5_R5_17978772241343/log.txt` (A = first measured run, B = immediate second run; 2 reps each, identical):

| combo (A then B) | wait 0.79M cycles: A / B | wait 43.6M cycles: A / B |
|---|---|---|
| P, P | 1150 / 1150 | 1150–1153 / 1150–1153 |
| ~P, ~P (strength probe) | 2796 / 2608 | 2793–2796 / 2609 |
| P, ~P | 1150 / 2796 | 1151–1153 / 2796 |
| ~P, P | 2796 / 1216 | 2793–2796 / 1216 |
| Q, Q | 1868 / 1834 | 1866 / 1834 |

The four 64-branch segment times (see the logs) are also identical, to within 3 cycles, across waits.

Earlier, independent build (g01, `results/g01/gem5_R5_17978759983537`): with a 1.1M-cycle wait, P = 1126 vs 1107 at baseline, and ~P = 2337 vs 2572–2680. Its 10.7M-cycle wait could not tell P from ~P (all about 5640): a cold-cache artifact, since the code was evicted to DRAM. The rewarm step fixed this in g03/g05.

### Interfering branches

Interference is M distinct static branches (an unrolled block, entered at an offset), run r times in the slot. Normalized loss is (A_P − base) / (A_~P,none − base), where 0 = fully retained and 0.5 = no information (state erased). Values are from rep 2 (rep 1 is identical apart from the first cold trial).

| interference | g05 16B stride | g06 16B | g06 20B | g06 12B | g06 18B |
|---|---|---|---|---|---|
| none (A_P / A_~P) | 755 / 2790 | 801 / 2769 | 757 / 2780 | 790 / 2769 | 768 / 2791 |
| M=16, r=1 | 0.005 | – | – | – | – |
| M=64, r=1 | 0.03 | 0.04 | 0.07 | 0.06 | 0.05 |
| M=256, r=1 | 0.05 | 0.045 | 0.18 | 0.20 | 0.24 |
| M=1024, r=1 | 0.19 | 0.18 | 0.35 | 0.30 | **0.56** |
| M=4096, r=1 | – | 0.18 | 0.35 | 0.37 | 0.56 |
| M=16384, r=1 | 0.19 | 0.18 | 0.35 | 0.37 | 0.56 |
| M=16384, r=4 (g06) / r=8 (g05) | 0.19 | 0.18 | 0.35 | 0.37 | 0.56 |
| 1 branch × 30000 (loop) | 0.005 | – | – | – | – |

- With the 18B stride and M ≥ 1024, ~P gives A = 1653, i.e. 0.44. Since P is at 0.56 and ~P at 0.44, both sit near 0.5: the trained direction is gone.
- The extra cycles are spread over all four 64-branch segments of the probe, not bunched at the start. That rules out a history-prefix effect.
- Biased interference (`results/g03/gem5_R5_17978767308220`, run `intf_bias_rvc_rw`, 16B stride): all-not-taken and all-taken interference give 1189 (M=256) and 1228–1237 (M ≥ 4096). Random interference (run `intf_rand_rvc_rw`) gives 1189 and 1228 for the same cases. Single-branch loops of 1000 or 30000 iterations give 1013, the same as no interference (1013).
- Recovery: the second run B after interference is close to baseline, e.g. 18B stride: 958–1014 vs 768, and 16B stride: 790–835 vs 755–801.

### Layout control (side finding)

`results/g03/gem5_R5_17978767308220`, runs `d_*`, with probe-branch stride 12/20 (works) vs 16/32 (fails):

| probe stride | steady P | ~P | Q | notes |
|---|---|---|---|---|
| 12B (rvc) | 1013–1024 | 2310–2679 | 1696–2119 | predictor learns |
| 20B | 1012 | 2322–2679 | 1719–2104 | predictor learns |
| 16B | 1805 | 1562 | 1782–1805 | time ≈ 11.1 × (#taken) + c; training irrelevant |
| 32B | 1906 | 1652 | 1906 | same as 16B |

g02 (`results/g02/gem5_R5_17978762284427`) used the 16B stride by accident. That is why it showed no P/~P contrast, and it is not used as evidence for either question.

## Method and caveats

- **Design.** Measurement and training run the same branchless C driver loop. GCC output was checked: the only branch is the loop back-edge, and the pattern, chain and interference parameters are picked arithmetically. Each wait is one straight-line function call, so the branch sequence (and the global history) going into the measured block is the same with and without a wait. Only elapsed time differs.
- **Controls.** ~P (all mispredicted) and Q (random) were run in every condition. These show the measurement can still detect mispredicts. A "P then P" and "~P then ~P" pair separates retained direction from retained strength. Flipped-k calibration patterns were also run (not monotone in k because flips also change global history, so they are used only qualitatively). Every condition ran in at least 2 repetitions, in different orders. The simulator is deterministic, and repeats agree to the cycle except for the first, cold trial of a run.
- **Alternatives ruled out.**
  - Cache eviction during long waits masking mispredicts: fixed by the rewarm step and checked with ~P.
  - Global-history pollution as the cause of interference loss: a 30k-iteration loop has no effect, and the loss is spread evenly over the probe.
  - Interference direction as a factor: all-T, all-NT and random do the same damage.
  - Execution count as a factor: r = 1, 4 and 8 give the same result.
- **Uncertain.**
  - "Time" means up to 43.6M simulated cycles of branch-free execution, including heavy DRAM traffic. Longer or idle periods were not reachable (`nanosleep` is unimplemented; there are no other idle mechanisms).
  - The exact table sizes, indexing and predictor type are UNDETERMINED. The saturation point of about 1024 distinct branches and the strong stride dependence point to PC-indexed tables shared by aliasing, with capacity on the order of 1–2K entries for the relevant component. This is an inference, not a measurement of size.
  - The size of the interference effect depends on code layout. Only the qualitative conclusions (it grows with distinct branches, saturates by about 1024, can reach total erasure, and is independent of repetitions and directions) are robust.
- **Jobs used:** 6 of 10 (g01, g02, g03 [build failure], g03, g05, g06).
