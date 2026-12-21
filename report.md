# R10: BTB insertion and update behaviour (gem5 O3 RISC-V, target `alpha`)

## Answer

- **Organisation (sets where entries go)**: 256 entries, **direct-mapped**. The entry is selected only by **PC[8:1]**, so the index granularity is 2 bytes. Each of the 256 halfword slots in a 512-byte window has its own entry. Address bits 9 to 44 never change the selected entry. There is only one place a branch can be written, so there is no way-selection or replacement choice: a new insertion always overwrites whatever is at index PC[8:1].
- **Tag**: PC[24:9] (16 bits). Branches that differ only in bits 9 to 24 conflict and miss. Branches that differ only in bits 25 and up (tested up to bit 44) **falsely hit** each other's entry and get the wrong target. The predicted target does not come from the fetch PC's upper bits, so the full target appears to be stored.
- **What gets inserted**: only **direct** control transfers (`jal`, `c.j`, `jal ra` calls, taken conditional branches), and only when they are **redirected/mispredicted**. On the first taken execution of a direct branch with a target other than fall-through, the BTB misses, so that execution is always a redirect and always inserts. Not inserted:
  - conditional branches that are never taken;
  - taken branches whose target equals the fall-through address (`jal x0,+4`, `beq x0,x0,+4`, `c.j +2`). This cannot be told apart from "taken is defined as target != fall-through".
  - returns (predicted by the RAS);
  - indirect `jalr` jumps, both predictable ones and ones whose target is random and mispredicted about 50% of the time.
- **When an entry is written**: **immediately, when the misprediction is detected**, not deferred to commit:
  - at the decode-stage redirect for direct jumps (miss costs about 3 cycles);
  - at the execute-stage redirect for conditional branches (miss costs about 8 cycles).

  A second instance of the same branch fetched only a few cycles later hits, even while the first instance is held uncommitted for 20 to 36+ cycles behind an older mul/div chain. Updates are also **speculative and never undone**: a `jal` that exists only on a wrong path (behind a mispredicted return) is decoded, inserted, and evicts a correct-path branch. A wrong-path conditional that executes before the squash also inserts.
- **Entry update on a target mismatch**: a hit with the wrong target (a false hit at bit 25 or above) rewrites the entry every time. Two such aliasing branches therefore both mispredict on every iteration.
- **Deferred update buffer**: none observed. If one exists, it is visible to fetch on the very next fetch, so it is indistinguishable from an immediate update. I found no limit on the update rate: 16 back-to-back mispredicted branches were all present on the next pass.
- **UNDETERMINED**:
  - Whether taken-to-fall-through branches are excluded because they don't redirect, or because the core treats them as not taken.
  - Tag behaviour of indirect branches (they never occupy the BTB).
  - Address bits above 44.

## Evidence

All figures are cycles measured with `rdcycle`. `rdcycle` is cycle-accurate: 200k dependent adds take 200,469 cycles (`results/j2/*/log.txt`, run `cal`). Each figure is the median of 5 repetitions after warm-up. min and max are within 0.02 cycles unless stated. The code is generated at runtime into an RWX `mmap` region aligned to 4 MB, plus `MAP_FIXED` regions for the far-address tests. "ALIAS" means the partner branch has the same PC[8:1] but a different tag. "ctrl" is the same layout with the partner moved by 256 or 300 bytes, i.e. a different index.

### 1. Capacity: entries are indexed by bytes, not by branch count (j2, `results/j2/gem5_R10_179787804631665`)
Cycles per taken branch for a chain of N jumps at stride S. Penalty-free throughput is 1.0. The extra 1 to 2 conflicts come from the loop stub.

| layout | N fits (1.00 c/br) | first degradation | fully missing |
|---|---|---|---|
| `c.j` S=4 | ≤96 | 128: 1.04 | ≥256: 3.44 |
| `jal` S=8 | ≤48 | 64: 1.08 | ≥128: 3.51 |
| `jal` S=16 | ≤32 | 48: 2.47 | 64: 3.22 |
| `jal` S=64 | ≤8 | 12: 2.85 | 16: 3.83 |
| `beq` S=8 (cond.) | ≤48 | 64: 1.17 | ≥128: 8.96 |
| n=2 at stride S | S ≤256: 1.00 | S=512..524288: 3.00 | |

N×S ≤ 512 B always fits and 1 KB never does. That points to a 512-byte direct-mapped index window.

