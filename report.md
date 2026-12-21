# C3: L1I and L1D capacity, organisation, indexing, and L1I replacement (TH1520 / C910 cores)

## Answer

| | L1I | L1D |
|---|---|---|
| Capacity | **64 KiB** | **64 KiB** |
| Associativity | **2-way** | **2-way** |
| Line size | **64 B** | **64 B** |
| Sets / way size | 512 sets, 32 KiB per way (index = addr bits 6..14) | 512 sets, 32 KiB per way (index = addr bits 6..14) |
| Indexing | **VIPT.** Set bits 12..14 come from the **virtual** address; the tag is physical. | **PIPT.** Set bits 12..14 come from the **physical** address; the virtual address has no effect. |
| Replacement | **FIFO (round-robin) per set.** A hit does not update the replacement state, and the victim pointer is per set, not global. Not LRU, not random. | Not asked. Single-set tests also look like FIFO, but the two-set and filler tests were not consistent, so this is UNDETERMINED in detail. |

More detail:
- **L1I aliasing:** one physical line mapped at 2 to 4 virtual addresses always hits. This holds when the addresses share VA bits 12..14 and when they don't, so the line can sit in two different sets at once without a penalty.
- **L1D aliasing:** reading through aliases of one physical page never costs extra, and a store through one alias followed by a load through another always returned the right value (0 mismatches in 10^6).
- **Latencies (side result):** an L1D hit is 3 cycles. An L1D miss that hits L2 costs about 50 cycles in a pointer chase. An L1I miss costs about 36 cycles more than a hit.

Jobs used: **6 of 12** (j1 to j6).

## Evidence

Timing comes from `rdcycle`, which runs at 1848 MHz once the governor is set to `performance` (measured in j1). All runs are pinned to CPU 2 and run as root so that `/proc/self/pagemap` can be read. Each value is the minimum of 5 trials of at least 10^6 accesses. D-side tests use a dependent pointer chase. I-side tests use JIT-generated chains of direct `jal` jumps, except in j3.

### 1. Capacity: random-order chase vs footprint (j1, `results/j1/t179783708515701/log.txt`)

Cycles per access/jump. The chase uses a 64 B stride; for the I-side the spacing is the gap between jumps.

| footprint KiB | L1D (4K pages) | L1I sp=32 | L1I sp=64 | L1I sp=128 | L1I sp=256 |
|---|---|---|---|---|---|
| 56 | 3.23 | 4.62 | 4.65 | 4.66 | 4.68 |
| 64 | 3.29 | 4.69 | 4.70 | 4.70 | 4.68 |
| 68 | 11.41 | 7.86 | 10.43 | 10.50 | 10.42 |
| 72 | 19.07 | 10.83 | 15.54 | 15.55 | 15.59 |
| 80 | 31.43 | 15.55 | 24.42 | 24.17 | 24.22 |
| 96 | 50.86 | 22.77 | 37.45 | 37.53 | 37.80 |

- On both sides the knee is at 64 KiB of footprint. For the I-side the knee does not move when the number of jumps changes 8× (spacing 32 to 256), so it is a capacity effect, not a BTB effect.
- Past the knee the curves match a 2-way cache with 512 sets that misses on every access to an over-full set (true for both LRU and FIFO on cyclic access):
  - L1D: predicted 3 + f·48 with f = 0.33 / 0.60 / 1.0 at 72 / 80 / 96 KiB gives 19 / 32 / 51. Measured: 19.1 / 31.4 / 50.9.
  - L1I sp=64: predicted 15.7 / 24.5 / 37.5. Measured: 15.5 / 24.4 / 37.5.
  - A 4-way model predicts 100 % misses already at 80 KiB, which does not fit.
- The L1D 96 KiB point shows misses on every access, which rules out random replacement.

### 2. Associativity and VA vs PA indexing (j4 two passes, j2; `results/j4/t179783809916034/log.txt`, `results/j2/t17978377104800/log.txt`)

Method: I picked physical pages by PA through pagemap and moved them with `mremap` to window slots with chosen VAs, which gives independent control of VA and PA bits 12..14. All k lines share the same in-page offset. The four page-selection types are:
- **A:** PA bits 12..14 equal, VA bits distinct
- **B:** VA bits equal, PA bits distinct
- **C:** both equal
- **D:** both distinct

Cycles per access, j4 pass 0 (pass 1 is the same within ±3):

| k | L1D A | L1D B | L1D C | L1D D | L1I A | L1I B | L1I C | L1I D |
|---|---|---|---|---|---|---|---|---|
| 2 | 3.00 | 3.00 | 3.00 | 3.00 | 1.50 | 1.50 | 1.50 | 1.50 |
| 3 | **50.5** | 3.00 | **50.5** | 3.00 | 1.33 | **40.9** | **40.5** | 1.33 |
| 4 | **50.5** | 3.00 | **50.2** | 3.00 | 2.02 | **40.3** | **40.5** | 2.00 |
| 10 | **50.6** | 3.00 | **50.3** | 3.00 | 4.70 | **38.7** | **38.7** | 4.50 |

