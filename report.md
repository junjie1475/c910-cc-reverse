# R9 — Predictor indexing, aliasing, and cross-context interference (TH1520 / C910)

## Answer

**(a) Is branch history / predictor state private to each core? Yes, it is private to each core.**
- A history-dependent victim on core 0 kept the same miss rate whatever ran on cores 1–3. G is 32 tests that are predictable only from global history: 0.51 to 0.80 misses per call in every condition, ±0.03 within a job.
- PC-indexed state was not affected from another core either. Victim F (32 tests, constant direction) stayed at 0.03–0.5 misses per call while another core ran the same code at the same VA and PA with the opposite direction. On one core, the same training gives about 35 misses per call.
- This held for aggressor threads on 1 core and on 3 cores, and for a separate aggressor process. It was repeated in 3 jobs (j4, j5, j6).

**(b) Do different branches alias into a finite set of index entries? Yes.**
What I measured, using branches with an identical preceding history:
- **PC bits used:** only PC[13:4] separates branches. Two branches whose addresses differ only in bits 14 and up share one entry. This was tested for every power of two from 2^14 to 2^26, and for 16K+16K and 16K+32K. So did two branches in the same 16-byte block (offsets +2, +4, +6, +8 and +12 all share an entry). Offsets that change any of bits 4–13 (+16 up to +8192, and 16K+16 up to 16K+8K) were separate in steady state.
  - In other words, the PC part of the index is 10 bits: 1024 sixteen-byte "slots" that repeat every 16 KB of address space.
  - The 16 KB aliasing also holds between processes. A trainer running code at VA+2 MB in another process interfered fully.
- **History used:** the global history of the last **22 conditional-branch outcomes**.
  - Both taken and not-taken branches shift it.
  - Inverting the 21st or 22nd most recent branch gives a different entry. Inverting the 23rd or older does not.
  - With 21 intervening branches a test is still predicted from the previous test's outcome; with 22 or more it is not.
  - Branch PCs are not part of the history: moving the filler code by 16 B, 4 KB, 8 KB or about 13 KB changed nothing.
  - An extra unconditional `jal` did not change the history. An extra not-taken conditional branch did.
- **How history and PC are combined: UNDETERMINED.** History bits are not simply XORed onto the PC bits used. Flipping history position 21 or 22 could not be cancelled by changing any single PC bit 1–13. Other flip positions gave interference at almost every PC offset, so the combining function is not a plain concatenation either. I could not pin down the hash.
- **Capacity:** with 50% taken branches, misses per branch were 0.001 at 1024 branches, 0.007 at 2048, 0.026 at 4096, 0.055 at 8192 and 0.33 at 65536. With 12.5% taken branches (histories mostly zero), collisions appeared already at 256 to 1024 branches. Exact table size: UNDETERMINED.
- **A second, one-directional interference also exists.** A taken conditional branch B makes a not-taken branch A mispredict when their addresses share PC[8:4]. Seen at offsets 512, 1024, 2048, 4096, 8192, 16K+512, 24K, 72K and 256K+512, at about 1.0 miss per iteration.
  - The reverse case (B not-taken, A taken) gave no misses.
  - An unconditional `jal` at B's address did not cause it.
  - The mechanism is UNDETERMINED. It looks like a second, less selective structure that predicts "taken", such as a small taken-branch/BTB-like table matching on low PC bits.

**(c) Does training in one address space affect prediction in another? Yes.**
- The predictor is not flushed and not separated by address space on context switches. The trainer (another thread, another process, or another process whose code sits on different physical pages at the same VA) ran 4 times; then the victim ran its 32-test block once on the same core.
- Victim misses per call:
  - after opposite-direction training: 40 to 46;
  - after same-direction training: 3 to 9;
  - with an idle trainer (only the context switch): 14 to 18.
- So training in another address space both hurts the victim (opposite direction) and helps it (same direction).
- The effect is the same for a separate process, for different physical pages, and for trainer code at VA+2 MB, which aliases because of the 16 KB rule.

**Jobs used: 9 of 12.** j1 to j3 measured cycles only and were inconclusive; j2 re-ran j1's tests by mistake; j8 crashed on a bug in my code.

## Evidence

All counts are user-mode `PERF_COUNT_HW_BRANCH_MISSES` read with `perf_event_open`. I set `perf_event_paranoid=-1` on the runner; there is no perf binary. Code was JIT-generated into RWX memory so every branch address was controlled exactly.

### Counter validation (j4, `results/j4/t179785828927350/log.txt`, E0)

One branch `bne a0,x0,+8` per call, 20000 calls:

