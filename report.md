# F1: Which branch-prediction components are enabled (gem5 O3 RISC-V, target `alpha`)

## Answer

| Component | Verdict | One-line evidence |
|---|---|---|
| Conditional-branch direction prediction | **enabled** | Always-taken and always-not-taken branches never mispredict. Mostly-not-taken `NNNT` mispredicts ~24%, not the ~75% that "predict taken on BTB hit" would give. The miss rates match a PC-indexed 2-bit saturating counter with **no history**: alternating `TN` misses about 48%, the same as random; `TTNN` misses about 76%. |
| Direct-branch target prediction (BTB) | **enabled** | 64 taken `j` jumps at 8-byte spacing cost 1.00 cycle per jump (the fetch redirect is predicted). At 128 or more jumps they cost 3.88 cycles (redirect at decode), and taken `beqz` costs 9.0 cycles (fixed at execute). Not-taken controls with the same code size stay at 0.25–0.33 cycle. Capacity is 64 branches at 8 B spacing. Cost rises linearly from 64 to 128 jumps, and branches 512 B apart conflict, which looks like a direct-mapped table. |
| Indirect-branch target prediction | **enabled, uses history** | One `jr` whose target cycles through 2, 4 or 8 targets costs the same as a single fixed target (3.0 cycles per iteration). Random targets cost 10.5, 14.6 and 16.8 cycles for 2, 4 and 8 targets, i.e. a miss rate of (k-1)/k. A random repeating sequence over 4 targets is learned for periods of 8 or less, partly learned for periods 16–64, and not learned at 128 or more. A predictor that only remembers the last target would miss almost every time on these sequences. |
| Return-address prediction (RAS) | **enabled, 8 entries** | Two versions with the same code layout: `ret` versus a plain `mv t1,ra; jr t1`. With nesting depth 8 or less both cost the same. From depth 9, `ret` costs about one extra mispredict per extra level (+13 cycles per level), while the plain `jr` version has no step at depth 9. A return to a randomly chosen call site is predicted correctly by `ret` (no extra cost) but not by the plain `jr` (+4.5 to +6 cycles). |

Jobs used: 4 of 10 (f1a, f1b, f1c, f1d).

## Evidence

Timer check (results/f1a/gem5_F1_17978844654929, run `calib`): a chain of dependent `addi` measures 1.000 cycle per add with `rdcycle`. `rdinstret` matches the static instruction count. `clock_gettime` runs at 0.5 ns per cycle (2 GHz), so `rdcycle` gives real simulated cycles. The simulator is deterministic: the 3 repeats inside each run agree to about 0.01 cycle, and the same tests in different jobs (with different code layout) give the same values.

### 1. Conditional direction (f1a `cond`, f1b `cond`)
Loop: `lbu; beqz (pattern); addi; addi; addi; bnez`. Each taken branch costs 1 cycle of fetch redirect even when correctly predicted. Writing T = `beqz` taken, the base cost is 2 cycles per iteration for T and 1 for N. "Miss" below is (cycles − base) / 10.5, where 10.5 cycles is the penalty implied by the random case.

| pattern | cyc/iter | base | implied miss rate | 2-bit counter predicts | "taken iff BTB hit" predicts |
|---|---|---|---|---|---|
| T (always) | 2.002 | 2 | 0 | 0 | 0 |
| N (always) | 1.001 | 1 | 0 | 0 | 0 |
| TTTN | 4.501 | 1.75 | 26% | 25% | 25% |
| NNNT | 3.751 | 1.25 | 24% | 25% | **75%** |
| TTN / NNT | 5.334 / 4.667 | 1.67 / 1.33 | 35% / 32% | 33% / 33% | |
| TTTTTTTN / NNNNNNNT | 3.251 / 2.376 | 1.875 / 1.125 | 13% / 12% | 12.5% | |
| TN (alternating) | 6.501 | 1.5 | 48% | 50% | |
| TTNN | 9.501 | 1.5 | 76% | 75% (1-bit counter: 50%) | |
| TTTTNNNN | 6.751 | 1.5 | 50% | 50% | |
| random, period 8 / 64 / 1024 | 5.126 / 6.329 / 6.760 | | | | |
| random | 6.735–6.739 | 1.5 | 50% (calibration) | | |

Control without the load, outcome computed with the ALU (`cond_alu`): alternating 5.50, 1-in-4 taken 3.25, 1-in-8 taken 2.13, always taken 2.00. Alternation is still not learned.

### 2. BTB (f1a `btb1`/`btb2`, f1b `btb`)
These are chains of N different branches with 8-byte spacing (branch + one nop). The chain is called repeatedly, and the call overhead is measured on an empty function and subtracted.

| N | `j` taken, cyc/jump | `beqz` taken, cyc/br | `bnez` not taken (control), cyc/br |
|---|---|---|---|
| 16 | 1.000 | 1.000 | 0.250 |
| 64 | 1.000 | 1.001 | 0.297 |
| 256 | 3.879 | 9.000 | 0.324 |
| 1024 | 3.876 | 9.000 | 0.331 |
| 8192 | 3.877 | 9.002 | 1.878 (I-cache) |

Finer sweep, `j` only (f1b):

| stride \ N | 32 | 64 | 80 | 96 | 112 | 128 | ≥144 |
|---|---|---|---|---|---|---|---|
| 8 B | | 1.00 | 2.16 | 2.93 | 3.47 | 3.88 | 3.88 |
| 16 B | | 3.77 | | 3.76 | | 3.76 | 3.75 |
| 64 B | 3.00 | 3.00 | | 3.00 | | 3.00 | 3.00 |

