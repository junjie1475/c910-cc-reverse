# R10: how BTB entries are inserted and updated (TH1520 / C910 cores)

## Answer

**Insertion**
- **When:** a taken branch that misses the BTB gets an entry on its **first** taken execution. No second execution and no misprediction count is needed. This holds for `jal` and for always-taken `beq`. After a full BTB flush, a chain of 32–64 jumps that all miss back to back is fully inserted within that one pass: pass 2 is within about 10 cycles of the warm time per pass, so no updates are dropped.
- **Wrong-path branches are inserted too (speculative):** jumps fetched only on the wrong path of a mispredicted branch (a window of about 100 cycles) are in the BTB afterwards. So insertion happens at decode/execute, **not at commit**.
- **Never-taken conditional branches:** I measured no capacity cost from them (`bne x0,x0` vs `nop` gave the same time). This is weak evidence because the test layout was also slowed by page effects (see caveats).

**Update timing**
- **Latency:** a newly inserted entry is fully usable when the same branch comes back at least about 12 cycles later. When a 1-jump loop repeats every 5–10 cycles, the 2nd and 3rd iterations still lose about 2 cycles each. So the write takes roughly 10–20 cycles after the miss. That is a short pipeline delay, not a long deferred queue.
- **Replacing a useful entry is limited, unlike filling a slot from scratch:**
  - Entries left over from a stream that keeps evicting itself (my flush loop) are overwritten at once.
  - An entry that has been hitting is replaced only by a miss that directly follows a correctly predicted branch. In a run of back-to-back misses, **only one replacement happens per loop iteration**, so a 32-branch run takes about 30 iterations to take over. If correctly predicted branches are interleaved between them, the same takeover finishes in about 3–4 iterations.
- **Wrong target on an existing entry (code rewritten in place):** depending on the run, the stale targets were either fixed **about one per iteration** (the same limit) or **never fixed** (still wrong after 2000 passes). What decides between the two is UNDETERMINED. Entries that predicted a branch where there was now a `nop` were cleared within 1–2 passes (one run).

**Address bits that control placement**
- **Slot:** chosen by **PC[12:2]**, which gives 2048 slots. Each of bits 2…11 tested alone separates conflicting branches, and any address difference that includes bit 12 never conflicts. This acts like a direct-mapped 2048-entry table, or equivalently 1024 sets × 2 ways with the way fixed by PC[12].
- **Victim:** decided by the address alone. The incoming branch always replaces the entry with the same PC[12:2], whatever the recency or insertion order. I found no LRU or FIFO choice between ways.
- **Bits ≥13 act like a tag, with a quirk:**
  - Branches that differ only in **bit 13** compete with the limited replacement above. In steady state one of them keeps missing (50% misses for 2 competitors).
  - Branches that differ in **any bit ≥14** replace each other **at once** and thrash (about 100% misses).
  - Why bit 13 behaves differently is UNDETERMINED.
- **Bit 1:** UNDETERMINED (jumps on 2-byte-aligned addresses were slower overall).
- **Separate effect:** more than about 4 distinct 4 KB code pages in use causes extra misses even when slots do not conflict. Its mechanism is UNDETERMINED.

## Evidence

Timing uses `rdcycle` (about 1.85 GHz; ticks/ns = 1.848 in `results/e1`). Each test is a JIT-generated chain of K taken jumps that loops; the cost per pass is the median over passes and reps. On most boards a hit costs about 2 cycles per jump and a miss or wrong target about 4. Board `riscv-runner-3` is faster below 16 jumps (1 cycle per jump). "Evict" means first running an 8192-jump, 32 KB chain that overwrites every slot. Unless noted, numbers are cycles per pass.

**1. Insertion on first execution** (`results/e1/.../log.txt`, INS; K=32 jumps, 64 B stride, passes 1–4)

| condition | pass1 | pass2 | pass3 | pass4 |
|---|---|---|---|---|
| warm | 82 | 80 | 80 | 80 |
| BTB evicted (`jal`) | 221 | 90 | 82 | 80 |
| BTB evicted (`beq` always taken) | 222 | 91 | 89 | 87 (warm 87) |
| K=64, BTB evicted | 348 | 154 | 146 | 144 (warm 144) |

