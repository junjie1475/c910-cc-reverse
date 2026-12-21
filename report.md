# R9: How direction-predictor state is indexed and shared (gem5 RISC-V O3, target `alpha`)

## Answer

- **(a) Is branch history private per core or shared?** It is **private**. More strongly, no predictor state is shared between the two cores. I could not find any global or local branch history that the direction predictor uses. It behaves like a per-branch 2-bit saturating counter (bimodal): it cannot learn an alternating T/N branch, and it cannot learn Y = X (Y repeats the outcome of the branch just before it). Two threads ran at the same time on the 2 hardware contexts, which are separate cores and not SMT. The thread on core 1 trained the *same PCs* in the opposite direction, or flooded random branches. Neither changed core 0's timing by even 0.001 cycle per iteration, in any test.
- **(b) Do different branches alias into a finite set of index entries?** I **never observed direction-predictor aliasing.** Probe branch A was always taken; branch B, at a different address, was never taken. Places tested:
  - every 16-byte offset from 16 B to about 2.1 MB;
  - 4-, 8- and 12-byte sub-offsets up to about 4 KB;
  - every power-of-two offset up to 8 MB.
  
  If A and B had shared a counter, it would cost about 1 extra mispredict (~10 cycles) per iteration. The measured excess was always ≤0.11 cycles per iteration.
  - What this means: if the direction state is an untagged table indexed by an XOR/linear hash of the PC, it has **at least 2^15 entries**. The other possibilities are that it is tagged or non-linear, or that never-taken branches do not disturb other branches' state.
  - The real table size and index function are **UNDETERMINED**: I never managed to cause one direction-aliasing event, so I have no positive control.
  - Finite aliasing does exist in the **BTB** (the target buffer, not the direction predictor). Two taken branches whose addresses differ by a multiple of **512 bytes** conflict. That costs about 8.5 cycles per taken branch, and the 512-byte period is consistent with about 128 index sets over PC[8:2]. These BTB conflicts explain every "alias-like" anomaly I saw.
- **(c) Does training in one address space interfere with prediction in another?** **No interference was observed.** A `fork()`ed child, a separate address space at the same virtual PCs, ran on the other core at the same time as the parent's measurement. It trained the parent's branch PC in the opposite direction. The parent's results were identical to a control where the child exited immediately (allT 1.001, allNT 2.001 cycles per iteration in both).
  - Same-core, cross-address-space interference is **UNDETERMINED**. In SE mode two processes can never share a core: there is no scheduler, only 2 contexts exist, and there is 1 thread per core. Because the predictor appears to keep no history and no state is shared between cores, the only way left to interfere would be aliasing in a single core's table, and that could not be tested across processes.

## Evidence