At 8 B spacing the miss cost is 2.88 cycles. The predicted miss fraction for a 64-slot direct-mapped table with a 512 B aliasing period is 0.40, 0.67 and 0.86 for N = 80, 96 and 112. The measured fractions are 0.40, 0.67 and 0.86. At 16 B and 64 B spacing, every chain of 32 or more spans more than 512 B and misses completely.

### 3. Indirect (f1a `ind`, f1c `ind`)
Loop: `lbu sel; ld target from table[sel]; jr t1` (t1 is not a link register), then one of 8 targets, then `j` back.

| selector sequence | cyc/iter (f1a) |
|---|---|
| constant target | 3.00 |
| 0,1 repeating | 3.00 |
| 0,1,2,3 repeating | 3.00 |
| 0..7 repeating | 3.00 |
| random of 2 / 4 / 8 | 10.51 / 14.63 / 16.79 |

f1c (different layout and seed; random repeating sequence over 4 targets): constant 2.00; period 2: 3.00; period 8: 2.75; period 16: 5.00; period 32: 6.85; period 64: 9.33; period 128: 14.02; period 1024: 14.27; random: 14.67.
The f1a variant `ind_h` adds an alternating conditional branch before the `jr`. That costs about 6 more cycles, which the direction predictor's ~50% misses on alternation explain.

### 4. Return address stack
Nested chain of distinct functions g_1 … g_D, each with its own call site, entered from a fixed or random outer call site (f1d, results/f1d/gem5_F1_179788505812954). Both variants have the same layout. R returns with `nop; ret`; J returns with `mv t1,ra; jr t1`.

| D | R const | J const | R rand2 | J rand2 |
|---|---|---|---|---|
| 1 | 6.03 | 6.04 | 10.81 | 16.75 |
| 4 | 12.03 | 12.04 | 17.06 | 23.01 |
| 7 | 18.03 | 18.05 | 23.32 | 29.26 |
| 8 | 20.03 | 20.05 | 25.32 | 31.26 |
| **9** | **33.03** | 22.05 | 38.32 | 33.26 |
| 10 | 52.03 | 28.05 | 55.81 | 37.77 |
| 12 | 90.03 | 40.05 | 92.30 | 47.66 |
| 16 | 166.0 | 64.04 | | |
| 24 | 306.0 | 107.0 | | |

The f1b and f1c nested runs (a different layout) give the same step: 20.0 at D=8, 33.0 at D=9, then about +13 per level, up to 954 at D=64.

Calls selected by a conditional branch, with a delay loop of `inner` iterations in the callee (ret_loop, f1a and f1c; f1c uses a new seed). Values are cyc/iter.

| inner | R const | R rand2 | J rand2 | J − R |
|---|---|---|---|---|
| 0 | 6.01 | 10.80 | 11.24 | +0.44 |
| 20 | 34.01 | 39.21 | 43.72 | +4.5 |
| 50 | 64.06 | 69.39 | 73.87 | +4.5 |
| 300 | 314.05 | 319.24 | 323.84 | +4.6 (f1a: +3.7) |

R rand2 − R const is about 5.2 cycles at every inner length. That is exactly the cost of the 50%-mispredicted selector branch (see section 1), so `ret` adds no return mispredicts.

## Method and caveats

- Method: small asm kernels timed with `rdcycle`, after first checking it is cycle-accurate. Each kernel is warmed up twice and then timed 3 times; the results are deterministic. Each component is tested against a control that runs the same instruction stream with predictable inputs (constant patterns, not-taken chains, the same layout with a different return encoding), so the differences come only from prediction.
- Direction predictor: dynamic prediction is clearly working. The two static options are ruled out: backward-taken/forward-not-taken would make the always-taken forward `beqz` mispredict every time, and "taken iff BTB hit" contradicts the 24% NNNT result. However, no pattern that needs history was learned (alternation, TTNN, short periodic patterns), and every miss rate matches a 2-bit counter indexed by PC alone. So the predictor is enabled but behaves like a plain bimodal/local-counter predictor with no global or local history, or with history that has no measurable effect. If "direction prediction enabled" is meant to include history-based correlation, that part is absent in practice.
- BTB: the step at 64 to 128 branches depends on code addresses (it moves with stride) and not on I-cache footprint (the not-taken controls stay cheap up to 32 KB), so it is BTB capacity and conflicts. The exact entry count and indexing (for example 64 entries indexed by PC[8:3] versus 128 indexed by PC[8:2]) cannot be told apart from this data and is not needed for the verdict.
- Indirect: the history-based prediction of a single `jr` with changing targets is not explained by the conditional-direction predictor, which has no history. It needs a dedicated indirect (target-history) predictor. Its history mechanism (path history of indirect targets, or similar) was not characterised further.
- RAS: an early control in f1c ("sequential depth-1 calls") gave non-monotonic costs (for example 7 calls cost 50 cycles and 8 calls cost 35). This was traced to BTB conflicts among the many taken branches in that layout, and the control was not used. It was replaced by the f1d control with identical layout, which is clean. Beyond the step, J also slows by about 6 cycles per level for D ≥ 10, probably because of indirect-predictor or BTB capacity. This does not affect the conclusion, because the step at D=9 appears only with `ret`. In f1b and f1d at D=2 the J variant happened to be predicted by history (J ≈ R), which is a reminder that the plain-`jr` fallback uses history. The R-versus-J verdict therefore rests on the cases with long delay loops and on the depth step.
- Only target `alpha` was tested, as the task names no target.
