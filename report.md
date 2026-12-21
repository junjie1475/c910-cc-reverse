# R6 — Does the direction predictor use branch history?

## Answer

- **Yes: history contributes to indexing.** The prediction for a conditional branch depends on the
  outcomes of earlier, different branches, not only on its own PC. A branch B whose outcome is a copy
  of a random, unlearnable earlier branch A (or of A's inverse, or of A from the previous loop
  iteration) is predicted almost perfectly: about 0.000 extra mispredicts per execution, against
  0.49–0.50 when B's data is independent random. A single branch repeating a random pattern of
  period P ≤ 5 is also predicted perfectly, which no PC-only counter can do.
- **What the history holds:** branch **direction outcomes**. B is still predicted perfectly when A's
  taken target is its own fall-through address, so the fetched instruction stream is identical either
  way and only A's direction differs. When the two paths differ only in *which PCs* run (an indirect
  `jr` picks one of two code blocks, each with an always-taken conditional branch and a `j` at
  different addresses), B is **not** predicted (0.50 extra mispredicts). So in this test, which
  addresses ran did not reach the predictor, only the directions of conditional branches did.
- **How far back the correlation reaches** (secondary, rough): it is kept fully with 1–2 intervening
  conditional branches, taken or not-taken. It is partly lost at 4–16 and gone by about 32 intervening
  taken branches. Not-taken filler branches weaken it too, so not-taken outcomes take up history space.
  The exact history length and hashing are UNDETERMINED (the decay is gradual and depends on the
  pattern).

## Evidence

The metric is the hardware `branch-misses` count from `perf_event_open` (user mode only; it works
without root), per loop iteration. Each value is the median of 5 runs (hist1) or 7 runs (hist2), each
run 16 passes × 65536 iterations. Wall time per iteration (ns) gives the same picture. The A and B
data are separate random byte arrays from xorshift with fixed seeds. 65536 random entries is far more
than any history could memorise, so A itself always mispredicts about 50%.

### Test 1: cross-branch correlation (results/hist1/t179783895532489, seeds 1 and 2, cpu 2)
Loop body: `lbu a; lbu b; beqz a (A); [K filler branches]; beqz b (B); loop`. "Extra" means
branch-misses per iteration minus those of the const-B control.

| fill between A and B | extra, B indep | B = A | B = !A | B = A[i-1] |
|---|---|---|---|---|
| none (K0), seed 1 | 0.492 | -0.005 | -0.007 | -0.006 |
| none (K0), seed 2 | 0.490 | -0.002 | -0.004 | -0.004 |
| 1 taken | 0.486 / 0.481 | -0.008 / -0.010 | -0.017 / -0.020 | -0.014 / -0.017 |
| 2 taken | 0.492 / 0.492 | -0.017 / -0.018 | -0.028 / -0.029 | 0.451 / 0.451 (*) |
| 4 taken | 0.510 / 0.510 | 0.031 / 0.030 | 0.071 / 0.067 | 0.020 / 0.020 |
| 8 taken | 0.547 / 0.547 | 0.182 / 0.192 | 0.124 / 0.129 | 0.311 / 0.310 |
| 16 taken | 0.488 / 0.483 | 0.200 / 0.196 | 0.266 / 0.310 | 0.483 / 0.488 |
| 32+ taken | ~1.0 (**) | ~1.0 | ~0.9–1.0 | ~0.9–1.0 |
| 1 not-taken | 0.502 / 0.500 | 0.000 / -0.002 | 0.005 / 0.002 | 0.001 / 0.000 |
| 2 not-taken | 0.471 / 0.472 | -0.039 / -0.039 | -0.032 / -0.033 | 0.429 / 0.425 (*) |
| 4 not-taken | 0.516 / 0.513 | 0.112 / 0.114 | 0.020 / 0.018 | 0.000 / 0.002 |
| 8 not-taken | 0.563 / 0.564 | 0.321 / 0.368 | 0.318 / 0.318 | 0.285 / 0.283 |

(*) Both seeds show that this specific distance loses correlation while longer distances keep it. This
fits a folded or hashed history in which two random bits cancel at that distance. It is not needed for
the answer. (**) With 32 or more fillers the const-B control itself picks up about 0.15–3 misses
(capacity or aliasing effects), so these rows say little except that the correlation is gone.

### Test 2: one branch, periodic random pattern (same job; A is constant)
Branch-misses per iteration (B only; the const control is 0.0001 and random data gives 0.503):

