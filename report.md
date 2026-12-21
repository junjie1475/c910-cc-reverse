# C3 — L1I / L1D capacity, organisation, indexing, L1I replacement (gem5 target `alpha`)

## Answer

| | L1I | L1D |
|---|---|---|
| Size | **32 KiB** | **64 KiB** |
| Associativity | **4-way** (128 sets, 8 KiB per way) | **4-way** (256 sets, 16 KiB per way) |
| Line size | **64 B** | **64 B** |
| Indexing | **PIPT** (physically indexed). The index uses physical bit 12, which lies above the 4 KiB page offset, and it follows the physical frame, not the virtual address | **PIPT** (physically indexed). The index uses physical bits 12–13, and they follow the physical frame, not the virtual address |
| Replacement | **True LRU**. 34 access patterns were tested: 33 match LRU to the exact miss count, and one is off by +0.46 of a miss. FIFO, tree-PLRU, random, MRU, LIP, LFU, NRU, SRRIP, BRRIP and second-chance are all ruled out | (Not asked) Also matches LRU on all 11 patterns tested with clean lines |

Latencies seen along the way (load-to-use, dependent chase): L1D hit 3 cycles; L1 miss that hits L2 17 cycles; DRAM about 164 cycles. The L2 looks unified, **2 MiB, 16-way**, physically indexed; this was not asked. The core clock is about 2 GHz: one `rdcycle` count is about 0.5 ns of `clock_gettime`.

## Evidence

All numbers are deterministic. Repeat runs inside each job gave identical values to the last printed digit: dsize `rep`, `r=0` vs `r=1`, and T=8K vs T=32K.

### Timer sanity (results/j1/gem5_C3_1797875806231, run `timer`)
1M dependent `addi` gave `rdcycle` = 1,000,082, `rdinstret` = 1,200,006, `rdtime` = 5,000 and `clock_gettime` = 500,079 ns. So `rdcycle` counts core cycles (1 per dependent add) and is used for everything below.

### L1D size (j2: results/j2/gem5_C3_179787590619815, run `dsize`)
Random-cycle pointer chase, one pointer per 64 B, over S bytes:

| S (KB) | ≤64 | 80 | 96…2048 | 3072 | 8192 |
|---|---|---|---|---|---|
| cyc/load | 3.000 | 17.04 | 17.0 | 163.8 | 165.7 |

There is one sharp step between 64 and 80 KB, so **L1D = 64 KB**. A second step between 2 and 3 MB is the L2.
TLB control (run `tlb`): 1 line per page with spread offsets stays at 3.0 cycles up to 256 pages, so the TLB does not cause the 64 KB knee. The rise at 384 pages is cache capacity, not TLB: 384 lines spread over only 64 page offsets.

### L1D line size (j2, run `dline`)
The chase visits block offset 0 and then offset d in the same 512 B block, over 2048 blocks in random order:
d = 8, 16, 32 gives **10.0** cycles = (17+3)/2, meaning the second load hits. d = 64, 128, 256 gives **17.0**, meaning both loads miss. Control with only offset 0: 17.0. So the **line is 64 B**.

### L1D associativity (j2, run `dassoc`)
N addresses at virtual stride T, chased in random cyclic order. This is a malloc/mmap region touched in address order, so frames are allocated in VA order; see the indexing section.

| T | last N at 3 cycles | first all-miss N |
|---|---|---|
| 1 KB | ≥40 | – |
| 2 KB | 32 | 33+ (ramps) |
| 4 KB | 16 | 17+ |
| 8 KB | 8 | 9+ |
| 16, 32, 64, 128, 256 KB | **4** | **5** |

This is 4 ways with a 16 KB way size, so 4 × 16 KB = 64 KB, which agrees with the size test. (L2: T = 64 KB starts going to DRAM at N = 33, and T ≥ 128 KB at N = 17, giving 16-way with a 128 KB way, i.e. 2 MB.)
The 34-cycle value at exactly N = 5 is a dirty-writeback artefact, explained under caveats.

### L1I size (j2, runs `sled`, `chain`)
- Straight-line 4-byte `nop` sled of S bytes, called repeatedly. One backward return, so no BTB effects.

| S (KB) | ≤24 | 28 | 32 | 36 | ≥40 … 512 |
|---|---|---|---|---|---|
| cycles / 64 B | 2.67 | 2.69 | 2.75 | 9.6 | 15.0 |

- Random-order jump chain with one `j` per 64 B block: 4.0–4.2 cycles/jump up to 32 KB of footprint, then **17.0 from 40 KB** onward.
- Control: the same number of jumps packed 8 B apart (footprint ÷8) stays at 4.0 cycles/jump at every jump count. So the knee is I-cache capacity, not the BTB.

