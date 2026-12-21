# R5: direction-predictor state decay (target alpha)

## Answer

- **Decays with time alone: NO**, for every idle time tested, up to 1.02e9 cycles with no conditional branch executed (longer is untested). Trained taken and trained not-taken branches were still predicted correctly on their first execution after the gap (0 mispredictions). There was no hidden partial decay either: at all gap lengths a strong state still took exactly 2 opposite outcomes to flip. Weak states were also unchanged after 12.8M idle cycles.
- **Effect of interfering branches: only branches that alias to the same predictor entry matter, and they overwrite the state by ordinary counter training. It is not a gradual or global decay.**
  - Aliasing means the branch PCs are equal modulo 1024 bytes. Distances 2^10 to 2^21 all interfere. Distances 128, 256 and 512 bytes, and 2, 4 or 32 bytes off an aliasing distance, do not disturb direction.
  - Dose for a strongly trained branch: 1 opposite aliasing execution gives no misprediction (state weakened), 2 give 1 misprediction, and 3 or more give 2 mispredictions before recovery (saturated). This matches a 2-bit saturating counter per entry.
  - Same-direction aliasing does not hurt direction. Non-aliasing branches have no effect on direction.
  - In bulk, 4-byte-spaced not-taken branches destroyed 10%, 20%, 50% and 100% of trained-taken branches with 32, 64, 128 and 256 branches. Equal-size NOP code destroyed 0%.
  - Aliasing indirect jumps and returns also train the entry towards taken: 2 or more make a strongly not-taken branch mispredict.
  - Damage from interference is itself persistent: it neither heals nor grows over 12.8M idle cycles.
- **Separate BTB effect (not direction loss):** a *taken* branch or direct jump at a BTB-conflicting PC (equal modulo 512 bytes) evicts the victim's target. A trained-taken branch then pays one slow execution although its direction counter is intact.
- Inferred structure: behaves as a PC-indexed table of 2-bit counters, 256 entries at 4-byte granularity, with no global- or local-history benefit seen.

## Evidence

Readout: cycles from `rdcycle` to `rdcycle` around `div; div; branch`. Values are nearly noise-free: correct = 52, taken but predicted not-taken = 56-57, not-taken but predicted taken = 60-61.

### Time alone
`results/main3/gem5-o56low_R5_179788888415807`, runs `t*`, `divline*`, `nopline*`. 16 static branches with random directions, trained for 20 passes, then the gap, then a probe. "Same" probes the trained direction. "Opposite" probes the reverse direction and counts passes to flip; it is also the positive control for detecting mispredictions.

| Gap | Cycles | Probes (T+NT) per mode | Same: mispredicts | Opposite: mispredicts in passes 1 / 2 / 3 |
|---|---|---|---|---|
| none | 15 | 60+68 | 0 | all / all / 0 |
| div loop | 1,316 | 60+68 | 0 | all / all / 0 |
| div loop | 12,836 | 60+68 | 0 | all / all / 0 |
| div loop | 128,036 | 60+68 | 0 | all / all / 0 |
| div loop | 1,280,036 | 60+68 | 0 | all / all / 0 |
| div loop | 12,800,051 | 26+38 | 0 | all / all / 0 |
| div loop | 102,400,081 | 13+19 | 0 | all / all / 0 |
| div loop | 1,024,000,140 | 5+11 | 0 | all / all / 0 |
| straight-line div, no loop | 5,219,262 | 26+38 | 0 | all / all / 0 |
| straight-line nop, same code size | 663,894 | 26+38 | 0 | all / all / 0 |

Weak states (run `weak`, 3 repeats): after `T*8,N*1` or `N*8,T*1`, each followed by a T or an N probe, the correct/mispredict sequence was the same for no gap, a 12.8M-cycle div loop, 5.2M cycles of straight-line divs, and straight-line nops. Example: `T*8,N*1,gap,N,N,N` always gives mispredict, mispredict, correct.

### Interference dose
`results/settle4/gem5-o56low_R5_17978896207867`, 4 repeats, identical. Probe is `T,T,T,T` after the interferer. A 12,800-cycle settling gap surrounds the interferers.

| Interferer executions | Victim strong T, interferer NT at +1024 | Same, at +1024+32 (control) | Victim strong NT, interferer T at +1024 | Same, control |
|---|---|---|---|---|
| 1 | 52 52 52 | 52 52 52 | 57 52 52 | 57 57 52 |
| 2 | 57 52 52 | 52 52 52 | 57 52 52 | 57 57 52 |
| 3 | 57 57 52 | 52 52 52 | 57 52 52 | 57 57 52 |
| 4, 8 | 57 57 52 | 52 52 52 | 57 52 52 | 57 57 52 |

