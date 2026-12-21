# R10 - BTB insertion and update (target: alpha)

## Answer

**Insertion trigger**
- An entry is written when a *direct* branch is resolved **taken** and causes a front-end redirect, i.e. the BTB missed or gave the wrong target. One taken execution is enough: there is no "second sighting" filter.
  - Conditional branch: written at the execute-time mispredict.
  - `j`/`jal` (including `jal t0`): written at the early (decode-like) redirect.
- Not inserted:
  - not-taken conditional branches (a not-taken run also does not invalidate an existing entry);
  - returns, whether the RAS was right or wrong;
  - register-indirect jumps and calls (`jr`, `jalr`), even when mispredicted. They are predicted without occupying a BTB entry.
- A correctly predicted taken branch does **not** (re)write its entry at resolve or at commit: YES, tested. If a younger alias evicts its entry while it is in flight, the entry stays evicted.

**Insertion timing**
- Immediate and speculative, at resolution/redirect. Not at commit, and no deferred update buffer was observed.
- **Wrong-path** taken branches insert entries and evict correct-path ones, provided they resolve before the squash.
- A new entry is usable by the next dynamic instance of the same branch, 2 instructions later in a tight loop. A delay shorter than that loop turnaround (a few cycles) is UNDETERMINED.

**Target update**
- The stored target is overwritten after **one** wrong-target redirect (no hysteresis).

**Placement (address bits)**
- Index = **PC[8:1]**, plain bits with no XOR/hash found: 256 sets, 2-byte granularity.
- Behaves as **direct-mapped**: a new entry always replaces the one occupant. There is no way choice, so no way-select bits.
- Tag = **PC[24:9]** (16 bits), full compare with no folding seen.
- PC bits 25 and up are ignored (tested singly to bit 45). Branches equal in PC[24:1] share one entry and overwrite each other's target.
- PC used is the branch's own start address.

**UNDETERMINED**
- Whether a correct prediction silently rewrites an identical entry that is still present (not observable).
- Whether extra ways exist that are never used.

## Evidence

All latencies are `rdcycle` cycles. Runs are deterministic. "P" is a trained, taken `beq`; "Q" is the potential evictor.

**1. Calibration** (`results/cal/gem5-o56low_R10_17978883723722`)
- Trained taken `beq` = 12, BTB miss/mispredict = 17, not-taken = 13. In this site a `j` miss is hidden (12 either way).
- N taken `beq`s at stride 2^s, visited cyclically:

| stride | largest tested N with all hits | behaviour above it |
|---|---|---|
| 64 B | 8 | N=9: 2 miss; N>=16: all miss |
| 128 B | 4 | N=5: 2 miss; N>=8: all miss |
| 256 B | 2 | N=3: 2 miss; N>=4: all miss |
| 512 B to 1 MB, every power of two | 1 | N=2: both miss every time |

  This is a 512-byte index span with one entry per set. The same strides with NOPs instead of branches stay at 13-13.7.

**2. What inserts** (`results/idx/gem5-o56low_R10_179788864711649`, run `evict`; 8 line positions x 12 repeats, P restored between repeats)

| Q, executed once at P's index | Q latency | P afterwards | Q at another index |
|---|---|---|---|
| beq taken | 17 | **17 (evicted), 96/96** | 12 |
| beq not taken | 13 | 12 | 12 |
| j, jal t0 | 12 | **17, 96/96 each** | 12 |
| jr a3; jalr t1/ra/t0, a3 | 17 first, then 12 | 12 | 12 |
| jr a3, target changing (repeated mispredicts) | mostly 17 or 21 | 12 | 12 |
| ret, RAS right / wrong | - | 12 | 12 |
| nop | 13 | 12 | 12 |

**3. Wrong path** (`results/ins/gem5-o56low_R10_17978885474786`, run `wrongpath`)

Q sits only on the wrong path of an older branch M that waits on 12 chained divides. P is then probed at 6 positions:

| Q on wrong path | P after | Q in other set |
|---|---|---|
| beq taken, operands ready | **17, 6/6** | 12 |
| j | **17, 6/6** | 12 |
| beq whose condition is unresolved until the squash | 12 | 12 |
| beq not taken / jr / nop | 12 | 12 |

- Delaying M by n chained `addi`: wrong-path `beq` inserts for every n>=1 but not n=0, where it resolves together with M. Wrong-path `j` inserts even at n=0. So insertion happens at resolve (beq) or earlier (j).

