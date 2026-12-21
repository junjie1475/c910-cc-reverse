# R8: branch-history parameters of the conditional direction predictor (target `gamma`)

## Answer

- **Uses global branch history: YES.** A random branch B that repeats an earlier random branch A is predicted with 0 misses while A is within reach.
- **Global history length used for indexing: 13 bits, i.e. the 13 most recent branches, 1 bit each.** The 13th most recent outcome still selects different state; the 14th, 15th and 16th do not.
- **What enters the history:** not-taken conditionals, taken conditionals and direct unconditional jumps (`j`) each use one position. Non-branch instructions use none. Calls, returns and indirect jumps: UNDETERMINED (not tested).
- **Indexing scheme of the global component: the history alone (GAg style), index = last 13 outcomes, with no branch-PC contribution.** Two branches at different PCs with the same 13-bit history share state and destroy each other's predictions, for every PC difference tried (21 values, 0x4 to 0x40000 range, single- and multi-bit). It is not gshare (PC XOR history) and not gselect (PC concatenated with history).
- **Implied size:** 2^13 = 8192 distinct global contexts. This is inferred from the 13 independent index bits; the physical table size and counter width were not measured.
- **There is also a per-branch local-history component, about 10 bits long.** It predicts periodic patterns when the global history is constant. So the predictor is a hybrid of local and global (tournament-like). How the chooser is indexed, and how the local tables are indexed or sized: UNDETERMINED.

## Evidence

Miss fractions are over the last 2/3 of the iterations of each run. A timed branch costs 113 cycles when predicted and 122 or 123 when mispredicted; the threshold is 118. All-taken and all-not-taken baselines were 0.000 in every row used here.

### 1. Reach of the history (`results/hist4/gem5-o56low_R8_1797890084812`)

Loop: random A, N filler branches, B, flush branches. Miss fraction of B, NT fillers, first layout/seed (second in brackets):

| N fillers | B = independent random | B = A | B = !A |
|---|---|---|---|
| 0-11 (0,4,8,9,10,11) | 0.48-0.51 | 0.000 (0.000) | 0.000 (0.000) |
| 12 (A is 13th most recent) | 0.500 | 0.342 (0.363) | **0.000 (0.000)** |
| 13 (A is 14th) | 0.505 | 0.380 (0.351) | **0.520 (0.514)** |
| 16 | 0.491 | 0.338 (0.351) | 0.490 (0.519) |
| 24 | 0.496 | 0.323 (0.300) | 0.500 (0.494) |

- `j` fillers give the same edge: B = !A is 0.000 at N=12 and 0.521 (0.513) at N=13.
- Taken-conditional fillers: 0.241 (0.260) at N=12 and 0.521 (0.514) at N=13.
- With `nop`s in place of branches, B stays at 0.000 up to at least N=128 (`results/hist3/gem5-o56low_R8_179788941030233`, run `o_pn`). The reach is counted in branches, not instructions.

### 2. PC against history in the index (`results/hist5/gem5-o56low_R8_179789093026759`, `results/hist7/*`, first run of `results/hist6/*`)

Two blocks with identical layout, `delta` bytes apart. Each has 8 pre-branches, a random A, 8 NT fillers and B. A1 and A2 are independent; B1 = A1 and B2 = !A2. If B1 and B2 share state they fight. One history bit of block 2 is then flipped (bit 0 = most recent; bit 8 is A itself).

Miss fraction of B2:

| delta | no flip | flip any one of bits 0-7, 9-12 | flip 13 | flip 14 | flip 15 |
|---|---|---|---|---|---|
| 0x10004 | 0.472 | 0.000 | 0.491 | 0.498 | 0.453 |
| 0x10040 | 0.477 | 0.000 | 0.503 | 0.463 | 0.449 |
| 0x500 | 0.473 | 0.000 | 0.488 | 0.499 | 0.453 |
| 0x40100 | 0.473 | 0.000 | 0.491 | 0.499 | 0.454 |
| 0x3a94 | 0.455 | 0.000 | 0.517 | 0.461 | 0.468 |
| 0x7728 | 0.451 | 0.000 | 0.505 | 0.457 | 0.463 |
| 0x1b350 | 0.456 | 0.000 | 0.488 | 0.468 | 0.461 |
| 0xf18 | 0.477 | 0.000 | 0.499 | 0.445 | 0.465 |
| 0x6294 | 0.451 | 0.000 | 0.504 | 0.474 | 0.449 |