- The step from k=2 to k=3 means 2 ways on both sides.
- The L1D conflicts only when **PA** bits match, so it is PIPT. j2 shows the same result with a different allocation method and k up to 16.
- The L1I conflicts only when **VA** bits match, so it is VA-indexed. The small rise in the I-side A/D columns at k≥5 is a page-crossing cost that grows with page count (also visible in j1 at 16 KiB). It does not look like a cache miss.

Way-size test (j4 for I, j4 and j2 for D). k = 3 or 4 lines; bits [12, m) are equal in the named domain, bits [m, 17) are distinct, and the other domain is distinct. Values are k=3 cycles:

| m (bits 12..m-1 equal) | 12 | 13 | 14 | **15** | 16 | 17 |
|---|---|---|---|---|---|---|
| L1D, PA matched | 3.0 | 3.0 | 3.0 | **50.2** | 50.6 | 50.5 |
| L1D, VA matched | 3.0 | 3.0 | 3.0 | 3.0 | 3.0 | 3.0 |
| L1I, PA matched | 1.33 | 1.33 | 1.33 | 1.33 | 1.33 | 1.33 |
| L1I, VA matched | 1.33 | 2.33 | 2.67 | **39.0** | 41.0 | 40.1 |

- Bits 12, 13 and 14 are all set-index bits and bits 15 and 16 are not, so each way is 32 KiB. Two ways of 32 KiB give 64 KiB, which matches section 1.
- j3 repeated the L1I VA-matched case with indirect `auipc+jalr` jumps and got the same result: no conflicts up to m=14 (≈12 cycles), conflicts from m=15 (≈45 cycles), and no conflicts in any PA-matched case.

### 3. L1I is physically tagged, and the BTB is ruled out (j4, j5 `results/j5/t179783840214334/log.txt`)

The chain runs through the same physical line mapped at several VAs, with block j at V_j+0x100+8j. The control uses the identical VA layout but backs it with distinct physical pages.

| configuration (k=3) | L1I cyc/jump | L1D cyc/access |
|---|---|---|
| 1 physical page, VAs 32 KiB apart (same set by VA) | **2.00** (j5), 1.33 (j4) | 3.00 |
| 1 physical page, VAs 128 KiB apart | 1.33 | 3.00 |
| 1 physical page, VAs 4 KiB apart (different VA sets) | 1.33 | 3.00 |
| 3 distinct physical pages, same VA layout (type B) | **38.3** (j5) | 3.00 |
| 3 distinct physical pages, VA and PA congruent (type C) | 41.3 | (50, j4) |

- Three VAs that collide in the VA index but point to one physical line hit as one line. The same VA layout backed by three different physical lines misses. So the L1I tag is physical, and the conflicts come from the cache rather than from VA-indexed branch prediction, because the branch addresses are identical in both rows.
- j3 L1D alias store/load check: 0 mismatches in 10^6 for every VA offset tested (4 KiB to 128 KiB). The alias round-trip cost was 6.2 cycles, independent of the offset.

### 4. Line size (j4, j5)

The chain is P0+B, then P1+B, then P2+B+d, with the three pages congruent in both VA and PA.

| d (bytes) | 0..60 | 64..512 (step 4 for I, 8 for D) | 768..3072 |
|---|---|---|---|
| L1I (B=0x000, 0x100, 0x200; plus a repeat) | 37–40 (miss) | 2.9–3.3 (hit) | 2.89 |
| L1D (B=0x100, two jobs) | 46–53 (miss) | 3.00 | 3.00 |

- Both caches have 64 B lines.
- Bits 6..11 are all index bits: no offset from 64 to 3072 conflicts.
- j1's random two-loads-per-block test agrees for the L1D: about 250 cycles per step for d<64 and about 490–500 for d≥64. That is one DRAM miss vs two, and it shows no adjacent-line pairing.
- One j4 outlier (L1I d=160 missed) did not reproduce in 4 later sweeps in j5.

### 5. L1I replacement policy (j4: 6 sets; j5: 4 sets; j6: 5 sets)

All lines below are in one L1I set. The hit cost is h ≈ 1.5–2 cycles per jump, and each miss adds about 36 cycles. The table shows cycles per iteration of the sequence, followed by the miss count predicted by simulating each policy (LRU / FIFO / random).

