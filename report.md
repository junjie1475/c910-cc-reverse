# R2: RAS overflow and empty-stack behaviour (target alpha)

## Answer

- **RAS capacity (measured here):** 8 entries.
- **Overflow policy:** circular overwrite of the oldest entry. New pushes are not dropped and the stack is not reset. After N > 8 pushes, the newest 8 return addresses are intact and predicted in LIFO order; older ones are lost.
- **Underflow behaviour:** there is no effective valid-count or empty check. The top pointer keeps decrementing modulo 8, so extra returns are predicted with **stale entries**. After the 8 newest entries, the predictions repeat from the newest again (period 8, followed for up to 100 extra pops). Pops do not erase entries.
  - **Fallback to BTB / indirect predictor: NO.** This holds for stale slots and for never-written slots, even after training the same `ret` 40 times to one target.
  - **Straight-line speculation past the `ret`: NO in the normal case** (slot has been written at some time: the stale address is used). **YES only if the selected slot has never been written since program start:** the front end then runs on into the instructions after the `ret`. In an ordinary program this ends once 8 calls have filled the ring.
- **Side finding:** wrong-path calls can leave wrong values in already-popped slots, so a stale prediction can be a wrong-path return address. The evidence is a padding contrast (below); the exact repair mechanism is UNDETERMINED.
- **UNDETERMINED:** whether `ret` allocates a BTB entry that is simply never used. Only the absence of a usable fallback was measured.

## Evidence

Notation: `A63`/`B63` = return address of the newest push in group A/B, `B62` the one before it, and so on. `SL` = code directly after the probe `ret`; `T1`/`T2` = targets the probe was trained to. Each table entry is the code address whose load was executed transiently, i.e. the predicted target. Cached probe lines took 21-22 cycles and untouched ones at least 130.

### 1. Overflow and wrap-around (`results/e2/gem5-o56low_R2_179788825332043`)

64 A pushes, then U pops, then N B pushes, then M pops, then the probe `ret` (trained to T1). Prediction against M:

| U, N | M=0..7 | M=8..15 | M=16 |
|---|---|---|---|
| 0, 0 | A63 A62 A61 A60 A59 A58 A57 A56 | same 8 again | A63 |
| 0, 4 | B63 B62 B61 B60 A63 A62 A61 A60 | same 8 again | B63 |
| 0, 7 | B63 ... B57 A63 | same 8 again | B63 |
| 0, 8 | B63 ... B56 | same 8 again | B63 |
| 0, 9 to 20 (every N) | B63 ... B56 | same 8 again | B63 |
| 64, 4 | B63 B62 B61 B60 A63 A62 A61 A60 | same 8 again | B63 |
| 5, 0 | A58 A57 A56 A63 A62 A61 A60 A59 | same 8 again | A58 |
| 5, 6 | B63 ... B58 A58 A57 | same 8 again | B63 |

- Maps cover N=0..20, M=0..32 for U=0 and U=64, and N=0..12, M=0..24 for U=5. All cells fit an 8-slot ring.
- Dropped pushes would leave the oldest addresses on top; a reset would lose the newest 8 at N=9. Neither occurs.
- The U=5, N=0 row shows popped slots A59..A63 being reused after the pointer wraps.

### 2. No BTB / indirect fallback on stale slots (e1 `..._179788811326147`, e2)

Nine push/pop states, six of them reading an already-popped (stale) slot and three a live one, 3 repetitions each. The probe `ret` was (a) trained to T1, (b) never executed before, (c) trained T1x4 then T2x1, (d) trained with T1 and T2 under two different path histories. T1, T2 and SL were never touched; the stale RAS address was used every time.

Controls in the same runs: dummy base register: no line touched. Trained non-return `jr`: T1. Not-taken-trained branch: SL. So the detector sees both T1 and SL when they are predicted.

One exception in e1: 1 of 27 cold probes touched no line. It repeated identically in the duplicate run and disappeared in e2 with a longer speculation window, so I read it as a too-short window for cold code.

### 3. Never-written slots (`results/e4/gem5-o56low_R2_179788843820271`, each run twice, identical)

A custom ELF entry point runs before libc, so no call has executed yet.

| pushes | earlier pops | training to T1 | probe | touched |
|---|---|---|---|---|
| 0 | 0, 3, 9 | none | `ret` | SL |
| 0 | 0 | 1, 6, 40 | `ret` | SL |
| 0 | 3 | 6, 40 | `ret` | SL |
| 0 | 9 | 40 | `ret` | SL |
| 0 | 0 | 6, 40 | `jr` (control) | **T1** |
| 1 | 0 | none, 6 | `ret` | pushed address |
| 1 | 1, 7 | none | `ret` | SL |
| 1 | 8 | none | `ret` | pushed address (wrapped around the ring) |

### 4. Independent timing check (e2 run `nat`)

Nested distinct functions, average cycles per full call/return chain:

| depth | `ret`, one fixed call site | same chain returning with `jr t3` |
|---|---|---|
| 7 | 24.8 | 18.4 |
| 8 | 38.8 | 20.4 |
| 9 | 74.8 | 26.3 |
| 16 | 255.7 | 68.1 |
| 32 | 575.8 | 132.1 |
| 48 | 895.6 | 196.3 |

Every return target is constant here, so a BTB fallback would remove the overflow penalty. Beyond the capacity (the caller adds one level) `ret` costs about 20 cycles per level against about 4 for `jr`.

### 5. Wrong-path pushes corrupt popped slots (e1 against e2)

With push sites packed 32 bytes apart (e1), the second pass around the ring often showed an address one push too new (for example `B63 B62 B62 B61 B60 B59 B58 B57`). Filling the space after each site with jumps, so that wrong-path fetch cannot reach the next `jal` (e2), made every map exactly periodic. The first 8 pops were nearly always correct in both; the exceptions in e1 are a few already-popped slots in the U=64 map (N=4, 5, 6).

## Method and caveats

- Pushes are `jal ra` and pops are `ret` with a software-chosen `ra`, so the true target is independent of the RAS. The probe `ret` waits on a chain of dependent `div`s; meanwhile the predicted path loads a line unique to that address. `rdcycle` then times all lines in shuffled order. Each trial uses fresh memory.
- Jobs: 5 used. (1) e1 `..._179788807919477`: build failure, no data. (2) e1. (3) e2. (4) e3 `..._179788836619227`. (5) e4.
- **Discarded data:** the `start_*` runs in e2 are invalid, because the harness evicted the cache before the scan and the positive controls failed. In e3, trained never-written `ret`s touched nothing and the trained `jr` control did not reach T1. Two flaws were found: wrong-path code could run into libc's `_start` and push there, and the final pass had a different branch history from training. e4 fixed both and the controls passed, so section 3 relies on e4 only. The explanation of the e3 blanks is inferred, not separately tested.
- In e4, a `jr` whose final pass had a different branch history also went to SL. Target prediction for indirect jumps is therefore history-sensitive, which is why the `ret` tests used identical history in training and test.
- One e4 `jr` control also touched the line after an earlier `ret`. This fits the wrong path continuing from T1 into another `ret` on a never-written slot.
- "Never written" means since the start of the simulated program. Whether anything else (such as a context switch) could clear entries was not tested. Only target alpha was measured.