256-entry check (j5, `full`): 256 `c.j` packed on every halfword of 512 B took **262.07** cycles per iteration for 257 taken branches. That is 1 cycle each plus 2 stub conflicts. The same 256 at 4-byte stride (1 KB span) took **885.05**, and 192 at 4-byte stride took 511.06.

### 2. Index bits: pair test (j3, `idx`; repeated twice, identical)
Two jumps X and X+off. Single-jump control: 2.01 cycles per iteration.

| off | cyc/it | conflict? |
|---|---|---|
| 512, 1024, 4096, 65536 (C and J kinds) | **9.01** | yes |
| 512+D, D ∈ {2,4,8,16,32,64,128,256} (C and J) | 3.00–3.01 | no |
| 4096+D, 1024+2, 1536+2, 65536+{2,8,256} | 3.00–3.01 | no |
| near controls (D only) | 3.00 | no |

Conclusion: bits 1 to 8 are index bits, and bits 9, 10, 12 and 16 are not part of the index.

### 3. Tag bits (j3 `tag`, j4 `far`)
- Same-target calls (`jal ra,F` at X and at X+2^k, same F, j3) for k=9..19: ALIAS **12.01** against non-alias 7.00. A different-target alias gave 13.01. If the bit were not in the tag, the two calls would share the entry with the correct target, and the time would be 7. So bits 9 to 19 are tag bits. For k ≥ 20 the test needed indirect calls, which never touch the BTB (all 7.00), so it says nothing there.
- Far direct-branch alias (j4): two branches at X and X+2^k, connected by indirect hops.

| kind | single | non-alias (+256) | ALIAS k=9..24 | ALIAS k=25..44 |
|---|---|---|---|---|
| `jal` | 3.005 | 5.00 | 11.01 | 11.01 |
| `beq x0,x0` | 3.004 | 5.00 | **20.01** (tag miss → fall-through, fixed at execute) | **11.01** (false hit, wrong target, fixed at decode) |

So bits 9 to 24 are tagged and bits 25 to 44 are ignored. The tag is PC[24:9]. A false hit still mispredicts: both branches pay on every iteration, so the stored target is overwritten on each target mismatch.

### 4. Which branch types insert (j3 `ins`, j4 `insind`)
Here X is a normal `jal` executed every iteration, and Y is the tested instruction. If Y inserts, it evicts X and X then misses.

| Y type | Y aliasing X (512) | Y non-alias (704) | Y alias (2560) | inserts? |
|---|---|---|---|---|
| none (control) | 5.01 | 5.01 | 5.01 | – |
| `jal x0,+16` (normal taken) | **11.01** | 5.00 | **11.01** | yes |
| `jal ra,F` (call) | **13.01** | 7.00 | **13.01** | yes |
| `jal x0,+4` (taken to fall-through) | 4.01 | 4.01 | 4.01 | no |
| `beq x0,x0,+4` | 4.01 | 4.01 | 4.01 | no |
| `c.j +2` | 5.01 | 5.01 | 5.01 | no |
| `bne x0,x0` (never taken) | 4.01 | 4.01 | 4.01 | no |
| `jalr` constant target | 5.00 | 5.00 | 5.00 | no |
| `ret` (RAS) | 5.00 | 5.00 | 5.00 | no |
| `jalr`, random target from xorshift (mispredicts) | 13.69 | 13.69 | – | no |
| `jalr`, same code, constant target | 6.01 | 6.01 | – | no |

