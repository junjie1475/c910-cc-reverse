# R7 — BTB capacity (target: alpha)

## Answer

- **Observable BTB levels: 1.**
- **Level 1 BTB: 256 entries**, **direct-mapped** (1 way), indexed by **PC[8:1]**: the low PC bits at 2-byte granularity, so the index repeats every 512 bytes of code. It has tags, and PC bits 9 and above are not hashed into the index. Unconditional `jal`/`c.j` and conditional branches use the same structure.
  - A hit costs 1 cycle per taken branch, with no bubble.
  - A miss costs about 2.5 cycles for a direct jump (most likely fixed at decode) and about 7.9 cycles for a taken conditional branch (most likely fixed at execute).
- **Second-level BTB: none observed.** The miss cost stays flat from just past 256 entries out to 32768 `jal` branches (128 KB of code) and 16384 conditional branches (64 KB of code).
  - The only later rises appear at about 32 KB of code footprint whatever the stride. That matches the instruction cache, not a BTB.
  - A second level that costs exactly the same as a full miss, or that holds more than about 32K entries, would not show in these tests. On that point the answer is UNDETERMINED, but no evidence for one was seen.
- The effective capacity depends on the branch spacing. The full 256 entries are reachable only with 2-byte (RVC) spacing. With 4-byte spacing only 128 branches fit, with 8-byte spacing 64, and so on.

## Evidence

Timer check: `rdcycle` counts core cycles. 100000 dependent `addi` take 100064 to 100424 cycles, `rdinstret` reads 102041, and `clock_gettime` reads 50 µs, so the clock is 2 GHz. All results below are rdcycle per taken branch. Each loop iteration also includes about 1 cycle of tail overhead. Repeated runs gave identical numbers (min = median = max).

### 1. Capacity sweep: a chain of N taken jumps at a fixed byte stride (results/b1/gem5_R7_17978766915706, results/b2/gem5_R7_17978771675808, confirmed in results/b3/gem5_R7_179787761428026)

| kind / stride | last N that fits | first N that misses | footprint at the knee | plateau (cyc/branch) |
|---|---|---|---|---|
| c.j, 2 B | 256 (1.004) | 264 (1.140) | 512 B | 3.28 |
| jal, 4 B | 128 (1.008) | 136 (1.272) | 512 B | 3.53 |
| jal, 8 B | 64 (1.016) | 96 (2.719) | 512 B | 3.54 |
| jal, 16 B | 32 (1.031) | 48 (2.729) | 512 B | 3.55 |
| jal, 32 B | 16 (1.063) | 24 (2.625) | 512 B | 3.04 |
| beq x0,x0, 4 B | 128 (1.008) | 136 (1.890) | 512 B | 8.89 |
| beq, 8 B | 64 | 96 (6.344) | 512 B | 9.00 |
| beq, 16 B | 32 | 64 (9.016) | 512 B | 9.02 |

- The knee always sits at 512 bytes of code, which is 256 slots of 2 bytes.
- The shape just past the knee fits a direct-mapped table exactly. For jal at 4 B spacing and N=136, 144, 160, 176, 192, 224, the predicted fraction of branches that miss is 2(N-128)/N. That predicts 1.27, 1.56, 2.01, 2.38, 2.68, 3.16 cycles, against 1.272, 1.577, 2.031, 2.404, 2.693, 3.201 measured.
- c.j at 2 B spacing fits the same way: 1.14, 1.26, 1.51, 1.92, 2.52 predicted for N=264 to 384, against 1.140, 1.261, 1.511, 1.916, 2.524 measured.
- With 2 ways, sets holding 2 branches would still hit, which gives clearly different values. For example, jal at 4 B spacing with N=192 would read about 3.5, but 2.69 was measured.
- The 2-byte and 4-byte knees both landing at 512 B rule out an index of PC>>2. That index would put those knees a factor of 2 apart in footprint.
- Plateaus are flat out to N=32768 (jal at 2 B and 4 B spacing) and N=16384 (beq at 4 B spacing). That means no second level.
- At wider spacing, cost rises again at 32 KB of footprint: N=4096 at 8 B, 2560 at 16 B, 1280 at 32 B. The rise starts at the same footprint for every stride, which points to the instruction cache.

