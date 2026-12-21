# C2: cache-maintenance operations and observation channels (target `alpha`)

## Answer

**Usable from the user program (execute without trapping, effect verified)**

| op | verified effect |
|---|---|
| `cbo.flush` | Writes back dirty data and invalidates exactly one 64-byte line in all cache levels **and in the other core's caches**. Works on writable data, `.rodata` and `.text`; a misaligned address acts on the containing line. |
| `cbo.inval` | Executes as a **true invalidate, not as a flush**: the line is removed everywhere and **dirty data is discarded** (stale memory value returns, 64/64), including data dirty only in L2 or in the other core's cache. Usable for eviction, but destructive. |
| `cbo.clean` | Writes dirty data back (clean then inval keeps the new value, 64/64) but **leaves the line cached** (reload 23 cycles). Not usable as an eviction primitive. |
| `cbo.zero` | Zeroes the 64-byte line and leaves it cached (not a flush). |
| `prefetch.r/.w/.i` | Execute and really fetch the line (evicted line then reloads in 23 cycles). |
| Conflict/capacity eviction | Works as a flush substitute: >=4 lines at 16 KiB stride evict from L1D, >=16 lines at 128 KiB stride evict from L2. |

**Execute but do not flush data:** `fence.i` (neither D-side reload nor call latency changes), `fence.tso`, `pause`, NTL hint; `msync(MS_INVALIDATE)` and `madvise(MADV_DONTNEED)` return 0 but are ignored.

**Trap / abort the program:** T-Head `th.dcache.civa/cva/iva/ciall`, SiFive `cflush.d.l1` (both forms) and `cdiscard.d.l1` (all unknown instruction); `sfence.vma` (illegal in user mode); syscall 259 `riscv_flush_icache` (simulator aborts: "out of range"). `cbo.flush` on a NULL or unmapped address page-faults.

**Flush+Reload: YES, same-core and cross-core.** Timer: `rdcycle` (works, cycle-resolution). Latencies include about 20 cycles of measurement overhead:
- L1 hit **23**; L2 hit **37**; **flushed 132 typical** (132-161 common, tail to ~890).
- Cross-core: victim loaded **39**, victim stored **29**, flushed/no access **132-134** (up to ~890).
- 16-way secret decode: 200/200 same-core, 200/200 cross-core; 0 false hits with an idle victim. Threshold of 60-100 cycles separates them.
- Exception: a line recently *written back* by a flush can reload in **77** cycles rather than 132; still well separated from a hit.
- Also works on code: flush a text line, victim executes it, load reload = 38 versus 132-162 without execution.

**Other channels**
- **Evict+Reload: works.** Same-core via L1 eviction (23 vs 37; 200/200) or L2 eviction (23 vs ~189; 199/200). Cross-core works (39 vs ~191; 100/100) **only if the victim has no copy in its private L1**; evicting from L2 does not remove the victim's L1 copy (otherwise 16/100).
- **Prime+Probe: works.** L1D same-core (64 KiB, 4-way, 256 sets): +14 cycles per set, 240/240 decode. Shared L2 (2 MiB, 16-way, 2048 sets): same-core 120/120; cross-core 120/120 if the victim's access reaches L2, but only 19/60 and 17/60 when the victim's line stays in its own L1.
- **Flush+Flush: partial.** `cbo.flush` time does **not** reveal whether a line is cached (56 vs 56 same-core). It does reveal **dirty** lines, by only 5 cycles (61 vs 56 same-core, 63 vs 58 cross-core; 99/100). `cbo.clean` time shows the same +5 for other-core-dirty lines; `cbo.inval` is faster on them (30 vs 56-58) but destroys the data.
- **Coherence-state timing: works** (cross-core reload 29 if the other core has it dirty, 39 if clean).
- **Timers:** `rdtime` is too coarse for single-shot use (~200 cycles/tick); a counter thread on the second core works (24 vs 162 counts).
- Two hardware threads/cores are available (main plus one pthread; a second `pthread_create` returns EAGAIN), so cross-core attacks are thread-to-thread. Cross-process sharing is **UNDETERMINED** (cannot be tested here).

## Evidence

Jobs:
- **j1** `results/j1/gem5-o56low_C2_17978889339273/log.txt` (32 runs)
- **j2** `results/j2/gem5-o56low_C2_179788942424665/log.txt` (9 runs)
- **j3** `results/j3/gem5-o56low_C2_179788953116875/log.txt` (7 runs; different random seeds for the channel tests)

### Timer and hierarchy (j1 `timer`, `chase`, `evset`)

- Back-to-back `rdcycle` = 8 cycles (200/200); a 100k-iteration dependent loop = 100,028 cycles. `rdtime` advanced 502 ticks in 100,034 cycles.
- Random pointer chase (cycles/load): 3.0 to 48K, 7.4 at 64K, 17.0 from 96K to 1.5M, 30 at 2M, ~165 from 3M up.
- Eviction sets: reload goes 23 -> 37 at 4 congruent lines (stride >=16K) and 37 -> 189 at 16 lines (stride >=128K).

### Per-operation effect (j1 `op_*`; median cycles; n=352 per hit/op cell, 96 for already-evicted)