The same pattern repeats in e2, e5 and e6: after eviction, pass 2 is within 2–10 cycles of warm.

**2. Wrong-path insertion** (`results/e2/...` WP, replicated in `results/e11/...`). A branch trained not-taken (30×) waits on a chain of 32 dependent multiplies; then it is taken once, so the mispredicted path runs through an 8-jump chain J. Then J is timed. Cold J = 91, warm J ≈ 39–45.

| condition | J pass1 (e2 / e11) |
|---|---|
| A: mispredicted, J only on the wrong path | **45 / 45** |
| B: no test call (cold control) | 91 / 91 |
| C: J run on the correct path | 45 / 45 |
| D: branch trained taken, no wrong path | 92 / 91 |

Branch mispredicts per test call (perf hardware event): 7.7 / 6.3 for A vs 2.0 / 1.6 for D, which confirms the misprediction happened.

**3. Insertion latency** (`results/e4`, `results/e11`, LATPAD). One jump plus the loop jump, no timer inside the loop. Cold T(N) minus warm T(N), for N=1..5:

| nops per iteration | ≈cycles per iteration | cold − warm |
|---|---|---|
| 0–16 | 5–9 | 11, 13, 15, 15, 15 (iterations 2 and 3 each lose about 2) |
| 24 | ≈12.5 | 11, 10, 11, 10, 9 (nothing extra after iteration 1) |
| 48 | ≈25 | 1, 0, 2, 0 |

**4. Placement bits.**

Slot bits (`results/e6`, `results/e11`, TOG3). Three pages × 8 jumps at the same in-page offsets, so 3 per slot. Page 2 is shifted by 2^b. Two pages = 55.

| b | none | 1 | 2 | 3–11 |
|---|---|---|---|---|
| 3 pages (e6 / e11) | 89 / 89 | 95 / 95 | 71 / 71 | 71 each (no misses) |
| 4 pages (e6 / e11) | 123 / 126 | 140 | 95–97 | 96–97 |

High bits (`results/e8`, `results/e11`, PB2). Two groups of 32 jumps at distance d, same offsets. 151 = all hit. With offsets shifted apart (control), every d gives 151.

| d | 2^12 | 2^13 | 2^14…2^19 | 2^12+2^13 | 2^12+2^14 | 2^12+2^16 | 2^13+2^14 | others without 2^12 |
|---|---|---|---|---|---|---|---|---|
| cycles | 151 | 215 | 273 | 151 | 151 | 151 | 273 | 273 |

Ways test (`results/e6`, `results/e11`, WAYS; 32 jumps per page at the same offsets, pages 0x10…). Cycles per jump for 1–6 pages: 2.72, 2.36, 2.93, 3.2, 3.7, 4.1. With offsets shifted per page: 2.72, 2.36, 2.24, 2.18, 2.35, 2.2–2.5.

**5. Victim choice and limited replacement** (`results/e6`, `results/e7`, `results/e11`; REPL/R2). A, B, C are 32-jump chains on pages 0x30, 0x31, 0x32. A and C have the same PC[12:0]; B differs in bit 12. A probe of 88 means it hits; 150 means it misses.

| sequence | probe A | probe B |
|---|---|---|
| A20 B20 C30 | 150 | 88 |
| (A1 B1)×20 C30 | 150 | 88 |
| B20 A20 C40 | 150 | 88 |
| A20 B20 A5 C40 | 150 | 88 |
| A20 B20 C1 | 88 | 88 |

Takeover curve of C after A20 (`results/e7` R1, e8, e9, e11): 150, 149, 145, 143, 141, … , 89, 87. That is 2 cycles less (one more entry hitting) per pass, finishing at pass about 31.

How long it takes for A to be evicted (`results/e7`): probe A after C2, 3, 4, 6, 8, 12, 16 = 92, 96, 99, 102, 106, 114, 123. So about one A entry is lost per C pass.

