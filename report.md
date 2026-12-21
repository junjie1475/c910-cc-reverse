# C3: L1 cache capacity and organisation (target `alpha`)

## Answer

| | L1I | L1D |
|---|---|---|
| Size | **32 KiB** | **64 KiB** |
| Associativity | **4-way** | **4-way** |
| Line size | **64 B** | **64 B** |
| Sets (derived) | 128 (way = 8 KiB) | 256 (way = 16 KiB) |
| Indexing | **Physical (PIPT behaviour, not VIPT)**: index bit 12 comes from the physical address | **Physical (PIPT behaviour, not VIPT)**: index bits 12-13 come from the physical address |
| Replacement | **True LRU** (not random, FIFO or tree-PLRU) | **True LRU** (same tests) |

- L1D load-to-use is 3 cycles; an L1D miss that hits the next level costs about 17 cycles.
- Virtual versus physical *tagging* was not tested separately (no synonym test). The indexing result excludes VIPT and VIVT.

## Evidence

Results paths: `results/j1/…211405`, `j2/…924996`, `j3/…016297`, `j4/…513417`, `j5/…421982`, `j6/…827878`.

**Capacity** (random-order chase, one access per 64 B line, cycles/access; j1, j2)

| L1D KB | 60 | 64 | 65 | 66 | 68 | 72 | 80-1024 |
|---|---|---|---|---|---|---|---|
| dependent loads | 3.00 | 3.00 | 4.10 | 5.14 | 7.12 | 10.84 | 17.0 |

| L1I KB | 28 | 31 | 32 | 33 | 34 | 36 | 40 | 64 | 512 |
|---|---|---|---|---|---|---|---|---|---|
| one jump per line | 4.01 | 4.03 | 4.06 | 4.59 | 5.14 | 5.98 | 7.74 | 9.4 | 16.9 |
| control: same jumps, 1/4 footprint | 4.00 | 3.99 | 4.00 | 3.99 | 4.00 | 3.99 | 3.99 | 4.0 | - |

Controls: one line per page over up to 256 pages stays at 3.0 cycles, so the L1D knee is not a TLB effect. The same number of jumps in a quarter of the footprint stays flat across the knee, so the L1I knee is not a branch-predictor effect.

**Associativity** (N lines at stride S; largest N that still fits; j1, two seeds)

| Stride | 1K | 2K | 4K | 8K | 16K | 32K | 64K, 128K |
|---|---|---|---|---|---|---|---|
| L1D max N | >=20 | >=20 | 16 | 8 | **4** | **4** | **4** |
| L1I max N | (>=16) | 16 | 8 | **4** | **4** | **4** | - |

- The limit stops shrinking at 4 lines, first reached at a 16K stride (L1D) and an 8K stride (L1I). Hence 4 ways of 16K and 8K.
- L1D at 16K stride: N=4 is 3.1 cycles, N=5 is 34, N>=6 is about 17. L1I at 16K: N=4 is 1.2, N=5 is 11-12.
- Control: the same strides plus 64 B per step (different sets) show no knee up to N=20.

**Line size** (evict, touch one offset, time another; j1, 4 trials per point)

- L1D: after touching +128, +152 or +176, offsets +128..+184 take 27 cycles; +0..+120 and +192..+320 take 41-43.
- L1I: after executing at +128, +152 or +188, offsets +128..+188 take 28 cycles (one 20); below +128 and from +192 up take 41, apart from six isolated 20-28 readings. After executing at +192, the fast range is +196..+252.
- The fast block is exactly 64 B, 64 B aligned, whichever offset was touched. No adjacent-line prefetch was seen.

**Indexing** (j3; j2 repeats the L1D part). Pages were first touched in a random order, so touch rank stands for physical page number. Page sets were chosen to share only the virtual colour or only the rank colour. Cycles/access, 10 page sets per cell:

| Page set | L1D (8 pages, 4 colours) | L1I (6 pages, 2 colours) |
|---|---|---|
| neither shared | 3.1 | 3.6 |
| same VA colour only | **3.1** | **3.6** |
| same touch-rank colour only | **17.1** | **8.6-9.9** |
| both shared | 17.1 | 8.6-11.6 |
| *Control, pages touched sequentially, fake ranks:* same VA colour | 17.1 | 8.6-9.9 |
| *Control:* same fake rank | 3.1 | 3.6 |

- Identical in two seeds with lazy touching and in a third run that mapped each page separately with `MAP_FIXED`.
- The next cache level also follows touch rank (24 pages: 57-102 cycles for same rank, 12-20 otherwise), an independent check that touch order sets the physical address.

**Replacement** (j5 and j6, every set tested twice, 256 trials per cell; I-side repeated with a second probe offset, same result). A-H are lines of one set, accessed in the listed order, then one line is probed. L1D hit = 27, miss = 41 cycles. L1I resident = 27, evicted = 32 (sometimes 40).

| Sequence | Evicted in 256/256 trials, L1I and L1D alike | LRU | FIFO | tree-PLRU, neighbouring fill | tree-PLRU, interleaved fill |
|---|---|---|---|---|---|
| ABCD | none | none | none | none | none |
| ABCDE | A | A | A | A | A |
| ABCDAE | B | B | A | **C** | B |
| ABCDBE | A | A | A | **C** | A |
| ABCDABCE | D | D | A | **A** | D |
| ABCDDCBAE | D | D | A | D | D |
| ABCDEF | A, B | A, B | A, B | **A, C** | A, B |
| ABCDADE (j6) | B | B | A | B | **C** |
| ABCDBCE (j6) | A | A | A | A | **D** |
| ABCDACDE (j6) | B | B | A | B | **A** |
| ABCDBAE (j6) | C | C | A | C | **D** |
| ABCDCBE, ABCDDAE, ABCDABDE, ABCDCAE (j6) | A, B, C, B | A, B, C, B | A, A, A, A | D, C, A, D | A, B, C, B |
| (ABCDE)x5 | A | A | A | - | - |
| (ABCDE)x5 AB | C | C | C | - | - |

- Bold marks tree-PLRU mispredictions. I enumerated all 24 line-to-way placements for a binary-tree PLRU. Only the 8 interleaved ones fit the j5 data, and j6 (for example ABCDADE evicting B) rules those out too.
- Random replacement would spread evictions over all ways; none of the sequences showed that.
- The next-oldest line was also lost in 12/256 (L1I) or 3-4/256 (L1D) trials. In j4 the L1I cases were the same 4 of 128 sets every time, consistent with the test harness's own code sharing those sets.

## Method and caveats

- 6 jobs, all on `alpha`. `rdcycle` was checked first: a 2-instruction loop runs at 1.000 cycle/iteration and scales linearly. L1I tests use generated code with `fence.i`.
- **L1I replacement needed a corrected reading.** The printed `miss%` column uses a cutoff of 35 (j2) or 39 (j3-j6) cycles. In j4-j6 an evicted L1I line costs 32, so that column reads about 0 there; use the latency histograms. The 32-cycle class appears only for lines LRU predicts evicted, plus the few harness-set cases.
- When sets were visited in random order (j3, j4), about 40% of L1I probes were fast for every line, resident or not. I attribute this to the call target being predicted and fetched early, but did not prove it. Visiting sets in sequence removed it.
- **Unexplained:** L1I loops over more than 4 conflicting lines, and footprints just above 32 KiB, cost less than strict LRU with a full penalty per miss predicts (36 KB: 5.98 cycles). Taken alone, those curves could suggest random replacement. The per-line probes contradict that, including after repeated cyclic patterns. Overlapped or run-ahead instruction fetch is a likely cause, not a demonstrated one.
- Physical addresses were not read directly; they are inferred from first-touch order, supported by the sequential control and the next-level check.
- The tree-PLRU exclusion covers the standard binary-tree form only.
- j2's indexing runs crashed before the L1I part because of a bug in my test (jump range over 1 MiB); fixed in j3.
