# C5 — Memory-dependence predictor (target: alpha)

## Answer

- **Memory-dependence prediction present: YES.**
- Observed behaviour:
  - **Loads speculate past older stores whose addresses are unknown.** A load whose address is ready early runs at the no-store speed even when an older store's address arrives ~100 cycles later. Example (M=32): 29.2 cyc/iter, against 28.1 with no store and 103.25 when the load is forced to wait.
  - **One violation is enough to train it.** With exactly one aliasing instance every 256 or 4096 iterations, the loop is fast until the first alias. From the very next 64-iteration chunk onward it runs at the "wait" speed (104.25 cyc/iter).
  - **It trains by instruction (PC), not by address or by instance.** After training, every later instance of that load waits, including the 15 of 16, or 255 of 256, that never alias. Training one copy of the loop (kA8) does not slow down an identical copy at a different PC (kA8b): 5.71 vs 32.33 cyc/iter.
  - **It is pair-specific (store-set-like), not a "wait for all older stores" bit.** In a loop with two unresolved older stores, training the load against the near store S1 makes it wait only for S1: 34.2 cyc/iter. That is close to the 30.3 untrained figure and far from the 104.3 seen when waiting for the slow store S2. Training S2 as well raises it to 105.3.
  - **After learning, a load that always aliases costs exactly the same as a true data dependence** (103.25 = 103.25 at M=32; 31.25 = 31.25 at M=8). So there are no repeated squashes. One violation added only about 20 cycles.
  - **It did not forget within the test.** After one training event the load still waited after 1.5M more non-aliasing iterations (about 48M cycles, about 4.5M memory ops, about 39M instructions). Whether it is ever cleared or decays periodically is **UNDETERMINED** beyond that span.

## Evidence

Timer check (job md1, `results/md1/gem5_C5_179787895610560/log.txt`, run `probe`): 200,000 dependent adds take 200,071 rdcycle cycles, and 200,000 dependent muls take 600,058. So rdcycle counts core cycles: add is 1 cycle and mul is 3. clock_gettime advances 0.5 ns per cycle, which is consistent with a 2 GHz clock. rdinstret matches the instruction count.

Kernel (per iteration; x is carried from one iteration to the next):
- `slow = x` computed through M dependent `mul` by 1.
- Store to `base + off[i] + slow`.
- Load `x = [base + x]`.

`off[i]` is 0 (the store hits the load's address) or 256 (no alias). The code is identical in every case; only the table data changes. Kind B is the control where the load address itself is `base + slow`, so the load must wait. Kind C is the control with no store. Store data contains an iteration counter, so a stale value is never equal to the forwarded value. Each simulation ran 3 rounds of 32768 iterations, with timestamps every 64 iterations. The numbers below are steady-state cyc/iter. Repeat runs were bit-identical (the simulation is deterministic) and rounds agree to within 0.1%.

### Job md1 (`results/md1/gem5_C5_179787895610560/`)

| M (muls in store-address path) | A no alias | A always alias | B forced wait (control) | C no store (control) |
|---|---|---|---|---|
| 0  | 5.33  | 7.44   | 7.30   | 5.30  |
| 8  | 6.13  | 31.25  | 31.25  | 5.68  |
| 32 | 29.20 | 103.25 | 103.25 | 28.11 |

Aliasing on only some iterations, M=32 (kind A):

| alias every N | round-0 first 64-iter chunks (cyc/iter) | steady state |
|---|---|---|
| never  | 34.17 29.16 29.16 29.16 29.34 ... | 29.2 |
| 4096   | fast (29.x) for chunks 0-63, then 104.25 | 104.25 (rounds 1-2 all slow) |
| 256    | 34.17 29.16 29.16 **29.47** 104.25 104.25 ... | 104.25 |
| 16     | 91.31 104.30 ... | 104.19 |
| 2      | 107.77 103.86 ... | 103.75 |
| 1      | 107.41 103.36 ... | 103.25 |

At M=8 with alias every 256, the chunks were 9.78 6.19 6.19 6.48 32.25 ... and then 32.25 in steady state. Rounds 1 and 2 begin already slow, so what was learned carries over between calls.

### Job md2 (`results/md2/gem5_C5_179787912632097/`)

PC specificity (run `pc`, repeated in `pc_rep` with identical results). kA8 and kA8b are the same loop at different PCs, M=8:

| phase | cyc/iter |
|---|---|
| kA8 no alias (untrained) | 5.80 |
| kA8b no alias (untrained) | 5.76 |
| kA8 alias, 64 iters (train) | 31.9 |
| kA8b no alias (other PC) | **5.71** |
| kA8 no alias (trained PC) | **32.33** |
| kA8b alias (train b) then kA8b no alias | 32.32 |

Pair specificity (runs `pair1` and `pair2`). The loop has an older store S2 whose address takes 32 muls, then a younger store S1 whose address takes 4 muls, then the load:

| phase | pair1 | pair2 |
|---|---|---|
| no alias, untrained | 30.26 | 30.26 |
| train (load aliases S1 in pair1, S2 in pair2) | 34.3 | 103.9 |
| no alias, after training | **34.21** | **104.33** |
| pair1: then train S2 too, then no alias | 105.33 | — |

Persistence (run `long`): train kA8 with 64 aliasing iterations, then run 1,500,000 non-aliasing iterations. The rate stayed at 32.01-32.03 cyc/iter for the whole span. None of the 366 chunks of 4096 iterations dropped back to the fast rate of about 5.8.

## Method and caveats

- **Speculation:** in kind A the load's address is ready early and the older store's address is late. If loads waited for all older store addresses, A would match B (forced wait). Instead it matches C (no store). The gap grows with M: 6.1 vs 31.25 at M=8, and 29.2 vs 103.25 at M=32. So loads issue ahead of unresolved stores.
- **Prediction and learning, not a fixed policy:**
  - With always-alias, A runs exactly as fast as the data-dependent control and shows no recurring squash cost. A speculate-always design without learning would pay a squash on every iteration.
  - With rare aliasing, the change from fast to slow happens immediately after the first violation and lasts.
  - Together these rule out both "never speculate" and "always speculate, no learning".
- **Granularity:**
  - Identical code at another PC stays untrained, so learning is per instruction.
  - In the two-store test the trained load waits only for the store it conflicted with, not for the older slower store. That points to load/store-pair (store-set-like) tracking rather than a per-load "wait for all older stores" bit.
  - The 30.3 to 34.2 change in pair1 matches waiting for S1's short chain; the loop is mostly limited by multiply throughput and window size.
- **Possible confounds:**
  - Rounding to the chunk boundary: the change appears in the chunk right after the single alias.
  - Cache effects: the same addresses and table are used in every case, and only the table values differ.
  - Value-equal forwarding: the stored value always differs from the stale value.
  - Function merging: built with `-fno-ipa-icf`, and the copy has an extra nop.
  - Each simulation was repeated, and the results are deterministic.
- **Not determined:**
  - Whether there is a periodic or capacity-driven clear beyond 1.5M iterations / about 48M cycles.
  - Predictor table size and indexing.
  - Whether the reverse case is learned (a store that should wait on a load); this is not part of the question.
  - Exact squash penalty: one violation cost about 20 cycles (+0.31 cyc/iter over a 64-iteration chunk), which is a rough estimate.