Correctly predicted branches in between (`results/e8`, FRONTR): 32 conflicting branches alone take about 30 passes. The same 32 alternating with 32 fresh branches give 808, 235, 173, 153, 151 (all hit by about pass 4).

Takeover with a contender at distance d (`results/e9`, `results/e11`, TAKE; C pass 2 / probe A afterwards):

| d | C pass 2 | probe A afterwards |
|---|---|---|
| 2^12 | 89 | 88 |
| 2^13 | 149, then −2 per pass | 150 |
| 2^14, 2^15, 2^16, 2^18, 2^13+2^14 | 87 (immediate) | 148 |

**6. Wrong-target correction** (32 jumps rewritten in place, targets reversed; steady time is 87, or 80 on runner-3).

| job | per-pass curve |
|---|---|
| e5, e6, e9, e11 | 151, 149, 147, …, 89, 87: one fixed per pass |
| e2, e7, e8 | 151 flat for 1000+ passes |
| e10 (runner-3), 1st test in each process | mostly about 1 per pass, about 4 mispredicts per pass |
| e10, 2nd test in the same process | always 151 flat, about 1 mispredict per pass |

With the stale branches interleaved between correct ones (e10), they were fixed within about 3–10 passes. With the BTB evicted after the rewrite, pass 3 is already warm. Rewriting the same code with the same targets keeps the BTB (pass 2 = warm), so the flush syscall does not clear it. Branch-to-`nop` rewrite (`results/e4` UPD): 130, 89, 89, 87 vs control 89, 87.

**7. Never-taken branches** (`results/e2`, NT): `bne` never taken vs `nop` at the same addresses gave 62 vs 64, 153 vs 155 and 313 vs 314. No difference.

## Method and caveats

- **How tests were built:** a C harness writes chains of `jal` or `beq` into an RWX region at a fixed address, flushes the instruction cache through glibc `__builtin___clear_cache`, and pins itself to one core. Each chain records `rdcycle` once per pass, or timing is taken outside an untimed loop. "Evict" runs an 8192-jump chain.
- **Controls used:**
  - A long `nop` sled that empties the instruction cache without touching the BTB.
  - The same code rewritten with unchanged targets.
  - Layouts with offsets shifted per page, so branches land in different slots.
  - `nop` in place of a never-taken branch.
  - Recency and order permutations for victim choice.
  - Hardware mispredict counts to confirm the forced misprediction.
- **Replication:** job e11 re-ran WP, TOG3, WAYS, PB2, TAKE, REPL and LATPAD on another board and matched the earlier numbers almost exactly.
- **Ruled out:**
  - Instruction-cache misses cost about 40–60 cycles per line, an order of magnitude above BTB misses, and show up only at 32 KB-aligned strides.
  - Transparent huge pages were not available on this kernel, so the I-TLB could not be removed. That is why page-count effects are listed as a separate, unexplained effect. Example: in e4, 16 jumps spread round-robin over 5 or more pages all miss, while grouped by page they mostly hit.
  - A real 16-entry, 1-cycle first-level BTB shows up only on `riscv-runner-3` (e1, e10). On the other boards, chains of 16 jumps or fewer behave like the main BTB. This differs from board to board.
- **Still UNDETERMINED:**
  - Why bit-13-only conflicts get limited replacement while conflicts in bits ≥14 replace at once (partial tag? a hashed region field?).
  - Why fixing a wrong target sometimes never starts.
  - Whether bit 1 is part of the slot index.
  - What causes the page-count effect.
  - Whether "one replacement per iteration" really means "only a miss right after a correct prediction can replace a useful entry". This rule fits the interleaving result but was not isolated further.
- **Platform information read for identification only:** the `isa` line of `/proc/cpuinfo` and the list of perf PMU devices in sysfs. No cache or predictor parameters from the kernel were used. Raw PMU events 0x01–0x2f were scanned and none tracked BTB misses.
- **Jobs used:** 11 (e1–e11).
