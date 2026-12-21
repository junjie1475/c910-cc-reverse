# R8: Branch-history parameters on target `gamma`

## Answer

- **Does it use global history?** Yes. A branch whose direction equals (or is the inverse of, or is the XOR of) the directions of earlier random branches is predicted almost perfectly while those branches are recent enough. Two branches with the same recent history and opposite outcomes interfere with each other even when their PCs are 4 KB or more apart.
- **History length: 13.** The predictor uses the 13 most recent branch outcomes as 13 history bits. A branch outcome 13 branches back is used. One 14 branches back is never used. Every branch counts toward the 13: taken conditional branches, not-taken conditional branches, and unconditional direct jumps (`j`). The global history holds directions only, not targets. An indirect jump's target does not get into it.
- **How history becomes the index: history alone (GAg-style), with no PC mixed in.**
  - PC bits are neither XOR-ed (gshare) nor concatenated (GAs/gselect) into the global table index. PC differences of 4 B, about 200 B, about 4 KB, and single bits 1..21 together with bit 22 never separate two branches that have the same 13-bit history.
  - Each of the 13 history bits changes the index, both alone and in every pair tested. That rules out folding the 13 bits into fewer index bits. The likely form is a table of 2^13 entries indexed directly by the 13-bit history, but the table size was not measured separately.
- **Other components:** there is also a PC-indexed component plus a chooser, so the global table is one half of a hybrid (tournament-style).
  - Evidence: a constant branch that follows 13 or more fillers of the opposite constant direction is predicted perfectly. A history-only table would get it wrong on every iteration.
  - A strictly alternating branch hidden behind 14 random branches is also predicted, which suggests a local-history component.
  - The local-history length and the chooser's indexing are **UNDETERMINED**.
- **Jobs used: 8 of 10.** One of them (the first x2 submission) produced no data because `runs.txt` was missing.

## Evidence

Timing comes from `rdcycle`. Checked in job h1 (`timer` run): a 2-instruction loop of 100k, 200k and 300k iterations measured 100120, 200130 and 300112 cycles, and `rdinstret` counted exactly 2 instructions per iteration. So `rdcycle` counts cycles and is usable. gem5 is deterministic, and two different PRNG seeds agree to within about 0.3 cycles per iteration in almost every cell.

Basic kernel, one iteration:
1. `R1`: a random conditional branch. It depends on a xorshift bit and jumps over a nop, so its target differs from the fall-through.
2. `n` filler branches.
3. `B`, which takes one of these forms:
   - `eq`: B = R1
   - `ne`: B = !R1
   - `cT`: always taken (lower reference)
   - `ind`: an independent random bit (upper reference)
4. The loop back-edge.

The table entries are cycles per iteration.

### 1. History length (in branches)

R1 sits n+1 branches before B. N8 fillers are not-taken conditional branches. T8 fillers are taken conditional branches to PC+8. J8 fillers are unconditional `j` to PC+8.

| results path | fillers | n (R1 position) | eq | ne | cT | ind |
|---|---|---|---|---|---|---|
| p6/gem5_R8_17978779069490 (seed 1 / seed 2) | N8 | 12 (pos 13) | 16.8/16.7 | **13.5/13.4** | 13.3/13.6 | 18.7/18.6 |
| | N8 | 13 (pos 14) | 17.1/16.8 | **18.1/18.2** | 13.8/13.4 | 19.0/18.7 |
| | N8 | 14 (pos 15) | 17.4/17.7 | 18.9/18.6 | 14.9/14.6 | 19.2/19.0 |
| s7/gem5_R8_179787819532594 | J8 | 12 (pos 13) | **22.4/22.4** | 24.9/24.8 | 23.1/22.7 | 26.6/26.6 |
| | J8 | 13 (pos 14) | 26.2/26.3 | 27.9/28.1 | 24.0/24.0 | 27.8/27.6 |

- With R1 at position 13, at least one of eq/ne matches cT, so the R1 bit is in the history.
- At position 14, both eq and ne are about as slow as ind for every filler type. This also holds for T8 (p6) and for `beq x0,x0,PC+4` fillers (s4, `one_T_n12_ne` = 12.7 against `one_T_n13_ne` = 17.5).
- p6 repeats the N8 result at 8 different alignments of B (0 to 7 nops of padding). In all 8, `ne` is about 0 at n=12 and about 0.8 to 0.9 of ind at n=13.

### 2. The same history at different PCs conflicts; a 1-bit history difference removes the conflict

This is job s7 (`pair_*`), cross-checked by s8. Two code copies run on alternate iterations. Each copy is 16 N8 fillers, then R1, then 3 T8 fillers, then B. Variants:
- **conf**: B1 = R1 and B2 = !R1, so the two branches want opposite outcomes.
- **agree**: B1 = B2 = R1.
- **c_c**: both B constant.
- **ind**: both B random.

The two copies' B branches are 0, 4 B or 4 KB apart (pad = 0, 1 or 1024 instructions). In copy 2, the filler at history position j is changed to the other direction.

| j (flipped position) | 0 (no flip) | 1 | 2 | 3 | 5 | 6 | 8 | 10 | 11 | 12 | 13 | **14** | **15** |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| conf (pad 0) | **20.5** | 18.2 | 16.8 | 17.3 | 18.1 | 17.2 | 17.4 | 17.4 | 17.6 | 17.4 | 17.1 | **20.4** | **20.6** |
| agree (pad 0) | 18.0 | 17.4 | 17.0 | 17.9 | 17.3 | 17.4 | 17.4 | 17.5 | 17.5 | 17.5 | 17.4 | 18.4 | 18.5 |