In the third column a T probe of an undisturbed NT victim costs two slow runs. Aliasing T interferers cut that to one, so they moved the counter towards taken. From 2 executions on, the remaining slow run is explained by the BTB entry they evicted.

- Interferers at +512 bytes behaved like the control in this table.
- With 2 or 4 aliasing NT executions followed by 12.8M idle cycles, results were the same 1 and 2 mispredictions (run `long`).
- Non-conditional jumps at an aliasing PC, probing a strong NT victim with N:

| Jump type | 1 execution | 2 | 4 | Offset control |
|---|---|---|---|---|
| indirect `jr` | 0 mispredicts | 1 | 2 | 0 |
| `ret` | 0 | 1 (3 of 4 repeats) | 2 | 0 |
| direct `j` | 0 | 0 | 0 | 0 |

  Direct `j` instead caused one slow run on a strong T victim (BTB eviction).

### Alias distance
`results/seq2/gem5-o56low_R5_179788875416328`, 8 interferer executions, 2 repeats. The 2- and 4-byte offsets are from `main3`, run `gran`.

| Distance from victim PC | NT interferer on T victim | T interferer on T victim |
|---|---|---|
| 128, 256 | none | none |
| 512 | none | 1 slow run (BTB only) |
| 2^10 ... 2^21 | 2 slow runs (direction flipped) | 1 slow run (BTB only) |
| 2^k+32, all k from 7 to 21 | none | none |
| aliasing distance +2 or +4 | none | not tested |

### Bulk interference
`main3`, runs `dense_*`: k never-taken branches 4 bytes apart, executed 6 times, versus NOPs. 90 trained-taken probes.

| k | T mispredicts, branches | T mispredicts, NOPs |
|---|---|---|
| 32 | 9/90 | 0/90 |
| 64 | 18/90 | 0/90 |
| 128 | 45/90 | 0/90 |
| 256 | 90/90 | 0/90 |
| 1024 | 90/90 | 0/90 |

In the k=32 case, 5 of 70 NT probes also mispredicted, in both the branch and the NOP version. The likely cause is the block's own `jr` loop instruction aliasing one probe site; the `jr` test above confirms that mechanism, but I did not verify that specific address collision.

In 8-byte-spaced blocks of 32,768 not-taken branches, blocks at PC = 0 and 4 (mod 8) killed complementary subsets of the trained-taken branches: 35 and 19 of 54.

### No history component seen
- Strict T,N alternation: the T was still mispredicted after 60 executions. T,T,T,N: every N was mispredicted after 80 executions (`main3`, run `alt`).
- A repeating random 64-outcome pattern did not improve over 150 passes (`results/decay1/gem5-o56low_R5_179788863722669`, run `basepat`).

## Method and caveats

- Jobs: 5 submitted. `decay1` was exploratory, the first `seq2` job failed to build and gave no data, then `seq2`, `main3` and `settle4`.
- In `decay1` the 64-site timing runs are **not** used as evidence. Their 64-byte-spaced sites conflicted in the BTB/counter tables, so taken branches were slow even without a gap. Later runs use 16 staggered sites, checked to have zero mispredictions before the gap.
- The div-loop gap has no conditional branches but does exit and repeat through an indirect jump. The straight-line div gap (5.2M cycles) has no control flow until its return, and agrees. So the strictly branch-free result reaches 5.2M cycles; the 1e9 figure relies on the indirect-jump loop.
- A small flush loop of one constant branch ran before the probe block in the `t*` runs, identically in training and probing. The `divline`/`nopline` runs reduced it to a single not-taken branch, and the `weak` runs did not have it. Results agree.
- The 1.02e9-cycle point is one simulation per mode, 16 branches each. The simulator showed no timing noise between repeats.
- Predictions can be made before older branches have updated the counter. Without settling gaps, back-to-back interferer doses (`main3`, run `dose`) gave timing-dependent results for 2 and 3 executions. The settled `settle4` data resolves this and is what the answer uses.
- UNDETERMINED: idle times beyond about 1e9 cycles; effects of OS events such as context switches (absent in this environment); whether an unused history-based component exists (none was visible in these tests). Targets beta and gamma were not tested.