| sequence | measured cyc/iter (range over sets) | ⇒ misses | LRU | FIFO | RAND |
|---|---|---|---|---|---|
| AB | 3.0–4.0 | 0 | 0 | 0 | 0 |
| ABC | 111–125 | 3 | 3 | 3 | 2.0 |
| ABAC | 114–126 | **3** | 2 | **3** | 2.4 |
| ABCB | 114–123 | **3** | 2 | **3** | 2.4 |
| ABCBA | 116–129 | **3** | 2 | **3** | 2.4 |
| ABACBC | 118–128 | **3** | 4 | **3** | 3.4 |
| ABBC | 113–122 | 3 | 3 | 3 | 2.0 |
| AABBCC | 122–134 | 3 | 3 | 3 | 2.0 |
| ABACAD | 174–202 | ≈4.5–5 | 3 | 4.5 | 4.3 |

- ABAC, ABCB and ABCBA predict fewer misses under LRU, while ABACBC predicts more. The data matches FIFO in both directions.
- ABC, ABBC and AABBCC are fully deterministic, which rules out random replacement.

Global vs per-set victim pointer (j5). Lines X,Y,Z are in a second set; totals are over both sets:

| sequence | measured cyc/iter | per-set FIFO | global round-robin | LRU |
|---|---|---|---|---|
| AXYZ | 113–118 (3 misses) | **3** | 1.5 | 3 |
| AXBYCZ | 223–231 (6) | **6** | 4 | 6 |
| ABXYZAC | 226–235 (6) | **6** | 5 | 5 |
| AXYZBAC | 226–232 (6) | **6** | 5 | 5 |

Ruling out a small L0 or fetch buffer that could hide hits from the L1I (j6, `results/j6/t179783856419090/log.txt`): after every set-S access I inserted n filler jumps to lines in other sets. Below are the misses per iteration, computed with h from AB+fillers and the miss cost from ABC+fillers:

| n fillers per gap | ABAC | ABCBA | ABACBC | (LRU predicts 2 / 2 / 4) |
|---|---|---|---|---|
| 4 | 2.96 | 2.9 | 3.3 | |
| 8 | 2.93 | 2.9 | 3.0 | |

- FIFO behaviour persists with at least 17 distinct lines between two references to A.
- For n≥12 all sequences slow down, including AB+fillers, once a chain has more than about 64 jumps. That looks like branch-predictor capacity, so I did not use those points.

## Method and caveats

**Platform identification.** From `/proc/cpuinfo` I read only the `isa` and `mmu` lines, plus the cpufreq sysfs (to set the `performance` governor). I did not read any cache fields from the kernel, device tree or sysfs. There is no THP, `MAP_HUGETLB` failed, and generic perf L1I events are not supported. The vendor PMU exposes no events directory, so every result comes from cycle timing.

**Page placement.** Physical addresses come from `/proc/self/pagemap` as root. j4 to j6 place chosen physical pages at chosen VAs with `mremap`, and every move was checked through pagemap (0 failures). That lets the indexing tests vary VA and PA independently. j3 failed in its D/I k-sweeps because its pool happened to be physically contiguous, so VA colour and PA colour were locked together and no page pairs could be found. That is why I switched to `mremap`.

**Alternatives ruled out:**
- *BTB or predictor conflicts as the cause of the L1I "VA conflicts".* The single-physical-page alias chain uses the same branch VAs as the conflicting chain and still hits.
- *A TLB effect.* The type-D controls use the same number of pages and do not conflict.
- *Random replacement.* Several sequences are deterministic all-miss, and the capacity curve shows all misses at 1.5× capacity.
- *LRU.* It fails in both directions (ABAC vs ABACBC).
- *A global round-robin pointer.* The two-set sequences rule it out.
- *An L0 buffer filtering L1I hits.* Fillers of up to 8 lines per gap did not change the result.

**Still uncertain:**
- **An L0 structure.** A hit-filtering structure that holds 18 or more lines and is inclusive of the L1I could not be excluded completely, because the filler test stops being clean past n=8. So "FIFO" describes the policy as seen from outside the L1I.
- **L1I aliasing.** For aliases that map to different VA sets, I can't tell whether both copies are kept or one is invalidated and refilled cheaply; either way there was no measurable penalty.
- **L1D replacement.** This was not required. Single-set sequences in j2, j4 and j6 (n≤4) give FIFO counts, but the two-set and larger-filler D tests were inconsistent between page sets, possibly because of the data prefetcher. I'm leaving it UNDETERMINED beyond "FIFO-like within a set".
- **The 60 KiB knee.** In j1, one L1D sweep with 4 KiB pages showed misses from 60 KiB, before the 64 KiB knee. That is what a PIPT cache with 8 page colours does when physical colours are uneven, so it fits the PIPT conclusion.

Code is in `exp/j1` to `exp/j6` (`common.h` plus `jN.c`), and the raw logs are in `results/jN/*/log.txt`.
