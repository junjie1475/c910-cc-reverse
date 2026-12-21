# R7 — BTB capacity (target: alpha)

## Answer

- **Observable BTB levels: 1.**
- **Level 1 capacity: 256 entries**, direct-mapped (256 sets x 1 way), indexed at 2-byte granularity by PC bits [8:1]
  (branches whose PCs differ by a multiple of 512 bytes evict each other).
- **Smaller/faster level in front: none observed.** Taken-branch cost is flat at about 1 cycle per jump right up to 256 branches.
- **Larger second level behind: none observed**, tested up to 32768 branches. Past 512 conflicting branches,
  a revisited branch costs the same as one never executed before.
- BTB miss cost: about 2.3 extra cycles for direct unconditional jumps, about 8 for always-taken conditional branches.
- UNDETERMINED: tag width, and the size of the separate structure that appears to supply indirect-jump (`jalr`) targets.
- Only `alpha` was measured (the task names no target); `beta` and `gamma` are UNDETERMINED.

## Evidence

Results: E1 = `results/e1/gem5-o56low_R7_179788802530129`, E2 = `results/e2/gem5-o56low_R7_179788816618221`.
All values are mean cycles per branch in the steady state, for a chain of N taken branches, one every S bytes.

**1. Capacity knee (E2).** An odd number of 2-byte units per step reaches every index, so N = 256 fits whatever the footprint.

| branch, S | 128 | 248 | 256 | 264 | 272 | 288 | 320 | 384 | 448 | 512 | 1024 | 4096 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| c.j, 6   | 1.22 | 1.13 | **1.13** | 1.27 | 1.40 | 1.67 | 2.08 | 2.69 | 3.13 | 3.47 | 3.44 | 3.41 |
| c.j, 10  | 1.16 | 1.13 | **1.13** | 1.28 | 1.40 | 1.65 | 2.05 | 2.65 | 3.08 | 3.40 | 3.37 | 3.36 |
| c.j, 34  | 1.25 | 1.14 | **1.13** | 1.27 | 1.38 | 1.58 | 1.92 | 2.43 | 2.81 | 3.09 | 3.91* | 7.92* |
| jal, 6   | 1.25 | 1.16 | **1.16** | 1.31 | 1.46 | 1.75 | 2.21 | 2.89 | 3.38 | 3.75 | 3.72 | 3.70 |
| beq taken, 6  | 1.36 | 1.24 | **1.23** | 1.73 | 2.18 | 3.01 | 4.41 | 6.46 | 7.95 | 9.09 | 9.06 | 9.04 |
| beq taken, 10 | 1.20 | 1.24 | **1.23** | 1.74 | 2.19 | 2.99 | 4.38 | 6.49 | 7.98 | 9.09 | 9.06 | 9.05 |

(*) instruction-cache misses; the code footprint exceeds about 32 KB.

S=2 (c.j back to back) has the same knee, repeated at base offsets 0, 64 and 338 bytes: 1.13–1.14 at N=256, about 2.60 at 384, 3.32–3.34 at 512.

**2. Associativity.** Total cycles rise linearly from N=256 to N=512 and only then are all branches missing
(S=2 totals: 256: 289, 320: 645, 384: 1000, 448: 1356, 512: 1708). That is the direct-mapped signature: each
branch beyond 256 evicts one other, giving 2(N-256) misses. LRU with W ways would saturate at 256(1+1/W).

**3. Index bits.** Even strides use fewer indices, and the knee shrinks as predicted (E1, E2): S=4 holds 128 (1.16)
and all miss at 256 (3.55); S=8 holds 64 (1.33) and all miss at 128 (3.61); S=16 already misses at 64 (3.73).

Two jumps D bytes apart (E2, total cycles; 29 = both hit, 36 = both miss):

| D | 64–510 (9 values) | 512 | 514–768 (4 values) | 1022 | 1024 | 1026 | 1536 | 2046 | 2048 | 2050 | 4096 | 131072 | 524288 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| cycles | 29 | **36** | 29 | 29 | **36** | 29 | **36** | 29 | **36** | 29 | **36** | **36** | **36** |

Just two branches conflict, so there is one way per set. At D=256 two jumps are fine but the third (512 from the first) conflicts.

**4. No second level.**

- Taken conditional branches, S=8 (E1): 9.23 at N=128 and 9.00 at N=32768, with no intermediate plateau.
- First-ever pass versus steady state, total cycles: c.j S=2 N=8192: 26893 vs 26880; c.j S=6 N=2048 (E2): 7019 vs 7008;
  beq S=8 N=8192: 73799 vs 73792. Having seen the branch before gives no benefit once it has left the 256-entry table.

**5. No smaller first level.** S=2 totals grow by 32 cycles per 32 added jumps from N=96 to N=256
(129, 161, 193, 225, 257, 289): exactly 1 cycle per jump with no step.

## Method and caveats

- 2 jobs, 76 simulations, all exited normally. A program writes chains of taken branches into fresh memory, warms them
  (4–8 passes), then times 4–8 passes with `rdcycle`. `rdinstret` in E1 confirmed exactly N + 10 instructions for every chain.
- Instruction cache ruled out: the knee stays at 256 branches for footprints from 512 B (S=2) to 16.9 KB (S=66), while S=4
  chains of the same or smaller footprint miss. Straight-line nops show no slowdown up to 24 KB. At strides of 4 KB and
  above, instruction-cache conflicts add cost for more than about 6 lines, so associativity was taken from two-branch tests.
- Loop buffer or fetch window ruled out: S=66 spreads 256 hits across 16.9 KB, yet two jumps 512 B apart miss.
- Direction predictor ruled out as the cause: unconditional and always-taken conditional branches share the same knee.
- Conflict pairs fail at every tested multiple of 512 B up to 512 KB, so no higher PC bits tested are hashed into the index.
- Small-N means (below about 32) are dominated by the roughly 25-cycle timing and call overhead and were not used for cost claims.
- Indirect `jalr` chains behave differently (5.0–5.1 cycles at N=512, about 10 by N=2048), with a gradual rise that starts
  before 256 for some strides. This suggests a separate indirect-target predictor. It was not characterised and is not counted as a BTB level.
- A second level whose hit is no faster than a complete miss would be invisible to timing; "one level" means one observable level.