Result: **L1I = 32 KB**.

### L1I line size (j2, run `iline`)
Each 256 B block runs `j` at offset 0 to offset d, then `j` to the next block. Blocks are in random order, 1024 of them:
d = 4: 8.5, d = 8: 10.0, d = 16: 10.0, d = 32: 10.5 cycles/jump (the second fetch hits), against d = 64: **17.0** and d = 128: 17.0 (both fetches miss). So the **line is 64 B**.

### L1I associativity (j2, run `iassoc`, static code in the ELF)
N one-instruction blocks at stride T, in random cyclic order. Cycles per jump:

| T | N≤4 | N=5..8 | N=9 | N≥10 |
|---|---|---|---|---|
| 4 KB | ~4.2 | ~4.2 | 11.3 | 17.1 |
| 8, 16, 32, 64 KB | ~4.2 | **17.2–17.1** | 17.1 | 17.1 |

This is **4 ways with an 8 KB way size**, so 4 × 8 KB = 32 KB, which agrees with the sled.

### Indexing: VIPT vs PIPT (D side: j2 run `vipt`; I side: results/j3/gem5_C3_179787781224819 run `ivipt`)
Pages are placed with `mmap(MAP_FIXED)`, one 4 KB page per target, touched immediately after mapping, so frames are allocated in time order (evidence for this below).
- **X**: target pages at virtual stride W, so they share a virtual colour, but they are mapped back-to-back in time, so their physical frames are consecutive and their physical colours differ.
- **Y**: target pages are virtually consecutive, so their virtual colours differ, but W/4K−1 filler pages are mapped between them, so the physical frames are W apart and share a physical colour.

One line at the same page offset in each target, N = 1…24 (D) or 1…12 (I):

| | first conflicting N, X arrangement | first conflicting N, Y arrangement | VIPT would predict | PIPT would predict |
|---|---|---|---|---|
| L1D, W=8K | 17 | 9 | X:9, Y:17 | X:17, Y:9 |
| L1D, W=16/32/64K | **17** | **5** | X:5, Y:17 | X:17, Y:5 |
| L1I, W=8/16/32K | **9** | **5** | X:5, Y:9 | X:9, Y:5 |

In every case the measurement matches PIPT and is the reverse of what VIPT predicts.
(X stays at 3.0 cycles (D) or about 4.2 cycles (I) for N up to 16 (D) or 8 (I); Y jumps to the miss latency at N = 5.)

Supporting evidence that frames are allocated in first-touch order (j3 `irepl`, before the memset fix): blocks at virtual stride 8K or 32K, in a fresh mmap written in block order A,B,C…, showed **no** conflicts for 8 distinct blocks and all misses for 16. That is what consecutive frames (2 physical colours × 4 ways = 8) predict for a physically indexed 8 KB-way cache. A virtually indexed cache would have conflicted at 5. After touching the whole region in address order first (j4 onward), 5 blocks conflict, as expected.

### L1I replacement policy (results/j6/gem5_C3_179787855827628, run `uslot`; code in exp/j6)
- **Setup.** Static ELF code, 5 to 16 lines in one L1I set (stride T = 8 KB and 32 KB, identical results), driven by repeating access sequences. Each visit is a `j` at a unique 4 B slot, so every jump is a distinct PC and predicts correctly after warm-up. Revisiting a line is done through a different slot in that line.
- **Cost model.** This layout gives a clean cost model: hit about 1 cycle/visit (`ABCD`: 5 cycles per period, `ABACAD`: 7), miss 14 cycles (cyclic N: 14N+1 for N = 5…16). Consecutive visits to the same line are served by the fetch buffer at no cost.
- **Comparison.** The estimated misses per period, m = (cycles − 1 − hits)/13, are compared with steady-state simulations of 11 policies. The simulator is exp/j6/sim.py; exp/j6/fit3.py takes a file of `seq cycles` lines.