The simulator is deterministic: repeated runs and reps give the same numbers to about 0.01 cycle. `rdcycle` works: 4 dependent adds take exactly 4.000 cycles per iteration, and `clock_gettime` gives 0.5 ns per cycle, so the clock is 2 GHz (results/j1/*/log.txt run `probe`). There are 2 contexts: `nprocs_onln=2`, 1 extra pthread works, and a 2nd fails with EAGAIN (run `thr`).

**Mispredict cost and no-history evidence** (results/j2/gem5_R9_17978798747045, run `hist`; loop of `lbu; beqz skip; ...`; cycles per iteration):

| pattern | K=0 nops | K=64 | K=256 | 2-bit counter expectation |
|---|---|---|---|---|
| all-NT / all-T | 2.00 / 1.00 | 11.34 / 11.51 | 43.34 / 43.51 | 0 miss |
| 01 (alternate) | 12.00 | 15.51 | 47.51 | 50–100% miss, depending on counter phase (mt2 saw 7.00 = 50%) |
| 0011 | 9.51 | 17.76 | 49.76 | 3 of 4 miss |
| 001 | 5.34 | 13.67 | 46.01 | 1 of 3 miss |
| 0001 | 4.50 | 13.50 | 45.50 | 1 of 4 miss |
| 00000001 | 3.25 | 12.38 | 44.38 | 1 of 8 miss |
| random | 6.67 | 15.44 | 47.78 | 50% miss |

The penalty is about 10 cycles per mispredict. Each periodic pattern costs exactly what a bimodal 2-bit counter predicts. Even with 256 nops per iteration, which fill the ROB and remove any lag in a commit-time history update, the predictor learns nothing.

Correlation test, where X is random and Y repeats X (cycles per iteration):

| K | Y=X | Y=!X | Y=const | Y=independent random |
|---|---|---|---|---|
| 0 | 11.16 | 10.91 | 7.69 | 12.01 |
| 64 | 21.43 | 21.41 | 16.31 | 21.55 |
| 256 | 53.90 | 53.91 | 48.00 | 53.88 |

Y=X costs as much as an independent random Y, so history is unused. j1 run `corr` showed the same for 0–128 always-taken filler branches placed between X and Y.

**(a) Cross-core test** (results/j2/gem5_R9_17978798747045, run `mt2`; T0 measures, T1 runs at the same time; values are cycles per iteration, identical in rep0 and rep1):

| T1 activity | T0 allT | allNT | alt | rand | indep8 ALU | corr Y=!X | T1 chunks done during T0's measurements |
|---|---|---|---|---|---|---|---|
| none | 1.001 | 2.001 | 7.001 | 6.721 | 2.001 | 11.028 | 0 |
| same PC, always NT | 1.001 | 2.001 | 7.001 | 6.721 | 2.001 | 11.028 | 1114 |
| same PC, always T | 1.001 | 2.001 | 7.001 | 6.721 | 2.001 | 11.028 | 2196 |
| same PC, random | 1.001 | 2.001 | 7.001 | 6.721 | 2.001 | 11.028 | 355 |
| independent ALU | 1.001 | 2.001 | 7.001 | 6.721 | 2.001 | 11.028 | 1141 |
| corr, random | 1.001 | 2.001 | 7.001 | 6.721 | 2.001 | 11.028 | 385 |

The indep8 ALU throughput does not change when T1 runs ALU work, so the two contexts are separate cores, not SMT. j1 run `mt` (a corr test with T1 using the same code and inverted correlation) also showed no change.

**(c) Cross-address-space test** (results/j2/gem5_R9_17978798747045, runs `fk0` and `fk1`): in `fk1` the child ran lbk_0 on all-NT data (the parent's PC, opposite direction) from 2.4 µs to 2003 µs, 3717 chunks. The parent's 4 measurement windows (2.4–247 µs) all overlapped it and read allT 1.001 / allNT 2.001. That is identical to the pre-fork value and to `fk0`, where the child exited immediately.

**(b) Aliasing scans**
- Pair scan: results/j3/gem5_R9_179788409228010.
  - Setup: A at 0x30000 (and 0x840000 / 0x850000 / 0x860000 for the +4 / +8 / +12 families). B was placed at offsets 16..65536 in 16-byte steps, at 16j+{4,8,12} for j ≤ 256, and at 2^17..2^23.
  - Excess = (TN+NT−TT−NN)/2 stayed in [−8, 0.11] over 4871 placements. No placement showed both TN and NT raised, which is the direction-aliasing signature.
  - TT rose by +17 cycles at all 135 offsets that are multiples of 512 B, while TN and NT stayed normal. That is the BTB conflict.
- Group scan: results/j5/gem5_R9_179788461128089, runs `g0` and `g8192`.
  - Setup: A is always taken; each chunk holds 1023 never-taken branches at a 16-byte stride, and 257 chunks together cover offsets up to 2.1 MB from A=0x30000 and from A=0x240000.
  - TN2−NN2 = 8.70 cycles in **every** chunk, to 0.01. The constant 8.70 is a BTB conflict between A and each chunk's end jump, which sits at a 0 mod 512 address. No chunk adds the ~10 cycles a shared counter would.
  - Note: the first TN column in that log includes a warm-up transient. Use the TN2 and NN2 columns.
- Original pair test: results/j1/gem5_R9_179787800518210 runs `pair0` and `pair32`, reproduced exactly in j5 run `pair32`, with symbol addresses in j5 build.txt.
  - With P=32 padding, TN and NT rose at d = 4096, 512K and 4M (and NT at 64). TT was also high (31 vs 15) at each of those d's.
  - From the nm addresses: the padding branches include one at an address that is 0 mod 512, for example 0x24000, 0x24800 and 0x24c00. Those collide in the BTB with A/B, which also sit at 0 mod 512. So these are BTB conflicts, not direction aliasing.

## Method and caveats

- **How I ran the tests:** hand-written RV64 assembly, generated by gen.py in each exp/ directory, and timed with `rdcycle`.
  - To count mispredicts I compared against same-layout controls: TT/NN for the pairs, and all-T/all-NT for the patterns.
  - Mispredict cost was calibrated from random and periodic patterns.
- **Discarded job: j2 alias runs.** Their branches targeted PC+4, so taken and not-taken lead to the same next PC and a wrong direction costs nothing. All conclusions use branches that skip at least one instruction.
- **Discarded job: j4.** A code-layout bug (an illegal instruction in the padding) crashed both runs.
- **The aliasing bound depends on assumptions.**
  - It covers the 15-dimensional XOR subspace of offsets that do not touch A's set bits 16–17. A linear index with fewer than 2^15 entries would have to alias somewhere in that set.
  - Every pollutant branch was never taken. If the design only stores or updates direction state for branches that hold a BTB entry (taken at least once), or uses tags, these tests could not see aliasing. I could not build a positive control, meaning two distinct PCs that are known to share a counter.
  - A taken pollutant against a never-taken probe cannot show a direction miss either, because the never-taken probe has no BTB entry.
- **Why "no history" is solid:** many patterns that need history were tried, with and without ROB-filling nops and with filler branches. All match a pure 2-bit counter quantitatively. A TAGE, gshare, tournament or local-history predictor would learn period-2 alternation and Y=X.
- **Limits on (a) and (c):** there are only 2 cores and SE mode. Same-core sharing between threads or processes cannot be created: there is no SMT and no context switching. So "shared within a core across contexts" is UNDETERMINED. Across cores there is no shared state, at the 0.001 cycle per iteration resolution.
- **Jobs used:** 5 (j1–j5).
