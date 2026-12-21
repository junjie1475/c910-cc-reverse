# R6: Does the direction predictor use branch history? (target: alpha)

## Answer

- **No.** Within everything tested, the conditional-branch direction predictor on `alpha` behaves like a **PC-only (per-branch) 2-bit saturating-counter / bimodal predictor**. Neither global history (outcomes or path of earlier branches) nor local (per-branch) history shows up in its predictions.
  - A branch whose outcome copies (or inverts) the branch just before it is still mispredicted about 50% of the time. A history-indexed predictor would get it right almost every time.
  - Single-branch periodic patterns (period 2, 3, 4, 8, 16, and 1-in-8) are not learned. Every one costs exactly what a PC-indexed 2-bit counter predicts, with one constant 13-cycle mispredict penalty.
- Confidence: high for "no history in indexing". Limit: one target (`alpha`) and history depths up to 128 intervening branches. History lengths longer than that cannot help these tests and were not probed.

## Evidence

The timer is `rdcycle`. It is checked against `clock_gettime`: ns = cycles/2 in every run. `rdinstret` gives instruction counts. Every figure is cycles per loop iteration, 3 repetitions after a warm-up pass. Repetitions agree within 0.01 to 0.1 cycles.

### Job h2 (`results/h2/gem5_R6_179787555920838/log.txt`): same code every time, only the data changes
The kernel `kern()` runs `beqz A[i]; addi; beqz B[i]; addi; loop`, and the arrays are 32 KiB. Each line below runs exactly the same instructions; only the bytes in A and B differ. In these runs B = c0, so the B branch is always taken.

| A pattern | cyc/it | extra over const | bimodal 2-bit mispredict rate (simulated) | extra / 13 cyc |
|---|---|---|---|---|
| c0 / c1 (constant) | 3.00 / 3.00 | 0 | 0 | 0 |
| alt (TNTN...) | 9.50 | 6.50 | 0.50 (or 1.0, depending on start state) | 0.500 |
| p3 (1 in 3) | 7.34 | 4.34 | 0.333 | 0.334 |
| p4 (1 in 4) | 6.25 | 3.25 | 0.250 | 0.250 |
| p8one (1 in 8) | 4.63 | 1.63 | 0.125 | 0.125 |
| p8 (8-bit fixed pattern) | 9.50 | 6.50 | 0.500 | 0.500 |
| p16 (16-bit fixed pattern) | 9.50 | 6.50 | 0.500 | 0.500 |
| r50 random | 9.53 | 6.53 | 0.502 | 0.503 |
| r75 random | 6.86 | 3.86 | 0.297 | 0.297 |
| r90 random | 4.43 | 1.43 | 0.110 | 0.110 |

All ten patterns fit cost = 3.00 + 13.0 x (PC-only 2-bit-counter mispredict rate) to within about 0.01 cycles. Deterministic periodic patterns cost exactly as much as random data with the same bias. Any predictor that uses history (global or local) would bring alt, p3, p4, p8one, p8 and p16 close to 3.0 cycles/iteration.

Two-branch correlation test (same job, runs `pair` and `repeat`; the `repeat` run gives the same numbers):

| A : B | cyc/it | meaning |
|---|---|---|
| r50 : c0 | 9.53 | only A is unpredictable |
| c0 : r50 | 8.76 | only B is unpredictable |
| r50 : same (B = A) | 13.05 | B is fully determined by the outcome of the previous branch |
| r50 : inv (B = !A) | 13.06 | same, inverted |
| r50 : r50 (independent) | 14.16 | B truly random |
| alt : same / alt : inv | 15.50 / 13.01 | both branches periodic |

If history were used, B in `r50:same` would be predicted correctly and the cost would stay near 9.5 cycles. The measured 13.05 is about 3.5 cycles higher, so B is still mispredicted on a large fraction of iterations.

Why `same` is about 1.1 cycles cheaper than independent B: with a PC-only predictor, A's and B's counters see identical (or mirror-image) outcome sequences. So both branches mispredict on the same iterations, back-to-back, and those back-to-back mispredicts cost less than mispredicts spread over different iterations. `inv` gives the same 13.06 as `same`, which fits this co-location explanation. Learning by history would make `same` and `inv` collapse to about 9.5 instead.

### Job h1 (`results/h1/gem5_R6_179787166916302/log.txt`): a first, independent implementation
The random bits come from an inline xorshift, so there is no repeated data a long history could memorise.
- m1 (A random, B constant) 12.17; m2 (A, B independent) 17.05; m3 (B = A) 16.0; m4 (B = !A) 16.3. The roughly 1-cycle gap between m2 and m3 comes from the 2 extra instructions m2 needs to compute b (instructions/iteration 15.0 vs 13.0). It is not prediction.
- With K filler branches (all taken, or all not-taken) between A and B, the correlated and independent cases differ by the same small constant at every K = 2 to 64, and are equal at K = 128. No K shows history-based learning.
- Single-branch patterns from register arithmetic: alt costs 8.5 vs constant 2.0 (+6.5 = 0.5 x 13). The p4 to p64 patterns fit bimodal mispredict rates at about 10 to 14 cycles per mispredict. This is noisier because instruction counts differ between variants, which is the reason job h2 was designed.

## Method and caveats
- Branches are hand-written `beqz` in inline asm, and the disassembly was checked in build.txt and locally, so the compiler cannot turn them into branchless code. The loop branch is always taken.
- Main control (job h2): identical instruction stream, with only the data changed. This removes code-layout, instruction-count and BTB differences between conditions. Constant data gives the zero-mispredict baseline (3.0 cycles). Biased random data (50/75/90%) calibrates the mispredict penalty: 13 cycles, consistent across 7 independent patterns.
- Ruled out:
  - (a) Taken-branch bubbles: c0 and c1 cost the same, and the patterns' costs follow mispredict rate, not the fraction of taken branches.
  - (b) Repeated data being memorised: h1 uses fresh xorshift bits.
  - (c) Run-to-run noise: three repetitions plus a separate repeat run match within 0.01 cycles.
  - (d) A history scheme that only sees taken branches, or only not-taken branches: the h1 filler sweep used both kinds and found nothing.
- Remaining uncertainty:
  - Only `alpha` was tested.
  - In principle, a history-based component could exist that never overrides the bimodal component for these patterns, for example a broken chooser. That would not count as history contributing to prediction, and nothing observed points to it.
  - The exact counter details are inferred from the fit: 2-bit saturating, alternating pattern settling at 50%.
- Jobs used: 2 of 10 (h1, h2).
