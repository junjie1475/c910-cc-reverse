# R6 — Branch-history dependence of direction prediction (target `alpha`)

## Answer

- **Does branch history contribute to indexing the direction predictor? NO: PC only.**
- Neither outcome history (global, or the branch's own local history) nor path history (conditional, direct-jump, indirect-jump or call/return path) gave any detectable improvement in predicting a later conditional branch.
- Behaviour matches one 2-bit saturating counter per branch, selected by PC. Misprediction rates on periodic patterns are 50 % (TN), 75 % (TTNN), about 1/3 (TTN) and 75 % (period 8 and 16). A history-indexed predictor would drive the short patterns to about 0 %.
- UNDETERMINED (not tested): table size and which PC bits form the index.

## Evidence

Each value is cycles per loop iteration, from `rdcycle`. "A" is an earlier branch and "B" is the tested branch.
Every mode of a binary runs the same instructions at the same PCs; only register mask values differ.
Every mode has a warm-up of N iterations, then N measured iterations. There were 2-3 repeats per mode in interleaved order (1 for the long run).

Timer check: 2,000,000 dependent `addi` took 2,000,017 cycles, so `rdcycle` is usable.

### 1. Periodic patterns on B, A constant (job 1, K=0)

Files: `results/hist1/gem5-o56low_R6_17978864956191/log.txt`, run `k0`.
Constant B costs 6.005 cycles. Random B costs 15.43-15.67, which at 50 % mispredicts gives a penalty of about 19 cycles.
The "2-bit" and "history" columns come from a small offline software model, not from the target. The history model is a 12-bit global-history table of 2-bit counters.

| B pattern | cycles/iter | extra / 19 = mispredict rate | model: 2-bit counter, PC only | model: 12-bit history |
|---|---|---|---|---|
| constant 0 / constant 1 | 6.005 / 6.005 | 0 | 0 | 0 |
| random | 15.4-15.7 | 0.50 (calibration) | 0.50 | 0.50 |
| period 2 | 15.505 | 0.50 | 0.50 (or 1.0, by starting state) | 0.00 |
| period 3 (110) | 12.670 | 0.35 | 0.33 | 0.00 |
| period 4 (1100) | 20.255 | 0.75 | 0.75 | 0.00 |
| period 8 (0x4b) | 20.255 | 0.75 | 0.75 | 0.00 |
| period 16 (0xa539) | 20.255 | 0.75 | 0.75 | 0.13-0.19 |
| period 32 (0x5c1d9a6b) | 16.192 | 0.54 | 0.53 | 0.31-0.44 |

- Period 4 is *slower than random*, as expected for a bare 2-bit counter and not for a history predictor.
- More training does not help. With N=100,000 (`results/hist2/gem5-o56low_R6_179788691125641/log.txt`, run `long`), period 2 costs 15.500, period 4 costs 20.250 and period 16 costs 20.250.

### 2. B fully determined by an earlier branch A (job 3)

Files: `results/hist3/gem5-o56low_R6_17978872783217/log.txt`.
A is random on every iteration. 64 or 400 `nop`s, and no other branches, separate A from B.
With history, "B = A" should fall to the "B constant" cost. With PC only, it should stay at the "B independent random" cost.

| How A changes the path | nops | B constant (0 / 1) | B independent random | B = A | B = not A |
|---|---|---|---|---|---|
| conditional branch | 64 | 34.6-34.8 / 34.7-34.8 | 39.5-39.7 | **39.2-39.4** | 39.6-39.9 |
| conditional branch | 400 | 147.0 / 146.9-147.3 | 151.4-151.8 | **151.5-151.9** | 151.2-151.7 |
| conditional + different direct jumps | 64 | 35.2-35.4 / 35.1-35.2 | 39.6-39.8 | **39.4-39.6** | 39.6-39.9 |
| indirect jump, 2 targets | 64 | 36.2-36.3 / 35.6-36.2 | 40.5-40.8 | **40.4-41.0** | 40.9 |
| indirect call, 2 functions + return | 64 | 37.1-37.3 / 36.6-37.3 | 41.4-41.7 | **41.3-41.9** | 41.8 |

The 400-nop versions of the last three rows agree. B equal to the previous iteration's A also costs the same as independent random.

### 3. The one result that looked like history, and its explanation

With A and B adjacent (job 1, K=0), "B = A" costs 18.4-18.6 and independent random costs 21.3-21.4. Constant B costs 14.5-14.8.
That is only a partial gain, where history would remove the whole difference.

- **Explanation:** under PC-only counters, A and B see the same outcomes, so they mispredict *on the same iterations*. Adjacent mispredictions overlap in time and cost less than separate ones.
- **Test:** separating A and B with branch-free `nop`s leaves history distance unchanged but removes the overlap. The gain disappears (section 2), so it was a timing effect and not better prediction.

## Method and caveats

- **Jobs used: 3 of 10.** `hist1` had 0-32 filler branches between A and B, `hist2` a long-training run, and `hist3` the A-to-B separation and path variants.
- **Error in job 2:** a source-substitution mistake left the A-variant code out, so its `a0`-`a3` runs are all the same program, with nops only after B. I use only its `long` run. The code was corrected for job 3, and the A variants there have distinct code and timings.
- Random bits come from an in-register xorshift/multiply generator, so there is no repeated sequence to memorise.
- **Local history ruled out:** short periodic patterns on B with A constant would be learned by local or global history.
- **Late (commit-time) history update ruled out:** the 400-nop spacing gives the same result, and a fixed delay would still leave periodic patterns predictable.
- **Slow training ruled out** by the 100,000-iteration run.
- Misprediction rates are inferred from cycles, since no hardware counters were used. The close match across six patterns supports the inference.
- **Unexplained:** with 32 filler branches, constant-A runs are slower (66 cycles) than random-A runs (51-52). I did not investigate, and the conclusion does not use that run.
- A history component that exists but never improves any of these cases cannot be excluded by black-box timing. No evidence of one was seen.
- Applies to `alpha` only, the default because the task names no target.
