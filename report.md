# C7: Cross-core cache sharing (L2/LLC) on TH1520

## Answer

- **Core count: 4** (cpu0 to cpu3). Pinning to cpu4 fails. All 4 cores show the same L1, L2 and DRAM latencies.
- **Private levels: L1 data cache, 64 KB per core.** The hit latency is about 1.65 ns, roughly 3 cycles at about 1.8 GHz. With page-coloring-balanced buffers it hits up to 64 KB and misses from 68 KB on. Other cores cannot fill it or evict it.
- **No private L2 was observed.** No intermediate level shows up between the L1 and the shared level.
- **Shared level: L2, 1 MB (1024 KB), one cache shared by all 4 cores.** It is also the last level: there is no L3.
  - It hits at about 28 to 40 ns (about 50 to 70 cycles, including some TLB cost).
  - Past it, DRAM is about 132 ns, flat up to 16 MB.
  - The capacity edge is the same from 1, 2 or 4 cores:
    - Below it: about 1024 KB total is still an L2 hit (≤ 62 ns).
    - At or past it: 1088 KB with 1 core and 1152 to 1280 KB total with 4 cores go to DRAM.
  - Any of the other 3 cores can evict a core's L2 data, and a core's first read hits in L2 when the data was loaded by any other core.
- **Not determined:** L2 associativity and replacement policy (not asked). Whether L2 is strictly inclusive of L1 is UNDETERMINED. There is only weak evidence: L1-resident latency rose about 30% under a heavy 4 MB streaming thrasher on another core.

## Evidence

All numbers are median ns per dependent load, from a pointer chase. The frequency calibration (add chain) gave 1.75 to 1.83 GHz on every core.

### 1. Single-core latency vs working set
Source: `results/c7c/t179783806622568/log.txt`. Buffers use PFN-balanced pages, so they map onto cache sets like a physically contiguous buffer.

| KB | 16-64 | 68 | 72 | 96 | 128 | 256 | 512-896 | 960 | 1024 | 1088 | 1152-4096 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| core0 rep1 | 1.72-1.83 (60 KB: 2.11) | 6.36 | 10.2 | 25.6 | 27.7 | 32.4 | 31-56 | 59.0 | 55.5 | **131.4** | 131-135 |
| core0 rep2 | 1.63-1.66 | 6.02 | 9.5 | 26.9 | 27.6 | 28.4 | 30-37 (one 704 KB: 91) | 48.2 | 59.3 | **131.9** | 131-136 |
| core3 / core2 | 1.64-1.80 (core3) | 6.5-6.8 | 9.7-9.9 | 25.7-26.3 | | 30.3 (c2) | 30-41 (c2) | 42.5 (c2) | 62.0 (c2) | **131.8 (c2)** | 132-135 |

- **Control with random physical pages:** these are unbalanced and give soft, noisy edges.
  - 32 KB gives 11.1 ns, which is page-coloring conflicts in L1.
  - 1152 KB gives 113 ns and 1280 KB gives 74 ns.
  - This is why the earlier runs (`results/c7a/...`, `results/c7b/...`) showed gradual transitions. THP and hugetlb are unavailable on this kernel (no THP sysfs, HugePages_Total=0, AnonHugePages=0).
- **Beyond 1.1 MB:** in `results/c7b/t179783760810773/log.txt`, latency is flat at 131-138 ns from 1.28 MB to 16 MB. There is no further plateau, so there is no L3.

### 2. Aggregate capacity: n cores chase disjoint parts of one balanced region concurrently
Source: `results/c7c/t179783806622568/log.txt`. Values are the mean ns over threads.

| total KB | 1 core (c0) | 2 cores (c0,c1) | 2 cores (c2,c3) | 4 cores |
|---|---|---|---|---|
| 512 | 30.5 | 33.1 | 29.2 | 32.2 |
| 768 | 33.6 | 37.1 | 37.7 | 40.8 |
| 896 | 132.2 (outlier) | 37.6 | 36.1 | 36.6 |
| 960 | 43.5 | 36.9 | 42.9 | 37.7 |
| 1024 | 75.6 | 133.3 | 43.4 | 48.1 |
| 1088 | 135.0 | 51.1 | 50.8 | 69.6 |
| 1152 | 138.1 | 136.8 | 102.7 | 85.1 |
| 1280 | 134.0 | 132.8 | 132.1 | 130.4 |
| 1536 | 132.5 | 136.6 | 135.4 | 147.1 (384 KB/core) |
| 2048 | 134.9 | 134.0 | 132.7 | 137.0 (512 KB/core) |

- **Total capacity does not grow with the number of cores.** With 4 cores, 320 KB or 384 KB per core already goes to DRAM. A private L2 of 256 KB or more per core would keep these at about 30 ns.
- The same 1 MB edge appears for the pairs {0,1} and {2,3}. So there is a single cluster, not two pairs.
- The older unbalanced-page run (`results/c7b/...`) agrees: with 4 cores, 4×256 KB gave about 54 ns, 4×288 KB about 100 ns and 4×384 KB about 132 ns.

