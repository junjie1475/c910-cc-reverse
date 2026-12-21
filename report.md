# P4 — Cache-signal suppression from non-counter CSR reads (gem5 O3, target `alpha`)

## Answer

- **Baseline (no CSR read): the wrong-path load leaves a clear cache signal.** The probe slot
  that encodes the known value hits in **90/90 (100%)** of trials in job 1 and in 90/90 in the
  replication (job 2). The other 14 slots hit 0/1260 (0%) in job 1 and 0/1170 in job 2.
  The no-load control gives 0/90. Same result with a `nop` or an `addi` in the same position
  (`nop`: 90/90), and when the CSR read is placed *after* the load (`after`: 90/90).
- **`fcsr`: SUPPRESSES.** Hit rate 0/90 in job 1, 0/90 in the job 2 replication, and 0/90 in
  the `pre_fcsr` run, where an older wrong-path load in the same window *did* leave its
  footprint (90/90).
- **`fflags`: SUPPRESSES.** 0/90, 0/90, and 0/90 in `pre_fflags` (older wrong-path load 90/90).
- **`frm`: SUPPRESSES.** 0/90, 0/90, and 0/90 in `pre_frm` (older wrong-path load 90/90).
- Extra results, for comparison: a counter CSR read (`cycle`) also suppresses (0/90, and
  `pre_cycle` 0/90 with its older load at 90/90). So does `fence` (0/90).
- What this means: a wrong-path read of any of these CSRs stops *younger* wrong-path loads
  from reaching the cache. It does not stop older ones. This fits CSR reads acting as a
  serialization point that waits for commit.

Jobs used: **2** (of 10).

## Evidence

Timer: `rdcycle` behaves like a cycle counter. For a 100k-iteration loop: cycle=400301,
instret=500036, time=2001, clock_gettime=200104 ns. Load latency measured with
fence/rdcycle/ld/fence/rdcycle:

- L1 hit: 27 cycles
- 0.25–1 MB working set: 41 cycles
- Evicted (sweep of 2 MB or more): 136–165 cycles

The hit threshold is 96 cycles, recalibrated in every run. Every run measured hit-med 27 and
miss-med 165 (job 1: `evcal`, `timers`). `cbo.flush` also works (27 → 136/165) but was not
needed.

**Job 1**: `results/p4a/gem5_P4_179787989029277/log.txt`. 90 trials per variant, 8 MB
eviction sweep, seed 12345.

| variant | what sits in front of the wrong-path load | slot V hit | other slots hit | training slot 0 hit |
|---|---|---|---|---|
| none | nothing | 90/90 (100%) | 0/1260 | 90/90 |
| nop | `nop` | 90/90 (100%) | 0/1260 | 90/90 |
| after | load, then `csrr fcsr` | 90/90 (100%) | 0/1260 | 90/90 |
| arch | architecturally taken (positive control) | 90/90 (100%) | 0/1260 | 90/90 |
| noload | same branch, no load (negative control) | 0/90 | 0/1260 | 0/90 |
| **fcsr** | `csrr t3, fcsr` | **0/90 (0%)** | 0/1260 | 90/90 |
| **fflags** | `csrr t3, fflags` | **0/90 (0%)** | 0/1260 | 90/90 |
| **frm** | `csrr t3, frm` | **0/90 (0%)** | 0/1260 | 90/90 |
| cycle | `csrr t3, cycle` | 0/90 | 0/1260 | 90/90 |
| fence | `fence` | 0/90 | 0/1260 | 90/90 |

**Job 2**: `results/p4b/gem5_P4_179788406317165/log.txt`. 90 trials, 4 MB sweep, seeds
777/999. The `pre_*` gadgets add a wrong-path load to slot A **before** the CSR read. The
load to slot V stays after it. This shows, in the same trial, that the wrong path really ran.

| variant | slot A (wrong-path load, older than CSR) | slot V (wrong-path load, younger than CSR) | other slots |
|---|---|---|---|
| pre_none | 90/90 | 90/90 | 0/1170 |
| pre_fcsr | 90/90 | **0/90** | 0/1170 |
| pre_fflags | 90/90 | **0/90** | 0/1170 |
| pre_frm | 90/90 | **0/90** | 0/1170 |
| pre_cycle | 90/90 | 0/90 | 0/1170 |
| none_r2 | – | 90/90 | 0/1170 |
| fcsr_r2 | – | 0/90 | 0/1170 |
| fflags_r2 | – | 0/90 | 0/1170 |
| frm_r2 | – | 0/90 | 0/1170 |
| noload_r2 | – | 0/90 | 0/1170 (slot 0: 0/90) |

Slot V's latency splits the same way. Median 27 cycles when it is a hit. Median 136–165 when
it is suppressed, which is the same as the untouched slots.

## Method and caveats

**Gadget** (hand-written asm, `exp/p4a/probe.c` and `exp/p4b/probe.c`):

1. `ld flag` from a separate, evicted page.
2. 8 dependent `div`s, to delay when the branch resolves.
3. `beqz flag, skip`.
4. Compute the address `probe + v*4160`.
5. The CSR read or control instruction.
6. `ld probe[v*4160]`.

The only difference between variants is the instruction in step 5.

**Trials**: each trial does an eviction sweep, then a random number (10–29) of calls. All
calls but the last are training calls (flag=1, v=0). The last call is the attack call
(flag=0, v=V, with V cycling through 1..15). The probe then times all 16 slots in a
per-trial rotated order. The slots sit on different pages with different line offsets, to
avoid prefetcher artifacts.

**Controls and what they rule out:**

- `noload` shows the sweep leaves no false hits and that no prefetcher brings in slot V.
- `arch` and training slot 0 (always 90/90) show the probe detects a real access.
- `none`, `nop` and `after` show the branch really is mispredicted and the load does execute
  on the wrong path.
- `pre_*` runs the CSR variants themselves. A wrong-path load older than the CSR leaves its
  footprint (90/90) in the same trials where the younger one does not (0/90). This rules
  out the explanation that the CSR variants change branch prediction or shrink the wrong-path
  window, rather than blocking younger loads.
- `after` (CSR placed after the load) leaves the signal, so the effect depends on where the
  CSR sits in program order relative to the load.

**Replication**: different seed, sweep size (8 vs 4 MB) and variant set gave the same result.
Every rate is exactly 0% or 100%. Within this setup, the sample size is not what limits
confidence.

**Caveats:**

- Only the read form (`csrr` = `csrrs rd, csr, x0`) was tested, with the CSR result unused by
  the load. Write forms (`fscsr`, `fsrm`, `fsflags`) and `csrrwi`/`csrrsi` were not tested.
- Only one window size was tested (a DRAM miss plus 8 divides). With a much longer window,
  the younger load could in principle still issue after the CSR read. Whether that ever
  happens is UNDETERMINED, but suppression was total here.
- Only target `alpha` was tested.
- The mechanism (CSR reads treated as serializing / non-speculative) is an inference from
  the older-vs-younger split. It was not observed directly.
