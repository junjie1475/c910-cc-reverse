# R8: Global branch history length and how it is folded into the index (TH1520 / C910)

## Answer

- **History length: 22 conditional branches.** The direction predictor can use the outcome of a branch up to 22 conditional branches before the predicted one (distance 1..22). At distance 23 and beyond the correlation is lost in all 7 code layouts tested.
  - Each conditional branch adds one entry, taken or not-taken (not-taken fillers count the same as taken ones).
  - Unconditional `j` does **not** enter the history.
  - In some code layouts distance 22 (and also 2 or 14) is lost. This depends on the PC layout (aliasing), not on the history length.
- **Indexing/folding: XOR folding with a 12-branch period (not concatenation, not plain truncation).**
  - Outcomes at distances p and p+12 (shown cleanly for p = 5..10, i.e. pairs (5,17) through (10,22)) land on the same index bit, combined by XOR.
  - Signature at Δ=12, with x1 at p and x2 at p+12 both random:
    - B = x1 is lost (+0.50 mispredicts/iter), and B = x2 is lost the same way (symmetric).
    - B = x1⊕x2 is perfectly predicted (+0.00).
    - B = x1∧x2 costs +0.25.
  - That is exactly what an index that sees only x1⊕x2 gives. Truncation would also lose x1⊕x2, and OR-merging would give 25/25/0.
  - At Δ=11 and Δ=13 there is no collision (for p ≥ 6).
  - This is consistent with a 22-bit history folded as h[1..12] ⊕ h[13..22] into a ~12-bit value.
  - The Δ=12 pattern is the same at 16, 32 and 64 B branch spacing and with a 0x7a0 code offset, so it comes from the history, not from the PC.
- **Irregular parts (UNDETERMINED):**
  - Distances 15 and 16 never give usable correlation, in any of the 7 layouts or either filler context. So those history bits do not reach the index usefully. One possibility is that they enter the hash twice and cancel. Measured: distance 16 sometimes shows a partial result (+0.37 instead of +0.50), and distance 24 shows the same partial value in the slot-offset layouts.
  - The pairs (1,13) and (2,14) do **not** show the Δ=12 collision.
  - So the fold is not a plain 12-bit XOR of chunks over positions 1..16. The exact hash for positions 1–4 and 13–16 is UNDETERMINED.
  - Some PC bits or a tag clearly take part, because some aliasing (positions 2, 14, 22, and ~25% partial collisions at Δ=±1) moves with the code layout. Exactly which PC bits, and whether there are tags or several tables, is UNDETERMINED.

## Evidence

Metric: user-mode `branch-misses` per loop iteration, read with `perf_event_open` (PERF_COUNT_HW_BRANCH_MISSES; it works on this kernel). Each run is 1M iterations (min of 3) or 200k iterations (min of 2) for the grids. Each iteration has one random branch A (outcome x1 from a 512 KiB random byte array), then fillers, then the measured branch B (outcome = f(x1[,x2])). Expected values: A alone costs 0.50, and B costs 0 if predictable or 0.50 if not. Total 0.50 means B is predicted, 1.00 means B is lost (+1 more when a second random branch x2 is present; grids are shown as loss = misses − 1.0, in %). Control: the same code with all-zero data gives ≤0.0023 misses/iter in every variant. A 32-filler always-taken prefix isolates each iteration from the previous one.

### 1. Distance sweep, single A, 32 B-aligned fillers (misses/iter ×100; 50 = predicted, 100 = lost)
results/j3/t179784141725636/j3A.txt and results/j5/t179785877532050/j5A.txt

| dist            | 1 | 2 |…| 13 | 14 | 15 | 16 | 17..21 | 22 | 23 | 24 |
|-----------------|---|---|-|----|----|----|----|--------|----|----|----|
| T fillers al32  |50 |100|…| 50 | 50 |100 |100 | 50     | 50 |100 |100 |
| N fillers al32  |50 | 50|…| 50 |100 |100 |100 | 50     |100 |100 |100 |
| T al32 +4/+8/+12 B slot offset | 50 | 50 |…| 50 | 50 |100 | 87 | 50 | 50 |100 | 87 |
| N al32 +4/+8/+12 offset | 50 | 50 |…| 50 | 50 |104 |104 | 50 | 50 |104 |104 |
| T al16 / al64   | (noisy at 1-4) |  |…| 50 | 50 |100 |100–119 | 50 (al64 noisy 17-20) | 50 / 102 |100 |100 |

Threshold (j2, results/j2/t179784074312545): with T fillers at 16/32/64 B spacing, B is predicted up to 21 fillers (distance 22) and lost at 22 fillers. With N fillers in that layout it is lost from distance 22.

### 2. Unconditional jumps (results/j4/t17978583247670/j4A.txt)
A at T-distance 21 followed by m = 0..8 extra `j` instructions: B is still predicted (0.499) for every m. A followed only by `j` fillers (2..30): 0.499. So `j` does not take a history slot.