| period P | 2 | 3 | 4 | 5 | 6 | 8 | 12 | 16 | 32 | 64 | 128 | 256 | ≥512 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| seed 1 | 0.0001 | 0.0001 | 0.0001 | 0.0001 | 0.333 | 0.125 | 0.167 | 0.188 | 0.311 | 0.330 | 0.378 | 0.480 | ~0.50 |
| seed 2 | 0.0001 | 0.0001 | 0.0001 | 0.0001 | 0.0001 | 0.127 | 0.223 | 0.313 | 0.183 | 0.233 | 0.459 | 0.522 | ~0.50 |

A PC-indexed counter cannot reach zero mispredicts on random patterns of period 3–5. Such patterns
almost always contain both T→N and N→T changes, and each one costs a counter at least one mispredict
per period.

### Test 3: outcome versus path (results/hist2/t179783915213022)
Three seeds on cpus 3, 0 and 1 with gcc-12, plus a gcc-14 build. Extra B-misses per iteration
compared with const B:

| kernel (what lies between the loads and B) | B indep | B = A | B = !A |
|---|---|---|---|
| `base`: `beqz a` skips one instruction | 0.490–0.497 | -0.005..-0.001 | -0.007..-0.004 |
| `next`: `beqz a` whose target is the next instruction (same fetch path either way) | 0.488–0.497 | -0.004..-0.001 | -0.008..-0.005 |
| `none`: no branch on a (control) | 0.51–0.53 | 0.51–0.54 | 0.53–0.54 |
| `pathc`: `jr` to block X or Y chosen by a; each block has an always-taken `bnez` and a `j` at distinct PCs | 0.517–0.523 | 0.516–0.527 | 0.516–0.527 |
| `pathu`: like pathc but no conditional branch in X or Y | 0.499–0.502 | 0.499–0.504 | 0.499–0.504 |
| `pathi`: `jr` to X or Y, no other branches | 0.499–0.501 | 0.500–0.504 | 0.500–0.504 |
| `pathc_const`: like pathc but `jr` always goes to Y (control) | 0.512–0.517 | 0.516–0.518 | 0.515–0.518 |

The spread within each run is small. For example, seed 11 `base` min..max: same 0.5124..0.5133,
indep 1.0129..1.0142.

## Method and caveats

- **Measurement:** I used the generic perf `branch-misses` event and checked that it adds up: 0.000
  for constant data, 0.50 for one random branch, 1.0 for two. Wall time from `CLOCK_MONOTONIC_RAW`
  agrees (for example K0: same 6.3 ns, const 6.6 ns, indep 8.6 ns per iteration). User-mode
  `rdcycle`/`rdinstret` do not trap, but they gave inconsistent values (instructions per iteration
  varied by about 2× for identical code), so I did not use them.
- **Ruling out non-history explanations for Test 1:** A's data is random, so B's own PC and its past
  outcomes carry no information. The only thing correlated with B is the outcome of an earlier branch.
  B uses a different register loaded from a different array, and in the lag-1 case it uses data from a
  different iteration. The `none` control (same data correlation, but no branch on a) gives 50% B
  mispredicts. So the information reaches B only through another branch's outcome, which means history
  is part of the index. The loads are from addresses that do not depend on the data, so prefetching or
  value effects cannot leak the outcome.
- **Outcome versus path:** the `next` kernel removes any difference in fetch path between A taken and
  not taken, and B is still predicted, so a direction bit (or at least a taken/not-taken bit) is
  recorded. The `pathc` kernel keeps every conditional outcome the same and changes only the addresses
  of the branches executed, and B is not predicted. So branch PCs and targets did not usefully reach
  the direction predictor here.
  - Caveat 1: in `pathc` the `jr` itself never showed as a mispredict, and it cost the same time as the
    always-same-target control. The front end appears to wait for the `jr` operand rather than predict
    it, so I cannot rule out a design that records path information only for predicted indirect jumps
    or for other kinds of branch.
  - Caveat 2: a path hash that is too weak to separate these two particular address sets cannot be
    excluded completely. I tested only one pair of addresses.
- **Not determined:** the exact global history length, the folding or hash function, the number of
  tables, and whether there is also a per-branch local history component. Test 2 by itself would also
  fit a local-history predictor; Test 1 shows that history *across branches* is used.
- **Platform:** I read `uname` only. No kernel-reported cache or predictor information was used.
- **Jobs used:** 2 (hist1, hist2).
