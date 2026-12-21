# R9 - Predictor indexing, aliasing, cross-context interference (target `alpha`)

## Answer

- **Predictor form:** the behaviour is that of a single PC-indexed table of 2-bit saturating counters (predict taken when the counter is >= 2). No global or local history affects the prediction.
- **(a) Private or shared across cores: PRIVATE per core.** The target has 2 cores. Training on core 1, at the same PC or an aliased PC, sequentially or concurrently, never changed core 0's predictions. "Branch history" here means the counters. No history register has a visible effect, so whether an unused one exists, or is shared, is UNDETERMINED.
- **(b) Aliasing into a finite set: YES.**
  - There are **512 entries, index = PC[9:1]** (`(PC >> 1) mod 512`), with no tags.
  - Two conditional branches share a counter exactly when their PCs differ by a multiple of **1024 bytes**. Bit 1 is part of the index, so branches 2 bytes apart are distinct.
  - Address bits 10 to 37 are ignored: no XOR folding or hashing, and no history in the index.
  - Aliasing is destructive (opposite directions) or constructive (same direction).
  - A `ret` also trains the counter at its own PC towards taken. For direct `jal` this is UNDETERMINED.
- **(c) Interference between address spaces: YES, when they run on the same core.**
  - Counters are neither tagged by address space nor flushed when the process changes. A later process inherits the counters left by an earlier one, at the same virtual PC or any virtual PC congruent mod 1024.
  - The effect is as strong as between two threads of one address space, and it survives an intervening third process.
  - Processes on different cores do not interfere, as in (a).
  - This was tested with processes run one after another on a core. Time-sliced switching could not be tested.

## Evidence

Timing is `rdcycle; branch; rdcycle`. A correct prediction always costs 12 cycles; a mispredicted taken branch costs 17 and a mispredicted not-taken branch 21 (e1 `basic`). The classes do not overlap.

Results paths:

| Job | Path |
|---|---|
| e1 | `results/e1/gem5-o56low_R9_179788807330438` |
| e2 | `results/e2/gem5-o56low_R9_179788971717881` |
| e3 | `results/e3/gem5-o56low_R9_17978898427790` |
| e4 | `results/e4/gem5-o56low_R9_179788990311676` |

**Counter type (e2 `model`).** Per-execution hit/miss was compared with software n-bit counters, 4000 executions per sequence. There were 10 sequences (random, biased, periods 2/3/4/8, TTNN, runs, copy of the previous branch), 3 sites and 3 preceding-history modes (none, 64 constant branches, 32 random branches).

- The 2-bit model matched **100.00%** in 73 of 90 cases. On random data the 1-, 3- and 4-bit models match about 75%, 75% and 61%.
- The other 17 cases are all site 1 with a history helper. Its index (163) falls inside the constant helper's index range (starts at 120), so this is aliasing with the harness; see e3 below.
- Fixed patterns are never learned: period 2 misses 50%, TTNN 75%, a period-8 pattern 87.5%. A branch that copies the immediately preceding random branch misses 50%. This rules out useful local or global history.

**Index function**

| Test | Result |
|---|---|
| Every 2-byte offset d in -520..520 and -40..1064 (plus a multiple of 1024), 5 victims each (e2 `scan`) | Aggressor not-taken flips a taken-trained victim 5/5 at d = 0 and 1024, **0/5 at every other d** |
| Rescue test (aggressor taken fixes a not-taken victim), same scan | 5/5 at d = 0 and 1024 with control 0/5. The only other hits are at d = -16 and 1008, which are the `ret` effect below |
| Single address-bit differences, D = 2^k for k = 10..37 (e2 `bits`) | flip 16/16 and rescue 16/16 for every k; rescue control 0/16 |
| Same with D + 512 | flip 0-1/16, rescue 0/16 |
| 200 random multiples of 1024, up to 16 MB | flip 200/200, rescue 200/200 |
| 200 random non-multiples | flip 7/200, rescue 4/200 (background) |

**Capacity (e4 `dense`).** Random directions were stored in N consecutive halfword indices, then the first 512 (or 256) were read back. Range over 4 repeats:

| N written | 256 | 512 | 768 | 1024 | 2048 |
|---|---|---|---|---|---|
| Wrong on readback | 0.4-1.2% | 0.8-1.4% | 26% | 46-48% | 48-50% |
| Expected for 512 entries | 0 | 0 | 25% | 50% | 50% |

**Aliasing with ordinary code (e3 `ov`).** One site was placed at each of the 512 indices. All 64/64 and 32/32 sites sharing an index with a helper's conditional branch deviated from the isolated 2-bit model. Of the non-sharing sites, 73/448 and 46/480 deviated. These are probably other harness branches and returns, which I did not decode.

**`ret` (e4 `unc`).** Two executions of a `ret` at an aliased PC flip a saturated not-taken victim in 32/32 cases. One execution, or a non-aliased `ret`, flips 0/32.

**(a) Cross-core**

| Test | Core 0 result |
|---|---|
| e1 `xc0`: core 0 trained taken, then opposite training by itself (positive control) | 16.7 cycles (mispredicted) |
| Same, opposite training by core 1 | 12.3-12.4 cycles, equal to no training (12.3). Same outcome with constant and random histories, 3 repeats each |
| e2 `conc`: core 1 hammers the opposite direction while core 0 runs, same or aliased PC, both directions, 2 repeats | **0/4000 misses in all 8 cases** |
| Same-core interleaved control for `conc` | 1000/1000 misses in 6 of 8 cases. The two aliased cases with a not-taken victim show 0/1000, because the taken aggressor also evicts the victim's branch-target entry |
| e2 `xfer`: does core 0 inherit core 1's training? | No. Misses 61-62/64 after own not-taken training and 26/64 after own taken training, whichever direction core 1 trained |

**(c) Address spaces (e2 `asproc`, with `asthr` as the same-address-space control).** Process 1 trains 64 sites on cpu 1 and exits. Process 2, with a different pid, then runs on cpu 1. A private variable changed by process 1 (5 to 105) still reads 5 in process 2, which confirms separate memory.

| Probe in the second context | Processes: trained NT / T | Threads: trained NT / T |
|---|---|---|
| First execution, taken: misses of 64 | 58 / 18 | 58 / 25 |
| First execution, not-taken | 5 / 46 | 6 / 39 |
| Taken, with an idle third context in between | 58 / 23 | 58 / 27 |
| Not-taken, with an idle third context in between | 6 / 41 | 6 / 37 |
| Second taken execution, same PC | **50 / 2** | 51 / 2 |
| Second taken, PC + 1024 | **50 / 2** | 51 / 2 |
| Second taken, PC + 77*1024 | **50 / 2** | 51 / 2 |
| Second taken, PC + 512 (non-aliased control) | 50 / 50 | 46 / 46 |
| Second taken, PC + 5376 (non-aliased control) | 49 / 49 | 45 / 45 |
| Second taken, PC + 3074 (non-aliased control) | 50 / 50 | 42 / 42 |

With the child on cpu 1 and the parent on cpu 0, the parent missed 5/64 whichever direction the child trained.

## Method and caveats

- Branch sites were generated at run time at chosen addresses. Jobs used: 4 of 10.
- **Branch-target conflicts were separated from direction aliasing.** A taken aggressor at any multiple of 512 bytes also makes the victim cost 17 cycles, by displacing its target entry. Direction aliasing was therefore shown with not-taken aggressors, which do not displace it (no effect at +512), and with the rescue test, which refills the target entry first.
- **`jal` is UNDETERMINED:** an aliased `jal` caused 0/32 flips, but it may have displaced the victim's target entry and hidden the effect.
- Process tests are not at 0/64 and 64/64 because process start-up, exit and printing code uses the same 512 counters and the target buffer. The conclusions rest on the contrast between trained directions and on the non-aliased controls.
- Second processes were made with a raw `clone` without shared memory. In e1 the two fork runs hung after the first child (apparently in `wait4`) and timed out; e2 replaced the wait with a delay and completed.
- Two processes cannot be time-sliced on one core here, so a flush on a real context switch is untested. Process exit and start on the same core does not flush.
- The first dense readback (e3) was about 50% wrong at every size. Readback in ascending order let each site's `ret` disturb the site 16 bytes later. e4 reads in descending order; the `ret` effect was then confirmed directly.
- Address bits above 37 were not tested. PC bit 0 is always zero.