| direction sequence | misses/call | branches/call |
|---|---|---|
| always taken | 0.000–0.006 | 3.02 |
| always not-taken | 0.000–0.001 | 4.02 |
| random (urandom) | 0.499–0.502 | 5.02 |
| alternating | 0.000–0.001 | 6.02 |
| period 4 (1100) | 0.0005–0.02 | 6.02 |

The counter behaves as expected: 0.5 misses for random directions, and simple patterns are learned. Earlier cycle measurements put the misprediction penalty at about 15–18 cycles (j3 E0).

### History length (j5, `results/j5/t179785853225283/log.txt`, E1)

Each call runs 16 units of (H filler branches + 1 test branch). All 16 tests in a call take the same random direction. Fillers follow a fixed pseudo-random taken/not-taken pattern.

x = (rand − const)/(N−1) is about 0 if the history still reaches the previous test, and about 0.5 if it does not:

| H | ≤13 | 16–21 | **22** | 23 | 24–48 |
|---|---|---|---|---|---|
| x | 0.03 | 0.03–0.10 | **0.54** | 0.27 | 0.48–0.68 |

H=14 and H=15 are outliers (0.53 and 0.30), most likely address-layout aliasing because the unit size is 120–128 B. All-not-taken and all-taken fillers break the link at the same H=22, so not-taken branches also shift the history.

History flip test, A at t and B at t+64K, same index (j6 E6b and j7 E7c, column dPC=0). Miss ≈1 means A and B share an entry; ≈0 means they are separate:

| flipped filler j (most recent = 1) | 21 | 22 | 23 | 24 | 26 / 30 |
|---|---|---|---|---|---|
| j6 opp misses/iter | 0.011 | 0.008 | 1.148 | 1.005 | 1.67 |
| j7 opp misses/iter | 0.018 | 0.015 | 1.091 | 1.167 | – |

This gives a history length of exactly 22 conditional branches.

Path-history check (j7 E7b): A copy of the filler routine moved by +0x10010, +0x11000, +0x12000, +0x12010 or +0x13330 still aliased (opp 1.00–1.01), so filler PCs do not enter the history.

What shifts the history (j6 E6c): FILL_B equals FILL_A plus one extra instruction. A and B alias (≈1) only if the history did not change.

| extra instruction | none | nop | `jal x0,+4` | `beq` taken to +4 | `bne` not-taken |
|---|---|---|---|---|---|
| opp misses/iter | 1.54 | 1.78 | 1.00 | 1.10 | **0.010** |

The taken branch to +4 did not change the history, which is ambiguous: a branch to the next instruction may be dropped as a no-op.

### PC bits in the index (j5 E4; j6 E6a; j9 E8)

Steady state: loop{A(1); B(0)} with identical history, B at A+S. About 1 miss/iter means aliasing (self control: 1.00):

| S | 16 – 8192 (shared fillers) | 512 – 8192 (inline) | 16K | 32K … 64M (every 2^k) | 16K+2/4/6/8/12 | 16K+16 … 16K+4096 | 16K+8K | 32K, 48K |
|---|---|---|---|---|---|---|---|---|
| opp misses/iter | 0.003–0.06 | 0.000–0.003 | 1.00–1.94 | 0.99–1.51 | 1.00–1.03 | 0.004–0.03 | 0.0003 | 1.00 |

### One-directional interference (j9 E8, `results/j9/t17978593237694/log.txt`)

Only the test PC differs. Columns are steady-state alternation, misses/iter:

| S | 16–256 | 512 | 1024 | 2048 | 4096 | 8192 | 16384 | 16400 | 16896 | 24576 | 73728 | 262656 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| A taken, B NT | ≤0.007 | 0.008 | 0.000 | 0.004 | 0.001 | 0.000 | 1.003 | 0.000 | 0.003 | 0.000 | 0.004 | 0.006 |
| A NT, B taken | ≤0.007 | **1.001** | **1.002** | **1.000** | **1.004** | **1.009** | 2.000 | 0.010 | **1.002** | **1.003** | **1.028** | **1.000** |

In the train-then-probe version (B trained 4 times, then A probed once), a not-taken A after a taken B also missed at S=256. A `jal` placed at B's address caused no misses at any S (0.02–0.34). Not-taken-trained B never hurt a taken A except at 16K multiples and at 16K+256.

### Capacity (j4 E5)

M distinct consecutive branches, each with a fixed random direction:

| M | 64 | 256 | 1024 | 2048 | 4096 | 8192 | 16384 | 32768 | 65536 |
|---|---|---|---|---|---|---|---|---|---|
| miss/branch, 50% taken | 0.0002 | 0.0002 | 0.0013 | 0.0069 | 0.026 | 0.055 | 0.104 | 0.218 | 0.328 |
| miss/branch, 12.5% taken | 0.0004 | 0.016 | 0.031 | 0.043 | 0.069 | 0.092 | 0.114 | 0.127 | 0.134 |