### 2. Conflict tests: K jal at a large power-of-two stride (results/b2/gem5_R7_17978771675808, results/b3/gem5_R7_179787761428026)

All values are cycles per branch.

| stride | K=2 | K=3 | K=4 | K=5 | K=8 | K=9 | K=16 | Interpretation |
|---|---|---|---|---|---|---|---|---|
| 64 | 1.50 | 1.33 | 1.25 | 1.20 | 1.125 | **1.667** | 4.06 | sets wrap after 8 branches (512 B) |
| 128 | 1.50 | 1.33 | 1.25 | **2.40** | 4.13 | | | wrap after 4 |
| 256 | 1.50 | **3.33** | 4.25 | | | | | wrap after 2 |
| 512, 1024, 2048 | **4.50** | 4.33 | 4.25 | 4.20 | 4.13 | | | 2 branches in one set always miss, so 1 way |
| 768 | 1.50 | 3.33 | | | | | | 768 mod 512 = 256: same as stride 256 |
| 1026 | 1.50 | 1.33 | | | | | | index includes PC bit 1; bits 9 and above are not used |
| beq 256 / 512 | 1.50 / **9.50** | 6.67 / 9.33 | | | | | | conditional branches share the same table |

- At K=9 with stride 64, only the 2 branches that share a set miss. That adds about 5 cycles per iteration, or about 2.5 cycles per miss.
- At 4 KB and wider strides, K≥4 to 8 gets much more expensive (10 to 18 cycles per branch). Those branches also collide in one instruction-cache set, so that rise is the instruction cache and was not used for BTB conclusions.

## Method and caveats

**Method.**
- `exp/b*/btb.c` builds a chain of N direct jumps at run time in a fresh mmap'd area. The slot kinds are `jal x0`, `c.j`, or an always-taken `beq x0,x0`.
- The slots sit at a fixed byte stride. Each group of 64 is visited odds first, then evens, so no jump ever targets its own fall-through address. A BTB miss therefore always costs a redirect.
- A small tail decrements the loop count and returns to the start through `jalr`. There are 3 warm-up passes, then 3 to 5 timed repetitions. Each run reports rdcycle per branch.

**Controls.**
- Timer calibration against a chain of dependent adds.
- Several strides, to tell PC indexing apart from raw capacity, and 2-byte against 4-byte spacing, to pin down the lowest index bit.
- Conditional against unconditional branches: two different miss costs, one knee.
- Conflict sets at 512·k strides, with a 1026-byte stride as a negative control.
- Footprint sweeps out to 128 KB, to separate the instruction cache from the BTB.

**Ruled out.**
- *Instruction-cache capacity as the cause of the 512 B knee:* the knee is at 512 B for every stride, while the instruction cache shows up at 32 KB.
- *2 or more ways:* 2 branches 512 B apart always miss, and the partial-miss values fit a direct-mapped table.
- *Index from PC>>2:* ruled out by the matching 2 B and 4 B knees.
- *Higher-bit index hashing:* ruled out by the 1024/2048/65536 strides at K=2, which all miss, and the 1026 stride, which hits.

**Remaining uncertainty.**
- A second level whose hit cost equals the decode-redirect cost could not be seen with `jal`. It would have shown with `beq`, where a miss costs about 7.9 cycles, if it held conditional branches.
- A second level larger than about 16K to 32K entries is outside the range tested.
- Strides of 510, 1022 and 2046 B gave 2.5 cycles at K=2, between a hit (1.5) and a miss (4.5). In those layouts one jal straddles a 64 B cache-line boundary, while at 1026 B it does not and that stride hits cleanly. Line-straddle fetch cost is the likely cause, not a BTB conflict, but this is not independently verified.
- Whether the tag is full or partial is not determined.

**Jobs used: 5.** These were b1 three times (first crashed on syscall 259 from `__builtin___clear_cache`, second hit a grouping bug partway), b2 once and b3 once.
