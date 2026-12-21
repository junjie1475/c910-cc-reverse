# C6 — Hardware data prefetching on gem5 target `alpha`

## Answer

- **Prefetching detected: NO.** I found no sign of a hardware data prefetcher filling L1 or L2 with lines that had not yet been demanded, for any pattern tested.
- **Patterns that trigger it: none.** Tested, all negative: sequential ascending, sequential descending, and constant strides of ±64, ±128, ±256, ±512, ±1024, ±2048 and ±4096 B. These were driven both by dependent pointer-chase loads (one load PC, constant stride, 2048-access streams) and by independent loads (training lengths of 1, 4, 16 and 32 accesses, then a wait of a few thousand cycles). Next-line (+64 B) and previous-line (−64 B) fills after a demand miss were also absent.
- **Not tested: UNDETERMINED.** Prefetching triggered only by store streams, and prefetchers that only issue under more than one concurrent stream or other unusual triggers.
- Side facts measured along the way: rdcycle is usable (the core runs at about 2 GHz in simulated time, and `clock_gettime` gives 0.5 ns per cycle). The line size is 64 B. L1D is 64 KB (about 3 cycles load-to-use in a chase). L2 is about 2 MB, somewhere between 2 and 4 MB (about 17 cycles). Memory costs about 165 cycles for a random access, including the TLB miss.

## Evidence

### Calibration (job p1: results/p1/gem5_C6_17978793962771, runs `timer`, `lat`)
Random pointer chase, 64 B nodes, warmed, cycles per access:

| footprint | 8–64 KB | 128 KB–2 MB | 4 MB | 8–64 MB |
|---|---|---|---|---|
| cyc/access | 3.00 | 17.0 | 164.5 | 165.8–167.0 |

A 1M-iteration loop shows 4.0 rdcycle per iteration against 5 instret, and gettime 2,000,075 ns against 4,000,179 cycles.

### Ordered vs randomized chase over the same lines (job p1, runs `pat1`, `pat2`: 6 repetitions total, 2048 accesses each, all lines cold after a 32 MB sweep)
Mean cycles per access. The spread across the 6 repetitions is ±0.5 or less.

| stride (B) | ordered | random order (same lines) | page-local random (pages in order) |
|---|---|---|---|
| +64 / −64 | 119.0 / 119.0 | 121.0 / 120.9 | 118.8 / 118.1 |
| ±128 | 119.0 | 124.8 | 118.8 |
| ±256 | 119.0 | 147.4 | 118.9 |
| ±512 | 119.0 | 157.5 | 118.9 |
| ±1024 | 120.9 | 162.6 | 120.9 |
| ±2048 | 124.7 | 165.2 | 124.7 |
| ±4096 | 139.0 | 166.4 | n/a |

The ordered stream is never close to an L2 hit (17) or an L1 hit (3). It costs exactly the same as a page-local random order, which would defeat a stride or stream prefetcher. The gap between ordered and fully random grows with footprint and tracks DRAM row and bank locality (plus TLB locality), not prefetching. The `patg` run, timed with clock_gettime, repeats the result in ns (59.4 ordered against 60.5 random at stride 64).

### Pair test (job p1, run `pair`; 2 reps × 1024 pairs)
Each pair is a random cold line X followed by a dependent load of X+δ. Cycles per pair:

| δ | 0 (single load) | +8 | +32 | +64 | −64 | ±128 | +192 | +256 | +512 | +4096 |
|---|---|---|---|---|---|---|---|---|---|---|
| cyc | 166.9 | 169.6 | 170.1 | 279.7 | 280.7 | 279.9–280.6 | 280.3 | 280.2 | 280.8 | 280.2 |

δ=+8 and +32 hit the same line, so the line is 64 B. δ=±64 costs a full extra row-hit DRAM access (about 113 cycles), the same as +4096. So nothing fetches the adjacent line when X misses.

