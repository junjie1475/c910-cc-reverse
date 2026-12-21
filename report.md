# C5 — memory-dependence predictor (target `alpha`)

## Answer

- **Memory-dependence prediction present: YES.**
- **Speculation by default:** an untrained load executes ahead of an older store whose address is still unresolved. If the two do alias, the load transiently uses the stale value and is then squashed and replayed. Architectural results stay correct.
- **Learning:** one conflict is enough. From (almost always) the next execution, the load waits for the store, with no further violations.
- **After training, the load also waits when it no longer aliases** (false dependence). The cost is the whole remaining store-address delay: 184 -> 260 cycles in the test kernel.
- **Specificity:** the prediction depends on the instruction address: an identical kernel at another PC stays fast. It is also store-specific: a load trained against one of two older stores waits for that store only, not for all older stores. This is store-set-like behaviour.
- **Persistence:** no unlearning in 150,000 consecutive non-aliasing executions, nor across 16.4 million unrelated loads/stores. Isolated losses of training did occur; their cause is UNDETERMINED (a PC-index collision in a finite table is plausible).
- **First-violation cost:** about 9 cycles more than a trained (waiting) execution in this kernel.
- **UNDETERMINED:** table sizes, indexing, exact algorithm, and whether any periodic clearing exists beyond the ranges tested.

## Evidence

Jobs: J1 = `results/mdp1/gem5-o56low_C5_179788981214324`, J2 = `results/mdp2/gem5-o56low_C5_179788995611019`.

Kernel: store address delayed by D dependent `div`s (about 20 cycles each); `sd`; `ld` whose address is ready at once; K dependent `mul`s (about 3 cycles each) on the loaded value. If the load bypasses the store, time is about max(D,K) chains; if it waits, about their sum.

### 1. Timing (J1 `cal1`, `cal2`; median cycles per call, identical in both runs)

| kernel | no alias, untrained | 1st alias | later aliases | no alias, after training | control: load address forced to depend on store address (no alias / alias) |
|---|---|---|---|---|---|
| D4 K24 | 104 | 189 | 179 | **180** | 181 / 180 |
| D8 K24 | 184 | 268 | 259 | **260** | 261 / 260 |
| D12 K24 | 264 | 349 | 339 | **340** | 341 / 340 |
| D8 K12 | 184 | 233 | 223 | **224** | 225 / 224 |
| D8 K0 | 184 | 196 | 187 | **188** | 189 / 188 |
| D0 K24 (store address not delayed) | 98 | 108 | 99 | 100 | - |

- Untrained: the K chain is hidden under the D chain (same time for K=0, 12, 24), so the load bypassed the store.
- After training: time equals the forced-wait control for every D and K, so the load waits.
- Fence-free chained loops, timed as a whole, agree. Cycles/iteration at first use (J1/J2 `loop1`), no alias / alias / no alias after: D4 83.6/158.1/159.1, D8 163.5/238.1/239.1, D12 243.7/318.1/319.1 (D12 no-alias value 243.3 in J2).

### 2. Direct evidence of the stale load (J2 `foot1`, `foot2`)

The old memory value points to a never-touched cache line, the stored value to a dummy line; the loaded value is dereferenced. The old line's reload latency then shows whether the load ran early.

| case | reload latency of the stale-pointer line |
|---|---|
| control: line never touched (64) | median 158 (min 129) |
| control: line touched architecturally (64) | 20 (all) |
| control: alias, load forced to wait (64) | median 158 (min 129) |
| alias, **encounter 1**, 16 kernel copies at different PCs | **20 in 16/16** (both runs) |
| alias, encounter 2 | uncached in 15/16; one copy 20 (same copy in both runs) |
| alias, encounters 3-6 | uncached in 64/64 (both runs) |

### 3. PC specificity and persistence

- J1 `pc1`: PC1 trained: 260 in 1000/1000 no-alias calls. Identical kernel at PC2: 184 before and after.
- J1 `pc2`: a **single** aliasing call gives the same result, 260 in 1000/1000.
- J1 `pclong`: 260-261 in 150,000/150,000 consecutive no-alias calls.
- J2 `forget1`, `forget2`: still 260 at each checkpoint from 8,000 to 16,376,000 intervening loads/stores.
- J1 `rnd` (random 1/16 aliasing): 184-185 before the first alias (call 7, 268 cycles), then about 260 for the non-aliasing calls shown and 259 for later aliasing ones.

### 4. Store specificity (J2 `ss1`, `ss2`, identical)

Two older stores: S1's address resolves after 8 divs, S2's after 12. Median cycles with **no alias**:

| K | untrained | trained on S1 | trained on S2 |
|---|---|---|---|
| 36 | 265 | 296 | 377 |
| 48 | 266 | 332 | 413 |

The S1/S2 difference is 81 cycles, i.e. the 4 extra divs. A load trained on S1 therefore does not wait for the unresolved S2. A "wait for all older stores" bit would give the S2 number in both cases.

## Method and caveats

- **Jobs: 3 of 10.** The first (`results/mdp1/gem5-o56low_C5_179788979029887`) failed to compile and gave no data. In J1 the two `foot` runs crashed on a null dereference in my control; they were fixed and rerun in J2. J1's `ss` runs used K=24, too short to reveal a wait on S1, so J2's version replaces them.
- The simulator is close to deterministic, so repeat runs (different warm-up counts and data order) are not independent statistical samples. The stronger replication is across D/K values, 16 PCs, and two timing methods plus the cache footprint.
- Ruled out:
  - *Always conservative*: untrained loads bypass.
  - *Always speculative with no learning*: the footprint disappears after the first conflict, and trained no-alias calls slow down.
  - *Slowdown caused by forwarding or squashes*: it persists when nothing aliases.
  - *Global mode switch*: the PC2 copy stays fast.
- Isolated losses of training: in J1 `loop1`/`loop2`, the D4 loop was fast again (83.1) at the start of rep 1, then relearned. This vanished in J2 with a different binary layout. One of 16 footprint copies also bypassed again on encounter 2. A table collision with other code fits, but was not tested.
- "Store-set-like" describes the behaviour; the actual structure was not identified. Only `alpha` was tested.