### Cross-address-space, same core (j5 E2 and j6 E2; j6 shown)

Block of N=32 units (H=40). The trainer runs the block 4 times, then the victim runs it once, pinned to the same core and handed off through pipes. Values are mean victim misses per call (V=1 / V=0):

| trainer context | idle | same dir | opposite dir | opposite dir, code at VA+2M | opposite dir, VA+2M+8K |
|---|---|---|---|---|---|
| same thread, no switch (positive control) | 1.1 / 1.0 | 2.0 / 1.4 | **35.2 / 36.1** | 33.1 / 36.0 | 31.3 / 30.5 |
| other thread (same mm) | 17.4 / 18.0 | 7.8 / 6.5 | **40.3 / 44.2** | 42.0 / 45.4 | 41.3 / 42.1 |
| other process (fork, shared physical pages) | 16.0 / 16.0 | 5.4 / 4.6 | **40.7 / 43.0** | 40.7 / 42.9 | 39.6 / 41.7 |
| other process, same VA, new physical pages | 15.5 / 16.2 | 8.6 / 7.1 | **40.6 / 41.6** | 42.5 / 42.2 | 39.7 / 42.4 |

j5 gave the same picture (fork: same 5.2/3.4, opposite 41.3/40.4, idle 13.1/14.9). The VA+2M+8K copy was meant as a non-aliasing control, but it also interfered. That fits the one-directional / train-then-probe interference above (j7 E7d: copies at +16, +4K or +8K+16 gave 23–27 of 32 misses), so it is not a clean negative control.

### Cross-core (j4, j5, j6 E3)

Victim on core 0. Values are victim misses per call. On one core, the opposite-direction trainer gives about 35 per call.

| aggressor | F victim (const, 32 tests), j5 | F victim, j6 | G victim (history-predicted), j5 | G victim, j6 |
|---|---|---|---|---|
| none | 0.03–0.50 | 0.05–0.10 | 0.79–0.92 | 0.64–0.68 |
| F, opposite direction, thread on core 1 | 0.52 | 0.20 | 0.81 | 0.64 |
| F, opposite direction, threads on cores 1–3 | 0.13 | 0.55 | 0.87 | 0.64 |
| F, opposite direction, process on core 1 | 0.16 | 0.12 | 0.81 | 0.66 |
| F, random direction (any placement) | 0.10–0.12 | 0.10–1.5 | 0.80–0.86 | 0.65–0.66 |
| G, random direction (any placement) | 0.10–0.31 | 0.12–0.91 | 0.81–0.88 | 0.65–0.66 |

No condition comes close to the about 32 extra misses that sharing would cause.

## Method and caveats

**Platform and method.**
- Platform identification used only `uname` and cpufreq sysfs (performance governor, 1.848 GHz). I read no cache or predictor parameters from the kernel and used no web or external documentation.
- Code was generated at runtime: filler branches `beq/bne t1,x0` with t1=0, so they are real conditional branches with a known direction, and test branches `bne a0,x0`.
- Copies were placed at chosen offsets: same VA in a forked child, same VA on fresh physical pages in a remapped child, and 2-byte-aligned placement for the low-bit tests.
- Measurement used user-mode perf branch-miss counts, after validation (E0).

**Problems along the way.**
- j1 to j3 used only rdcycle. The signal was buried by aliasing artefacts and cycle noise: all-same-direction fillers alias with the test branch once the history is saturated. j2 re-ran j1 by mistake.
- Switching to perf counters (j4) and pseudo-random filler patterns (j5 on) fixed this.
- j8 crashed: a memset overwrote live code. j9 is the corrected re-run.

**Alternative explanations ruled out.**
- Cross-core: cache or bandwidth contention would raise cycles, not misses. Same-direction versus opposite-direction aggressors running identical code serve as a control, and neither showed predictor interference.
- (c), alternative explanation: the kernel flushes on switch and the victim simply relearns. Ruled out because same-direction training cut victim misses below the idle-trainer level, while opposite-direction training raised them to about full.
- (b): the 16 KB aliasing shows up in steady-state alternation with identical history, at every power of two from 16 KB to 64 MB and across processes. It is not an i-cache or TLB effect, because the same-direction control stays at about 0.

**Remaining uncertainties.**
- The exact hash combining the 22-bit history with PC[13:4].
- Table size and associativity, and whether there are tags.
- The mechanism behind the one-directional, PC[8:4]-matched "taken" interference (I can't tell whether it is in the direction predictor or a taken/BTB-like structure).
- The H=14/15 layout outliers in E1.
- The idle-trainer level of 14–18 misses shows that the kernel and the switch path disturb the state partly (kernel misses were not counted), but they do not flush it.
