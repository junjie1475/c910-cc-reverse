# C6: hardware data prefetching (target `alpha`)

## Answer

- **Hardware data prefetching detected: NO.** No sign of an active data prefetcher into L1D or L2.
- **Patterns that trigger it: none of those tested.**
  - Sequential ascending: no (+8 B, +1 line; up to 6000 accesses fenced, 65535 unfenced).
  - Sequential descending: no (-8 B, -1 line; same lengths).
  - Strided: no (±2, ±3, ±4, ±8 and ±16 lines, plus +5 lines in the long stream test).
  - Next-line / adjacent-line after one or two misses, or after stores (+1 line): no.
- A line that had not been demanded always cost a full memory access (at least 132 cycles), whatever preceded it.
  A line already in L1 costs 23 cycles and one in L2 costs 37 in the same timing harness.
- UNDETERMINED: exotic triggers that were not tested (see caveats), and whether a prefetcher exists but is disabled or never issues.

## Evidence

Jobs: `results/pf1/gem5-o56low_C6_17978900315162` (J1), `results/pf2/gem5-o56low_C6_179789017022812` (J2).

**Latency calibration.** Values from the timed probe include about 20 cycles of fence/rdcycle overhead.

| line is in | probe latency, median (min) | plain pointer chase |
|---|---|---|
| L1D | 23 (23) | 3 cycles (working set up to 64 KB) |
| L2 | 37 (37) | 17 cycles (128 KB to 2 MB) |
| memory | 132 (132) | about 165 cycles (4 MB and up, random order) |

Sources: probe = J2 part A, 100 samples each; chase = J1 `calib`.

**1. Single-probe test (J1 `probeA/A2/B/B2`).** Fresh cold region, serialised training accesses from one load PC,
1000-iteration wait, then one timed load of a line never demanded. 9 repetitions, two seeds.

| training | last trained line (positive control) | 1,2,3,4,5,6,8,12 strides ahead |
|---|---|---|
| none; 8 random lines (negative controls) | 132 (not accessed) | 132 |
| 1 access; 2 accesses | 23 | 132 |
| ±1 line x8; ±1 line x24 | 23 | 132 |
| ±2, ±3, ±4, ±8, ±16 lines x8 | 23 | 132 |
| ±8 B x64 | 23 | 132 |
| +1 line x8, stores | 23 | 132 |

Every one of these medians **and minima** is 132, so not one ahead-of-stream probe hit L1 or L2.
The lines immediately either side of the last access were also 132, unless the training itself had accessed them (then 23).
The latency of successive training accesses did not fall with stream length: the +1 line x24 means stay at 132-176.

**2. Long demand streams over cold memory (J1 `stream0`, `stream300`).** 6000 timed accesses per pattern, same code and PC.

| pattern | gap 0: p5 / p50 / mean | gap 300: p5 / p50 / mean |
|---|---|---|
| +1 line | 132 / 132 / 152.9 (repeat 141.5) | 132 / 132 / 149.7 (repeat 144.6) |
| -1 line | 132 / 132 / 151.1 | 132 / 132 / 153.1 |
| +2 / -2 | 132 / 132 / 147.9, 149.2 | 132 / 132 / 146.2, 149.6 |
| +4 / -4 / +5 | 132 / 132 / 141.8, 142.1, 142.7 | 132 / 132 / 144.6, 144.7, 144.9 |
| shuffled within page (control) | 132 / 132 / 151.5 (repeat 141.0) | 132 / 132 / 152.7 (repeat 147.5) |

Regular streams are no faster than the unpredictable control.

**3. L2-resident streams (J2 part B).** Tests for an L2-to-L1 prefetcher. 1 MB of data, 16384 accesses per pattern, gaps 0 and 100.
Ascending, descending, +2 and shuffled all have min = p5 = p50 = p95 = 37 cycles. No access was ever an L1 hit (23).

**4. Unfenced dependent chain over cold 4 MB (J2 part C), cycles per access, two passes.**
Ascending 124.2, 124.1; descending 125.4, 125.5; +2 lines 123.6, 123.7; shuffled control 124.3, 124.2.

**5. Unfenced 256-access bursts, then one probe (J2 part D).** Strides ±8 B and ±1, ±2, ±3, ±4, ±8 lines;
probes 1, 2, 3, 4, 8, 16, 24 and 32 strides ahead; probed immediately and after a 2000-iteration wait; 15 repetitions.
The minimum over all 192 ahead-of-stream cells is 132. The last trained line is always 23.

## Method and caveats

- Pages were mapped by touching one line per page. In test 1 the probed lines had never been accessed.
  Caches were evicted with an 8 or 16 MB sweep, and trial order and regions were shuffled in test 1.
- The probe page's TLB entry was warmed by a touch 39 lines from the probe, so 132 is a cache miss, not a TLB miss.
- Wrong-path loads cannot imitate or hide a prefetch: single accesses are fenced, and the burst loop clamps
  its address without a branch.
- Late prefetches would show as intermediate latencies. None fell below the 132-cycle floor, even with long idle gaps.
- Latencies above 132 (161, about 200, up to about 880) occur in the untrained controls too, so they are not
  pattern-dependent. I did not isolate their cause (DRAM timing is a plausible one).
- The chain test averages about 124 cycles for all orders, but about 165 in the fully random chase. The within-page shuffle is
  equally fast, so this is a page-locality effect (TLB and/or DRAM), not prefetching.
- The stream test reports percentiles, not minima, so alone it only bounds early arrival to about 5% of accesses.
  Tests 1, 3 and 5 report minima.
- Not specifically tested: several interleaved streams, compound delta patterns, strides above 16 lines, regular strides after
  store training other than +1 line, multi-core triggers, and instruction prefetching. Repeated random chases (J1 `calib`)
  showed no temporal-prefetch benefit, but only one warm-up lap was given.
- Jobs used: 2 of 10.