### Train-then-probe (job p3: results/p3/gem5_C6_179788533530740; supersedes job p2)
Setup: 128 regions, set-staggered. In each region, T accesses train at stride s (ascending or descending), followed by a delay of about 600 dependent multiply+add iterations. Then a dependent chase visits one probe line per region in random order. The probe is either the last trained line (d=0, positive control) or the line d strides ahead (d=+1, +4, +8), or 2 strides behind the start. Two measurements per cell; cycles per probe:

| training | dir | s=64 | 128 | 256 | 1024 | 4096 |
|---|---|---|---|---|---|---|
| indep T=16, **d=0 (control)** | + | 10.0 | 10.3 | 11.7 | 10.2 | 10.2 |
| indep T=16, d=+1/+4/+8 | + | 153–156 | 158–166 | 156–160 | 154–159 | 159–164 |
| indep T=16, d=+1/+4/+8 | − | 156–165 | 155–164 | 154–160 | 151–158 | 154–160 |
| chase T=16, **d=0 (control)** | ± | 10.4–10.7 | 9.9–10.7 | 9.9–11.6 | 10.2 | 10.2 |
| chase T=16, d=+1/+4/+8 | + | 154–161 | 156–165 | 155–159 | 153–155 | 156–163 |
| chase T=16, d=+1/+4/+8 | − | 155–158 | 156–165 | 154–157 | 150–160 | 152–155 |
| behind start (d=−2), all | ± | 149–166 | | | | |

Stride 64, varying training length (all 4 training/direction combinations):

| T | d=0 (trained line) | d=+1/+4/+8 |
|---|---|---|
| 0 (no training) | n/a | 130–151 |
| 1 | 3.2 | 134–155 |
| 32 | 13.3–14.0 | 156–166 |

Trained lines come back at L1 or L2 latency (3–14 cycles). Lines ahead of a trained stream cost as much as untrained lines (about 150–165, no lower than the T=0 control), in both directions, at every stride, and with either training type. A prefetched line would cost 3 to 17 cycles.

### Independent-load streaming (job p2: results/p2/gem5_C6_179788403229151, run `stream`)
8192 independent loads, cycles per line, 2 reps: ascending ≈ descending at every stride (e.g. 16.7 against 17.1 at 64 B, 13.9 against 13.8 at 512 B), with random order at 19.4–21.5. Ascending gets no advantage over descending, which matches no direction-specific prefetcher. The absolute numbers are bounded by MLP or bandwidth, so this is only supporting evidence.

## Method and caveats

- **Timing:** rdcycle wrapped in `fence`, averaged over 128–8192 dependent accesses, so per-access timing overhead does not matter. Every result was repeated, either within the run or across runs with different seeds, and repeats agree within a few cycles.
- **Cache flushing:** a 32 MB read sweep, sized against the measured LLC (L2 about 2–4 MB). The positive controls in p3 (d=0 at 3–14 cycles) show the method does see cached lines.
- **Job p2's probe results are invalid and not used.** All regions were spaced 512 KB apart at the same offset, so the probe lines conflicted in a single cache set; that is why its d=0 control also missed. Job p3 fixed this with per-region staggered offsets, and its control passes.
- **Alternatives ruled out:**
  - Row-buffer and TLB locality explain the ordered-vs-random gaps (page-local random = ordered).
  - A late prefetch, still in flight, would have shown up as a partly reduced cost in the p1 chase. A delayed one would have shown up in p3, where the probe comes thousands of cycles after training. Neither appeared.
  - Training through either independent or dependent loads makes no difference.
- **Still uncertain:**
  - Store-triggered prefetching was not tested.
  - Prefetchers that need many more than 32 training accesses before an isolated probe: the p1 chase covers 2048-access streams, but only by average latency, which showed no benefit.
  - Prefetching into a level below L2 cannot be told apart from DRAM, although no level shows up between 17 and about 120 cycles.
  - Instruction prefetching is out of scope.
- **Jobs used: 3** (p1, p2, p3).