**4. Correct predictions do not rewrite** (`results/tag/gem5-o56low_R10_179788875215903`, run `unresolved`)
- P is correctly predicted but its condition waits on 0/4/8/12 divides. Younger Q evicts it meanwhile, then P resolves and commits. Next probe of P:
  - Q = aliasing j or beq: **21 (miss)** in all cases.
  - Q = nop, or j/beq in another set: 13 (hit).
- This covers 3 line positions x 4 delays x 8 recorded repeats. The fourth position (set0) is excluded: its nop control also missed (18), i.e. harness interference.
- An independent version with Q on the wrong path (`INFLIGHT`, `ins` job) gave the same result, 6/6.

**5. Reuse delay** (`idx` job, run `reuse`)
- Loop `X: beq ->T; d nops; addi; bnez X`, with X's entry evicted first.

| iterations | extra cycles against entry kept, d=0..8 |
|---|---|
| 1 | 8 |
| 2 | 7-8 |
| 3 | 6-9 |
| 4 | 7-10 |

- The cost is that of one miss for any iteration count, even at d=0, so the second instance already hits.

**6. Target update** (`idx` job, run `retarget`)
- The branch at a fixed PC is rewritten A->B->A...; first five executions after each change are `29 27 27 27 27` for both beq and j. Rewriting the same target gives 27 throughout. One position with harness interference (set1) differs and is excluded.

**7. Index and tag bits** (`results/tag2/gem5-o56low_R10_179788879830267`)

A front-end-exposed P separates three cases: 27 = hit, 29 = entry hit but target overwritten, 35 = entry gone.

| Q address relative to P | n (3 bases x 150) | P after Q=nop | P after Q=taken beq |
|---|---|---|---|
| PC[8:1] differs, random high bits | 450 | 27 | **27, 450/450** |
| PC[8:1] same, PC[24:9] differs | 450 | 27 | **35, 450/450** |
| PC[24:1] same, only PC[36:25] differ | 450 | 27 | **29, 450/450** |

- Single-bit flips (2 bases): bits 9-24 each give 35; bits 25-45 each give 29. The change is exactly between 24 and 25.
- All 256 values of PC[8:1] were scanned with each of bits 9-12 flipped, in 4 different orders (`tag` job, run `lowidx`). Only the value equal to P's evicts P, 16/16 scans. Bit 1 is therefore a real index bit, and bits 9-12 are not folded into the index.
- The `idx` job repeated the 256-value scan for each of bits 9-62 at 3 bases. Bits 9-24 conflict at P's own index; bits 25+ never displace P.

## Method and caveats

- **Jobs used: 5 of 10.** Code was generated at run time in mapped memory so branch addresses were exact. Each probe pre-warmed its I-cache line through a `ret` in the same line, and controls used a NOP or a branch in another set.
- **Artefact found and resolved.** In the `ins` job, `jr` seemed to evict P. Rerunning the same program with the earlier `j`/`jal` evictors replaced by NOPs removed the effect (6/6 to 0/6; `tag` job, runs `job2_repro` and `job2_noj`). The likely cause is wrong-path fetch into a stale `j` site, which itself inserts an entry. The `idx` job, 8 positions with repeated mispredicts, also shows no `jr` insertion.
- **Harness interference.** The harness's own branches occupy a few sets. Those positions are visible in the NOP controls and were excluded. The first `idx` index scan also showed isolated extra hits (value 0x6e, bits 9-11, and 0x14/0x15 once); they disappeared in the reordered rescans, so they are treated as sequence artefacts.
- **Superseded or failed runs.** `tagbits` (`tag` job) and `single1` (`tag2` job) crashed. For `single1` the cause is my program remapping its own code page; the `tagbits` crash was not diagnosed. `tagrandom` (`tag` job) lacked a NOP control and was replaced by `tag2`. None of these is used as evidence.
- **Inference limits.**
  - "Decode-like" for `j` is inferred from its small redirect cost (2 cycles against 8) and from insertion at n=0. The stage name itself was not observed.
  - The claim that correct predictions do not rewrite relies on P being predicted correctly in the divide-delayed run; it was trained just before each trial, but that instance was not timed separately.
  - "Direct-mapped" means no two same-index branches ever coexisted.
  - Only `alpha` was measured.