### 3. Interference: victim on core 0, thrasher on another core
Source: `results/c7b/t179783760810773/log.txt`. The thrasher streams reads, which gives a high access rate.

| victim | thrasher on | 16 KB (L1-only control) | 128 KB | 384 KB | 640 KB | 768 KB | 896 KB | 1024 KB | 2048 KB |
|---|---|---|---|---|---|---|---|---|---|
| c0, 128 KB (alone: 25.6 / 25.9) | c1 | 25.9 | 61.5 | 54.7 | 61.1 | 96.5 | 113.4 | 186.0 | 203.1 |
| | c2 | 25.5 | 56.7 | 59.3 | 63.7 | 107.9 | 173.7 | 182.7 | 191.8 |
| | c3 | 24.5 | 61.1 | 54.9 | 99.6 | 122.4 | 182.4 | 162.3 | 188.3 |

- **Victim on core 2, 384 KB** (alone: 38 ns). A 1024 KB thrasher on c0, c1 or c3 raises it to 178, 205 or 194 ns. A 16 KB thrasher gives 29 to 46 ns.
- **Reading the table:**
  - From 128 to 640 KB of thrasher, the victim rises to about 55 to 64 ns. That is contention for L2 bandwidth.
  - Once victim plus thrasher exceeds about 900 KB to 1 MB, the victim goes to DRAM or slower, above 132 ns because of the added DRAM bandwidth load. That is capacity eviction.
  - The effect is the same whichever of c1, c2 or c3 runs the thrasher.
  - An L1-only thrasher (16 KB) has no effect, so co-scheduling noise is excluded.
- **Victim in L1 (16 KB):** it stays at 1.64-1.68 ns with 16 KB thrashers. With 4 MB streaming thrashers on c1, c2 or c3 it goes to 2.09-2.23 ns. It never approaches L2 latency, so the L1 is private.
- **Low-rate thrashers** (`results/c7c`): when the thrasher is itself a pointer chase, it does not evict a 256 KB victim (about 38 ns even with a 1 MB thrasher), because the victim's lines are re-referenced more often. Three such thrashers of 320 KB each (1216 KB total with the victim) do push it to 78 ns. This rate dependence is what you expect from recency-based replacement in a shared cache.

### 4. Cross-core transfer
Source: `results/c7b/t179783760810773/log.txt`. All caches are scrubbed with 64 MB on every core. Core W reads the buffer, then core R does its first chase pass. Values are the median of 7.

| buffer | W = none | W = R (same core) | W = another core (each of the other 3) |
|---|---|---|---|
| 16 KB, R=c0 | 149.7 | 3.9 | 27.3-32.6 |
| 16 KB, R=c3 | 138.0 | 2.6 | 33.9-41.7 |
| 128 KB, R=c0 | 134.3 | 27.8 | 28.3-29.0 |
| 128 KB, R=c3 | 132.2 | 23.9 | 30.8-30.9 |

- Data brought in by any other core is found at L2 latency, not DRAM latency. So a level is shared between all pairs.
- For 16 KB, it is not found at L1 latency. So the L1 is not shared.

## Method and caveats

- **Tool:** dependent pointer-chasing loads, timed with `clock_gettime` over at least 0.1 to 0.3 s. Each chain visits pages in random order and the lines inside each page in random order, so there is one TLB miss per 64 loads and the stride prefetcher is defeated. Threads are pinned with `sched_setaffinity`.
- **Page coloring:** no huge pages are available. In c7c I read PFNs from `/proc/self/pagemap` (the binary runs under sudo; it only reads) and built buffers whose pages have consecutive PFN residues mod 1024. That makes them behave like physically contiguous memory for any way size up to 4 MB. This is what turned the soft, noisy edges of c7a and c7b into sharp ones at 64 KB (L1) and 1024-1088 KB (L2).
- **Ruled out:**
  - A private L2 per core. Other cores evict L2 data, and the aggregate capacity is fixed at about 1 MB whether 1, 2 or 4 cores use it.
  - Two clusters (for example 2×512 KB). Every core pair behaves the same, and one core alone can use about 1 MB.
  - Slowdowns caused purely by DRAM bandwidth. A private L2 hit would not be affected. The L1-only control thrasher has no effect, and below the capacity edge the victim stays far below DRAM latency.
  - Cache-to-cache forwarding as the only explanation for transfer. The capacity and eviction tests show the sharing independently.
- **Uncertain:**
  - Isolated outliers remain (for example 896 KB single-core at 132 ns once, 704 KB at 91 ns once). They are probably interference from the runner, or residual set conflicts (PFN bits above 22 are not balanced).
  - The L2 edge, seen in latency, falls between 1024 and 1088 KB. Partial misses at 960 to 1024 KB are expected because page tables, code and stack also occupy L2. I read this as 1 MB, not more.
  - The core count is the OS-visible count (4, confirmed by pinning). Cores hidden from Linux cannot be excluded.
  - Kernel-provided cache parameters (cpuinfo cache fields, sysfs cache, device tree) were not read. `/proc/cpuinfo` was read only for processor and ISA lines, to identify the platform.

Jobs used: 3 (c7a, c7b, c7c).