### 3. Pair grid, B = x1, x1 at d1, independent random x2 at d2 (loss %, T context)
results/j2 (al32), j3 (al16, al64, al32 + 0x7a0 offset). In all four layouts:
- Rows d1 = 15, 16 and 23 are ~50 everywhere.
- d2 = d1+12 is 50 for d1 = 5..10 (e.g. al32: (5,17)=50, (6,18)=50, (7,19)=50, (8,20)=50, (9,21)=50, (10,22)=50).
- d2 = d1−12 is 50 for d1 = 17..22.
- Most other cells are 0. There are ~25 half-collisions at d2 = d1−1 (d1 ≤ 14) and d2 = d1+1 (d1 ≥ 17), and these vary somewhat with the layout.

### 4. Operator signature (j4 OP_*, al32, T context; loss %)
| p (x1@p, x2@p+12) | 5 | 6 | 7 | 8 | 9 | 10 |
|---|---|---|---|---|---|---|
| B=x1  | 50 | 50 | 50 | 50 | 50 | 50 |
| B=x1⊕x2 | 0 | 3 | 0 | 0 | 0 | 0 |
| B=x1∧x2 | 25 | 27 | 25 | 25 | 25 | 25 |
| B=x2 (j5) | 50 | 55 | 50 | 50 | 50 | 50 |

Controls: at Δ=13, p = 5..9, all three operators give 0. At Δ=11, p ≥ 6, B=x1⊕x2 and B=x1∧x2 give 0 (B=x1 shows the ~25 aliasing).
XOR grid (j4 GXT/GXN, B=x1⊕x2, 24×24): in N context it is unpredictable only when one position is in {14,15,16} or ≥22 (layout aliasing as in §1), and Δ=12 pairs are predictable (e.g. (5,17)=0, (9,21)=0).

### 5. Low positions (j5 OPT/OPN): loss % as x1, xor, and
- T context:
  - (1,13): 0, 0, 0. (2,14): 25, 25, 0. So 1 and 2 do not fold onto 13 and 14.
  - (3,15): 0, 50, 25, which fits 15 being dead.
  - (4,16): 64, 61, 25. An x2 at 16 disturbs x1 at 4 without x1@16 itself being usable.
- N context: (3,15) gives x1 50. The interaction of 15/16 with 3/4 depends on the context, so it is not linear.

## Method and caveats

- **Code generation and measurement.**
  - Generated RISC-V asm (`.option norvc`). Every branch sits in its own 16/32/64 B-aligned slot.
  - Fillers: `beqz zero-reg` (always taken) or `bnez zero-reg` (never taken). Random branches test bytes loaded from a 2^19-byte xorshift array. That array is too long to memorise, and A stays at exactly 0.50 throughout, so A is never learned.
  - Mispredictions are counted with the PMU through `perf_event_open`. `rdcycle` was usable but its values were inconsistent (wrapping, odd frequency), so it was not used.
  - Pinned to CPU 2.
  - No kernel or device-tree predictor information was used. `uname` was read only to identify the platform.
- **Why the Δ=12 collision is folding, not aliasing with another branch.**
  - The loss is exactly +0.50 with no extra filler mispredictions.
  - It is symmetric in x1/x2.
  - It is invariant to branch spacing (16/32/64 B), to a code offset and to the slot offset.
  - It shows the XOR-specific operator signature (xor kept, x1 lost, and +25%).
  - Not concatenation: a 22-bit concatenated history would have no collisions. Not truncation: x1⊕x2 would be lost.
- **History length.**
  - 22 is the largest distance that is predictable in most layouts. The cutoff at 23 is the same in every layout and context.
  - Two filler patterns from j1 behaved unevenly: with dense fillers (8 B apart, 4 per 32 B block) the fillers themselves mispredict (several branches per fetch block). Those runs were excluded from the conclusions.
  - In j1–j3 the N context lost distance 22, but j5 slot-offset layouts recovered it, so that loss is PC-dependent aliasing.
  - Small partial residues at distances 16 and 24 (+0.37) in the offset layouts are unexplained.
- **Simulation fit (not evidence for the answer).** A plain gshare (fold-W XOR of an H-bit history with PC bits) was simulated against the measured data. No (H, W, PC-shift) combination fits well (mean abs. error ≥ 0.2 mispredicts/iter).
- **What this means for the predictor design.** The real predictor has extra structure that was not resolved: possibly tags or several tables (clean +0.50 losses without filler damage hint at tagged entries falling back to a base predictor), a special hash for positions 13–16, and PC bits in the index. The exact folding of positions 1–4 and 13–16, the index width and the PC contribution are UNDETERMINED.
- **Jobs used:** 5 (j1–j5).