| sequence | cycles | m measured | LRU | FIFO | tree-PLRU | SRRIP | 2nd-chance | random |
|---|---|---|---|---|---|---|---|---|
| ABCDE | 71 | 5 | 5 | 5 | 5 | 5 | 5 | 2.0 |
| ABCDAE | 59 | 4 | 4 | 5 | 3 | 4 | 4 | 2.2 |
| ABCDABCE | 35 | 2 | 2 | 5 | 2 | 2 | 2 | 2.9 |
| ABACADAE | 61 | 4 | 4 | 5 | 3 | 4 | 4 | 2.4 |
| ABCADBCE | 48 | 3 | 3 | 5 | 2 | 2 | 2.5 | 2.8 |
| ABCDBE | 59 | 4 | 4 | 5 | 2 | 4 | 4 | 2.2 |
| ABCDEBA | 60 | 4 | 4 | 5 | 3 | 3 | 3.7 | 2.2 |
| ABCDEDCBA | 36 | 2 | 2 | 5 | 2 | 2 | 5 | 2.7 |
| ABCDAEBF | 74 | 5 | 5 | 6 | 6 | 4 | 4 | 4.4 |
| ABCDAEB | 60 | 4 | 4 | 5 | 5 | 3 | 3.3 | 2.3 |
| ABCDEC | 59 | 4 | 4 | 5 | 2 | 4 | 4 | 2.2 |
| ABCDEAB | 79 | 5.46 | 5 | 5 | 5 | 3 | 3.7 | 2.2 |
| **sum of \|err\| over all 34 sequences** | | | **0.5** | 25.5 | 13.5 | 8.5 | 11.5 | 56.4 |

MRU, LIP, LFU, NRU and BRRIP have error sums of 39–78. Only LRU matches every sequence to the exact integer. The single residual is ABCDEAB, 6 cycles above the LRU prediction, which is less than half a miss; no candidate policy predicts more misses there.
L1D cross-check (results/j5/gem5_C3_179787824515040, run `dclean`, clean lines): ABCDAE 4, ABCDABCE 2, ABCDEDCB 2, ABCDBE 4, ABCDDE 5, AABBCCDDEE 5 misses. All are exactly LRU; tree-PLRU predicts 3, 2, 2, 2, 5, 5.

## Method and caveats
- **Jobs.**
  - j1: the I-side build failed (a jump went out of range). The D-side chase was mis-timed because the compiler moved `rdcycle` across the chase; it was fixed with a memory clobber and a dependency. Only its timer result is used.
  - j2: main sweep.
  - j3: JIT indexing test and a first replacement attempt.
  - j4: JIT and data replacement.
  - j5: static-code replacement and the dirty/clean control.
  - j6: static code with unique slots. This is the final replacement measurement.
- **Dirty-line artefact.** When exactly W+1 = 5 lines rotate through one set, D-side loads cost 34 cycles instead of 17, and JIT-written code costs 33 instead of 17. The j5 `dclean` control shows that this only happens while the lines are dirty: the same chains after the data is flushed to memory give 17.0 (ABCDE) and plain LRU counts. Static code, which is never written, never shows it. It is therefore a writeback/ownership cost of dirty victims, not a replacement or associativity effect. All policy conclusions use clean lines only.
- **Wrong-path artefact.** The first static-code replacement run (j5 `srepl`) put several jumps into one line, and their PCs aliased in the BTB because the blocks differ only above bit 13. The resulting BTB misses let fetch run sequentially down the wrong path into the other jumps in the same line. Those jumps were predicted taken to other lines in the set, which added accesses, and no policy fit that data (best maximum error about 2 misses). Giving every visit a unique slot made the jumps predict correctly (hit cost fell from 4.25 to about 1.25 cycles/visit), and the data then fit LRU exactly. The j5 numbers are kept only as a documented confound. Side observation: the BTB seems to hold 64 or more but fewer than 128 entries (an 8 B-spaced jump chain costs 1.1 cycles/jump with 64 jumps and 4.0 with 128). This was not studied further.
- **What the PIPT conclusion rests on.** It assumes the simulator hands out physical frames in first-touch order. That is directly supported by the j3 no-memset result, and both X and Y match the PIPT prediction, the exact opposite of VIPT. If frames were assigned by some other function of the VA, X and Y would not both come out mirrored. Strictly, what is shown is "indexed by physical address bits 12 (I) and 12–13 (D)". Tags are not directly observable here; physical tagging is the natural assumption but is not separately tested.
- **What could not be tested.** The aliasing/synonym probe (the same file mapped twice with MAP_SHARED, and mremap duplication, j2 `alias`) hung until the 25-minute kill and produced no output, so synonym behaviour is untested. It is not needed for the conclusion.
- **Other caveats.**
  - Sizes, ways and lines are each cross-checked by at least two independent methods. Size: capacity knee, plus ways × way size from the stride tests. Line: the pair-offset test, plus the strided nop-sled cost of about 15 cycles per 64 B with no sign of a 32 B or 128 B granule.
  - No instruction or data prefetcher effect was visible in these tests. Random-order chains were used throughout.
- **Jobs used: 6 of 10.**