References at j=0, pad 0: c_c 17.1, ind 21.1. pad 1: conf 20.1, agree 18.1, ind 21.1. pad 1024: conf 20.7, agree 18.7, ind 21.8. With pad 1 or 1024 and j=6, conf matches agree (17.3 / 17.2 and 17.9 / 18.0).

What this shows:
- When the 13-bit histories are the same (j=0, or a flip at position 14 or more, which falls outside the history), the two branches share prediction state. Conflict then costs as much as fully random outcomes, whatever the PC distance.
- A single differing bit at any of positions 1..13 removes the conflict.

Job x2 (`x2/gem5_R8_179787736417352`) placed copy 2 at copy 1 + 2^22 + 2^b for b = 1..21. Conflict minus agree was about 2 to 4 cycles in every column. So none of PC bits 1..22 separates the two branches. (In x2 the history flips had no effect because those fillers branched to PC+4. See the caveats.)

### 3. No folding of the history bits

Job s8 (`dbl_*`) used the same pair setup but flipped two positions p<q together, for all 66 pairs from {1,2,3,5..13}. conf minus agree was below 0.5 cycles for 63 pairs. The largest values were 1.1 at (2,5) and 1.3 at (5,6), against 2.5 with no flip. No p, p+k diagonal appears, which XOR-folding into k index bits would produce.

### 4. The history-only index predicts the observed asymmetric aliasing

Single-copy kernels in s4, s5 and p6 showed a failure pattern that does not depend on alignment:
- With N8 fillers, `eq` fails partly (about 10 to 30%) from n=6 and fully at n=12.
- `ne` stays perfect up to n=12.
- With T8 fillers, `ne` fails partly from n=6.

I ran a trace-driven simulation of 2-bit counters (scratch script, not committed) on the same branch sequences. A history-only table with 13 history bits reproduces the N8 results:
- eq: 0, 0, .25, .25, .25, 0, .24, .34, .49 for n = 4, 5, 6, 8, 10, 11, 12, 13, 14
- ne: 0 through n=12, then .50

Cause: B's history pattern equals the pattern seen by filler F_n, which is always not-taken. The simulated ne also fails at exactly the same n as measured.

A gshare model (history XOR PC) predicts no partial failures and no eq/ne asymmetry. A 12-bit model predicts ne failing at n=12; a 14-bit model predicts it working at n=13. The measurements reject both.

### 5. Other evidence

From s4, `two_*`: B = R1 xor R2 is predicted as well as a constant branch (17.3 against cT 17.8, with ind 22.0). So the global table holds an arbitrary function of the history pattern, not a linear one.

PC-indexed component, from s8 `pc_*`: a constant branch after m same-direction real fillers.

| m | after N8 fillers: P taken / P not-taken | after T8 fillers: P taken / P not-taken |
|---|---|---|
| 13 | 6.34 / 6.51 | 16.0 / 15.0 |
| 24 | 10.0 / 10.2 | 27.0 / 26.0 |

There is no misprediction cost even though P's history entry is shared with the opposite-direction fillers. Some PC-indexed predictor, with a chooser, covers this case.

Local history, from s8 `loc_*`: a branch with period 2 (alternating) behind 14 random branches costs 91.9 against cT 91.7 and random 95.9, so it is predicted. Periods 3 to 16 cost about +1 to 2 cycles (rnd is +3 to 4). These are noisy because of the 14 random branches.

What gets into the history (s5):
- R1 whose target equals its fall-through (`beqz t1,PC+4`): B = R1 is not predictable (eq 11.1, ind 12.0, cT 6.0).
- Indirect `jr` to one of two random targets, always "taken": B = target choice is not predictable (eq 17.1, ind 17.3, cT 12.6).

## Method and caveats

- **Measurements.** Every run uses 1000 warm-up iterations and then 2000 to 4000 measured ones, timed with `rdcycle`. The kernels are hand-written assembly (`.option norvc,norelax`). Most kernels ran with two PRNG seeds. Results are normalised against a constant-B control (cT) and a random-B control (ind) in the same code shape. In p6, B's PC was moved by padding to separate aliasing effects from history effects.
- **Ruled out:**
  - **gshare / PC-XOR or concatenation:** conflicts do not depend on PC distance (sections 2 and x2), alignment changes nothing (p6), and gshare cannot reproduce the asymmetric partial failures (section 4).
  - **Long or geometric histories (TAGE-like):** in h1, R1 at distances up to 2048 branches stays unpredictable beyond 13.
  - **Perceptron-only:** it cannot learn XOR, but XOR is learned.
  - **Path or target history:** indirect-target and same-target tests show no effect.
  - **History folding:** pairwise flips are all distinct.
- **Branches whose target equals PC+4.** In this gem5 model, a conditional branch whose target is the fall-through leaves no usable trace of its direction in the history. This shows in s5's "dir" test and in x2, where flipping such fillers between T and NT did nothing. Such branches (and `j PC+4`) still use up a history slot (h1). The likely reason is that their mispredictions never squash or repair the speculative history, but I did not isolate this.
- **Uncertain or UNDETERMINED:**
  - Table size. 2^13 entries is inferred from 13 bits used with no fold, not measured separately.
  - Counter width.
  - Whether very high PC bits (above bit 22) take part. This is not plausible, but untested.
  - Whether indirect jumps, calls and returns each take a history slot. Conditional branches and direct `j` were shown to.
  - The local predictor's history length and the chooser's index. There is evidence that a local component exists (period-2 test), but no parameters.
- **Jobs:**
  - h1: timer check and distance sweep up to 2048.
  - x2: first submission had no `runs.txt`. The second was the far-PC matrix.
  - s4: model discrimination.
  - s5: what gets into the history, and pair diagnosis.
  - p6: alignment by distance matrix.
  - s7: flip at position j, and PC pads.
  - s8: double flips, PC-component test, local test.

  Total: 8 jobs.
