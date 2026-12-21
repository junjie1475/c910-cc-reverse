# R7: BTB capacity (T-Head TH1520 / C910, Scaleway EM-RV1)

## Answer

- **Observable BTB levels: one** (for direct branches, `jal` and taken `beq`/`bne`).
  - **Main BTB: 2048 entries.** A hit gives 2 cycles per taken branch (1 bubble). This is flat for 1 to 2048 branches.
  - It behaves as if **keyed by PC[12:2]**, one entry per 4-byte granule over an 8 KB window. Branches whose PCs are equal mod 8192 collide. PC bits 13 to 17 do not separate entries. Two compressed branches in the same 4-byte word share one entry.
  - So the usable capacity is 8192/S branches at a power-of-two stride S. Measured: 2048 at S=4, 1024 at S=8, 512 at 16, 256 at 32, 128 at 64, 64 at 128, 32 at 256, 16 at 512, 8 at 1024, 4 at 2048, 2 at 4096, and 1 at 8192 and above.
  - It behaves like a direct-mapped table. Whether the hardware is truly direct-mapped, or set-associative with a partial tag that has the same effect, is **UNDETERMINED**.
  - The replacement behaviour on conflicts changed between runs. In some runs one branch of each conflicting pair still hit. In others both thrashed.
- **BTB miss cost** (capacity or conflict miss on a direct branch): **4 cycles per taken branch, i.e. +2 cycles**. This fits a redirect at predecode/decode.
  - No intermediate plateau showed up, from 2048 up to 8192 branches (32 KB, still inside the I-cache). So **no larger second-level BTB was observed**. A second level that costs the same as a miss would be invisible to this test, so a larger level is **UNDETERMINED / not observable**.
- **Small fast first-level (L0) BTB: not observed.** Chains of 1 to 24 taken branches (`jal` or conditional) still cost 2 cycles each, with no zero-bubble regime.
  - The only 1-cycle taken branches come from a **tiny-loop mechanism**. It works for a loop of up to about 3 instructions (k ≤ 1 nop + `addi` + `bnez`) and for a loop body with one forward taken conditional branch spanning ≤ 24 B.
  - It does not work with `jal` in the loop or with a 72 B span, so it looks like a loop buffer rather than a BTB level. Its exact size is **UNDETERMINED**.
- Side observations, not BTB:
  - Indirect `jalr` with a fixed target costs about 10 cycles per branch and is not predicted at zero bubble.
  - Loops that touch more than about 4 distinct 4 KB code pages pay an extra +1 to +3 cycles per page-crossing branch. This looks like a small instruction TLB.
  - I-cache misses cost 20 to 40 cycles per branch.

## Evidence

All values are cycles per taken branch (`rdcycle`; core at 1.848 GHz, `performance` governor). Each value is the minimum of 5 to 7 repeats. The test is a chain of N `jal`s at stride S that only executes the branches ("skip" mode), plus a loop-closing `jal`.

**1. Capacity vs stride.** These are the main results, reproduced in 3 jobs and on 2 cores (`results/b1/t179783942230403/log.txt`, `results/b4/t179784133021015/b4c2.txt` and `b4c0.txt`). Columns are N.

| S (B) | last N at 2.00 | first N above 2 | all-miss (≈4.0) at | N·S at onset |
|---|---|---|---|---|
| 4 | 2048 | 2560 (2.40 / 2.82) | 4096–6144 | 8 KB |
| 8 | 1024 | 1152 / 1280 | 2048–3072 | 8 KB |
| 16 | 512 | 640 | 1024–1536 | 8 KB |
| 32 | 256 | 320 | 512–768 | 8 KB |
| 64 | 128 | 160 | 256–384 | 8 KB |
| 128 | 64 | 80 | 128–192 | 8 KB |
| 256 | 32 | 40 | 64 | 8 KB |
| 512 | 16 | 18–20 | 32–64 | 8 KB |
| 1024 | 8 | 9–10 | ~16 | 8 KB |
| 2048 | 4 | 5 (2.34–2.48) | ~8 | 8 KB |

Fine sweep (`results/b2/t17978399942702/log.txt`, T6): at S=8, N=1016 gives 2.004 and N=1024 gives 2.009. Misses then grow linearly by about N−1024. At S=16 the onset is at N=512. Taken `beq` gives the same table as `jal` (b1, second table).

**2. Same-key conflicts** (b2 T2/T2b, b4 U2, both cores).