| op | reload after op, clean line | reload after op, dirty line | reload after op, evicted line | dirty data after op (32 lines) |
|---|---|---|---|---|
| nop (control) | 23 | 23 | 132 | kept |
| `cbo.flush` | **132** | **77** | 132 | kept |
| `cbo.inval` | **132** | **132** | 132 | **32/32 reverted to old value** |
| `cbo.clean` | 23 | 23 | 132 | kept |
| `cbo.zero` | 23 | 23 | 23 | zeroed (64 bytes) |
| `prefetch.r/w/i` | 23 | 23 | **23** | kept |
| `fence.i`, `fence.tso`, `pause` | 23 | 23 | 132 | kept |
| `msync`, `madvise` | 23 | 23 | 132-161 | kept; simulator logs "ignoring syscall" |

- Every run also contained its own no-op hit control (23) and a 16 MiB-traversal eviction control (132).
- Granularity: after `cbo.flush`/`cbo.inval` of line 0, lines -4..-1 and +1..+4 stay at 23; line 0 is 132. Address +61 flushes the same line.
- `.rodata`: 23 -> 132; `.text`: 23 -> 134.

### Write-back semantics (j2 `sem`, `x`; 64 lines each)

| sequence | new value | old value |
|---|---|---|
| store, inval | 0 | 64 |
| store, clean, inval | 64 | 0 |
| store, evict to L2, inval | 0 | 64 |
| other core stores, I flush | 64 | 0 |
| other core stores, I inval | 0 | 64 |
| other core stores, I clean + inval | 64 | 0 |

### Cross-core reload (j2 `x`; median of 64)

| state | cycles |
|---|---|
| flushed, other core idle | 132 |
| flushed, other core loaded | 39 |
| flushed, other core stored | 29 |
| other core's own reload: control / after my `clean` / after my L2 eviction | 23 / 23 / 23 |
| other core's own reload: after my `flush` / after my `inval` | 77 / 77 |

### Channel decode (j2, repeated in j3 with other seeds)

| channel | decode j2 | decode j3 | victim-idle control |
|---|---|---|---|
| F+R same-core | 100/100 | 100/100 | 0 hits |
| F+R cross-core | 100/100 | 100/100 | 0 hits |
| no-reset control (all 16 lines hit) | 0/100 | 0/100 | - |
| E+R, L1 eviction | 100/100 | 100/100 | 0 hits |
| E+R, L2 eviction, same-core | 100/100 | 99/100 | 0 / 4 false hits in 1600 |
| E+R, L2 eviction, cross-core | 16/100 | 16/100 | 0 hits |
| same, victim's private copy removed first | - | 100/100 | 0 hits |
| P+P L1 same-core (32 sets, two repeats) | 60/60, 60/60 | 60/60, 60/60 | 0-2/60 |
| P+P L2 same-core (16 sets) | 60/60 | 60/60 | 5-6/60 |
| P+P L2 cross-core | 19/60 | 17/60 | 1-2/60 |
| same, victim's private copy removed first | 60/60 | 60/60 | - |

- Blind L2 scan (j2 `scan`): with the victim line in a separate mapping, exactly one of 2048 sets signalled, in 3/3 repeats, and its page-offset bits matched the victim address.

### Maintenance-op timing (j3 `ff`, two seeds with the same medians; victim line vs other lines)

| op | same-core load | same-core store | cross-core load | cross-core store |
|---|---|---|---|---|
| `cbo.flush` | 56 / 56 | **61 / 56** | 58 / 58 | **63 / 58** |
| `cbo.clean` | 58 / 58 | 57 / 58 | 58 / 58 | **63 / 58** |
| `cbo.inval` | 58 / 58 | 58 / 58 | 58 / 58 | **30 / 56** |

### Instruction side (j2 `ic`; median of 32)

Call latency: hot 13; after flush 133; after inval 133; after clean 13; after `fence.i` 13; flushed then `prefetch.i` 16.

## Method and caveats

- Each operation ran in its own simulation, because a trap ends the program. "Executing" is printed first, so the aborting instruction is identified; the simulator's message names the encoding.
- Timed loads are bracketed by `rdcycle` and fences. The TLB entry is warmed through another line of the same page, and probe order is shuffled.
- A slow reload after `cbo.flush` is not a TLB or prefetcher artefact: the nop control stays at 23, neighbouring lines stay at 23, and the flushed value matches an independently evicted line (132).
- **77-cycle reload.** It occurs after a dirty write-back, persists for 100,000 loop iterations, survives most cases of 8-16 further dirty flushes, and is gone after 128. This fits recently written lines being served from a write buffer near memory, but that mechanism is an inference. It also affects clean flushes of lines written back shortly before.
- `inval` discarding data was checked against `clean`+`inval`, so it is not an artefact of a lost store.
- The simulator is nearly noise-free. The 5-cycle Flush+Flush difference is reliable here but would be fragile with real noise. Absolute op times also move by a few cycles with surrounding code, so only same-code comparisons are used for that conclusion.
- The cross-core Prime+Probe and Evict+Reload limitation (victim keeps its L1 copy) was shown directly: the other core's reload stays at 23 after I evict the line from L2.
- The victims were cooperative and synchronised with the attacker. Asynchronous victims were not tested.
- The effect of `prefetch.i` on the L1 instruction cache specifically (as opposed to a nearby level) is UNDETERMINED. `fence.i` showed no timing effect; whether it does anything else was not tested.
- Only `alpha` was tested, since the task names no target.
- 3 of 10 jobs used.