The other 12 deltas (0x10008, 0x10010, 0x10020, 0x10080, 0x10100, 0x900, 0x1100, 0x2100, 0x4100, 0x8100, 0x20100, 0x12e94) give the same pattern. `python3 summ.py <log.txt>` prints all of them.

- **Control:** with B2 = A2 (agreeing) and no flip, the misses fall from about 0.47 to 0.17-0.25, so the conflict depends on opposite outcomes. The remainder is explained below.
- **Against gshare:** a PC difference would remove the conflict with no flip, and one compensating flip would restore it. Neither happens.
- **Against gselect:** a PC difference in the selected bits would remove the conflict. It never does.
- **History length again:** bits 0-12 separate the contexts and bits 13-15 do not. This gives 13 independently of section 1.

### 3. Local component (`results/hist3/gem5-o56low_R8_179788941030233`, run `o_tn`, first lines)

A is constant and 80 constant fillers per iteration make the global history constant. B follows a pattern with one odd outcome every P iterations.

| P | 2-11 | 12 | 13 | 16 | 20 | 40 |
|---|---|---|---|---|---|---|
| miss | 0.000 | 0.083 (=1/12) | 0.077 (=1/13) | 0.062 | 0.050 | 0.025 |

Exactly one miss per period from P=12 on means that 10 identical outcomes fill the local history. Random patterns with P=2-24 are predicted perfectly. This was one run with one filler type.

## Method and caveats

- Seven jobs: hist1 to hist7. Only hist3 (nop and local tests), hist4, hist5, hist6 (one run) and hist7 support the numbers above.
- **Discarded data:**
  - hist1 used whole-loop time. It showed a knee at N of about 12, but could not separate A misses from B misses.
  - hist2's timed window hid part of the misprediction cost, so its miss fractions are wrong.
  - hist2 and hist3 replayed the same random sequence for every variant, which the predictor partly memorised. Later jobs use fresh data for every run.
  - The hist3 two-block runs had a threshold above the misprediction cost, so their zeros mean nothing.
  - In the hist4 two-block runs, taken branches always missed for many deltas, or the histories of the two blocks differed. I do not use them.
  - hist6 stopped at build time after one delta, because no valid layout was found for the next. hist7 repeats the test with other deltas and seeds.
- **Taken-target conflicts.** In hist4, taken branches a multiple of 512 bytes apart always cost a redirect, probably a small target buffer. The hist5-hist7 generator gives every taken branch a different `(pc>>2)&127`, and the baselines confirm that this works.
- **Residual misses below 0.5** when B = A (about 0.17 in section 2, 0.34 at N=12). A PC-free index predicts them. When A is not taken, the last NT filler sees the same 13 outcomes as B does when A is taken, so it trains that entry the opposite way. The effect appears for B = A and is absent for B2 = !A2, as expected. With NT flush branches as well (`o_nn` runs), B = !A shows 0.22-0.26 misses at N=8-12 and 0.51-0.52 at N=13; the edge is the same, and I attribute the partial misses to the same kind of sharing. I did not model the exact rates, nor the 0.30-0.39 seen for B = A beyond reach, where B = !A and independent B are at 0.5.
- **Repeats.** hist5 uses one data seed for all 15 deltas, so those rows are not independent samples. hist6 and hist7 add 6 deltas with 5 other seeds. Section 1 has two layouts and seeds.
- **Limits of the PC claim.** It covers PC differences in address bits 2 to 18. A dependence only on higher bits was not tested.
- Bit 8 (A itself) was not flipped in section 2; section 1 shows that it matters.