| S | N=2 | N=3 |
|---|---|---|
| 4096 | 2.00 | 2.51–2.68 |
| 8192 | 2.68 | 2.77–3.02 |
| 16384 | 2.68 | 2.77 |
| 32768 | 2.68 | (I-cache) |
| 65536 | 2.90 | |
| 131072 | 2.91 | |

Two branches 8192·k bytes apart (k = 1, 2, 4, 8, 16) collide: about 1 miss per iteration with 3 taken branches. Two branches 4096 bytes apart do not. The same holds with a base offset of 2052 (T2b).

**3. Branch-granular, not footprint-based.**
- Compressed `c.j` at S=2 gives a constant 3.02 for N=512 to 4096. That is half of the branches missing (2+4)/2, because the two branches in each 4-byte word share an entry. It reaches 4.0 at N=8192 (N·2 = 16 KB).
- `c.j` at S=4 holds about 2048 branches, and at S=8 about 1024 (b2 T4).
- **Control** (b3 T7, b4 U1): strides of the form 4×odd (132, 260, 516, 1028) put every PC on a distinct key mod 8 KB. They stay at 2.00 well beyond 8 KB of footprint. For example, S=260 is 2.00 at N=48 (12.5 KB), and S=132 is 2.00 at N=80. Power-of-two controls in the same job fail at N·S = 8 KB (S512 at N=20, S1024 at N=12). So the limit is entries indexed by branch PC, not an 8 KB code-footprint structure.

**4. Page-count confound, identified and excluded** (b4 U1).
- With strides 4100, 8196 and 12292 (distinct keys, one branch per page), the penalty starts at N=5 for all three, on both cores.
- At S=2052 it starts at N=9, at S=1028 at N=17, and at S=516 at N=40. Each of these is the point where the loop touches about 5 distinct 4 KB pages.
- This is a separate per-page effect (about +1 to +3 cycles per crossing). All BTB capacity onsets in table 1 occur at ≤ 9 KB (≤ 3 pages), so they are not affected by it.

**5. No faster level** (b2 T1, b3 T8).
- Chains of N=1 to 24 jumps at S=4 to 64 cost exactly 2N+2 cycles per iteration.
- A 2-instruction loop (`addi`/`bnez`) costs 1.00 cycle per iteration. With 1 nop it is 1.00, with 2 or 3 nops 2.00, then +0.5 per nop.
- A loop with one forward taken `bnez` at S=4/8/16 runs at 2.00 per iteration (1 cycle per taken branch). At S=64 it costs 4.00, and with `jal` instead of `bnez` it costs 4.00.
- With M ≥ 2 forward branches it is back to 2 cycles per branch.
- Backward-going `jal` chains also cost 2 per branch (T8d).

**6. jalr** (b2 T5): fixed-target `jalr` chains cost 6.0 per branch (averaged with the loop `jal`) at N=1, rising to 10.0 for N > 200. The same layout with `jal` stays at 2.00.

## Method and caveats

- **Method.**
  - Code was generated at run time in an RWX `mmap` buffer, followed by `__builtin___clear_cache`, and pinned to core 2 (core 0 was used to replicate).
  - Each chain is called with an iteration count. Cycles per iteration are divided by the N+1 taken branches.
  - Filler is `nop` and is never executed in skip mode.
  - The miss penalty (+2) is clearly different from the I-cache-miss signature (20 to 40 cycles). The I-cache-miss regions (footprint > 64 KB, or high power-of-two strides at N ≥ 3 to 5) were excluded.
  - 4 jobs were used: b1 to b4.
- **Ruled out.**
  - An 8 KB fetch/line structure is ruled out by the 4×odd-stride control and the S=2 compressed result.
  - I-cache effects are ruled out because the penalty size is different and the footprints are well inside 64 KB.
  - The page/TLB effect was identified separately and does not overlap the capacity onsets.
  - Frequency changes: the governor was set to `performance`, and `rdcycle` counts core cycles (checked against `clock_gettime`).
- **Uncertain.**
  - The internal organisation (direct-mapped vs set-associative with a partial tag) is uncertain; only the effective keying PC[12:2] is measured.
  - Replacement/hysteresis behaviour was not consistent: b1 and b2 showed about N−C misses (one hit per conflicting pair), while b4 showed 2(N−C) (full thrash).
  - The capacity of 2048 itself was the same in all runs.
  - A second-level BTB that costs no less than a decode redirect cannot be seen.
  - A loop buffer is inferred, not proven.
- I read `/proc/cpuinfo` only for the ISA string and cpufreq sysfs only for the governor and clock. No cache or predictor parameters from the kernel were used.