### 5. Update timing: written at resolution, not at commit (j6 `u4`, j7 `u5`/`u6`)
Branch b is executed twice in quick succession, via two calls to a function that starts with b (no conditional branches in the loop except the stub's). Then E, which aliases b, runs once. An older, non-loop-carried multiply or divide chain keeps B1 from committing. If the write waited for commit, B2 would miss as well.

| test | blocker before B1 | ALIAS − ctrl |
|---|---|---|
| u4, b=`jal`, g=0/16 nops between calls, P=0/128 | m = 0,1,2,3,4,5,6,8,10 muls (3 cyc each; j7 measured mul=3.05, div=19.99) | **6.00** in every case (= B1 miss + E miss, 3 each) |
| u4, b=`beq x0,x0` | same | **11.00** in every case (= B1 8 + E 3) |
| u4 m=12 | 36-cycle chain | 5.5 (J), 10.5 (B); the loop starts to become backend-bound |
| u5, b=J / B | 1 div (20 cyc) | 6.00 / 11.00 (ctrl 27.01) |
| u5 | 2 and 3 divs | J 3.5 / 2.5, B 8.5 / 5.0. The loop is now div-bound (ctrl 29.5 / 39.5), so front-end misses are hidden |
| u6: B2's operand depends on the div result (it resolves late), B1's does not | 0 / 1 / 2 divs | dep: 11.00 / 11.00 / 8.0; nodep: 11.00 / 11.00 / 8.5 |

In u6, if B2 had missed, it would have been predicted fall-through and squashed only after the div finished, so dep would cost more than nodep. They are equal. Combined with the u4/u5 results, B2 hits while B1 is resolved but not yet committed.

Rate check (j4 `twice`): a chain of K branches is run twice, then an aliasing chain is run twice.
- Conditional kind: ALIAS − ctrl = **16, 32, 64, 128, 256** for K = 1, 2, 4, 8, 16. That is exactly 2K misses × 8 cycles: only the first pass of each chain misses.
- `jal` kind: 10, 18, 28, 47, 86, well below the 4K×3 that would mean second passes also miss.

### 6. Speculative (wrong-path) insertion (j6 `wp`, j8 `wp3`)
The return address is moved forward by 8 inside the callee, so the RAS-predicted return goes to the wrong path every time. A `jal` W sits only on that wrong path, aliasing X.

| config | ALIAS | ctrl |
|---|---|---|
| j6: no W | 15.01 | 15.01 |
| j6: W=`jal` on wrong path | **18.01** | 14.01 |
| j6: W=`jal` on correct path | 13.01 | 7.01 |
| j8 m=0 (fast ret), W=`jal` at wrong-path slot 1 / 2 | **18.01 / 18.01** | 14.01 / 15.01 |
| j8 m=0, W=`beq x0,x0` (resolves after the squash) | 15.01 | 15.01 |
| j8 m=2 (ret delayed about 6 cyc), W=`beq` slot 1 / 2 | **25.01 / 25.01** | 22.01 / 22.01 |
| j8 m=2, W=`jal` slot 1 / 2 | 22.01 / 22.01 | 21.01 / 22.01 |
| j8 m=6, W=`jal` slot 2 | 37.01 | 34.01 |
| j8 m=6, W=`jal` slot 1 / W=`beq` | 34.01 | 34.01 |

On a short wrong path, a `jal` decoded only there evicts X every time. That means insertion happens at the decode redirect and is not undone when the path is squashed. A wrong-path conditional inserts once it gets to execute (m=2).

With longer wrong paths the results are mixed. That is expected: the wrong path loops back through X, and the wrong-path X re-inserts itself before the squash.

## Method and caveats

- **Harness**: one static binary (`exp/j*/b2.c`, `exp/j2/btb.c`) writes RISC-V machine code into RWX memory, runs `fence.i`, and times loops with `rdcycle`. Encoders were checked locally against GNU `as` output. The simulator is deterministic: repeated configs reproduce to within 0.01 cycles.
- **Controls**: every alias measurement has a ctrl that differs only in the partner's index. Single-branch and no-branch baselines are also included.
- **Alternative explanations ruled out**:
  - I-cache: capacity limits scale with bytes, not branches. The real I-cache effects show up only at ≥32 KB footprints.
  - Associativity: two branches with the same index always conflict.
  - A hashed index: bits 9 to 44 never separate two branches.
  - Commit-time update: blockers of up to 36 cycles change nothing.
  - Indirect and return entries: no eviction even when they mispredict.
- **Discarded experiments** (j3 `upd`, j4 `upd2`/`updD`, j5 `u3`): these closed the "execute twice" loop with an alternating conditional branch. Their **controls** jumped between 14 and 27 cycles with layout and timing, i.e. that loop branch's own direction prediction depended on timing. One of them (updD "dep", delta 18) appeared to suggest a deferred update. The cleaner u4/u5/u6 design, which has no timing-sensitive conditionals, contradicts it in every configuration, so I attribute updD to that confound. I did not fully explain it.
- **Remaining uncertainty**:
  - Taken-to-fall-through branches: either "only redirects insert" or "these are classified as not taken". The two cannot be separated.
  - Wrong-path results with long wrong paths depend on which aliasing branch decodes last, so only the short-path cases are used as evidence.
  - Miss penalties: about 3 cycles for a direct jump (decode redirect) and about 8 for a conditional branch (execute redirect). These are context-dependent and should be read only as approximate.
- **Jobs**: 8 of 10. j1 failed because `__builtin___clear_cache` issues the unimplemented syscall 259, so `fence.i` was used from then on. Results are in `results/j2` … `results/j8`.
