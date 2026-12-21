# F1 — branch-prediction components (target `alpha`)

## Answer

- **Conditional-branch direction prediction: ENABLED, working.** It is dynamic: the same branch is predicted
  when always taken and when always not taken. It behaves like a per-branch counter with hysteresis. It did not learn
  any short repeating pattern tested (T/N alternation costs the same as random), so no working history-based direction
  prediction was seen. The exact algorithm is UNDETERMINED.
- **Direct-branch target prediction (BTB): ENABLED, working, but small.** Taken direct jumps cost about 1 cycle when they hit
  and about 3–4 when they miss. A taken conditional whose target is missing costs about 24 cycles, against 2.5 on a hit.
  Hits disappear once the jumps span more than about 512 bytes of code. This fits a direct-mapped table indexed by
  low PC bits. The entry count is UNDETERMINED (at least 64).
- **Indirect-branch target prediction: ENABLED, working, history-based.** One indirect jump cycling through 2, 4, 8 or 16
  targets is predicted perfectly, which a last-target (BTB-only) scheme cannot do. Random targets cost about 28 extra cycles.
- **Return-address prediction (RAS): ENABLED, working.** Effective depth is **8** nested calls; the 9th level starts
  mispredicting. Returns use the stack, not the indirect predictor.

## Evidence

Job 1 = `results/bp1/gem5-o56low_F1_179789057019063/log.txt`; job 2 = `results/bp2/gem5-o56low_F1_179789098130162/log.txt`.
Values are warm cycles per iteration unless stated. Each configuration had 5 timed repeats (3 for the job 1 chains) in each
of 2 separate simulations. The seed changes only the random data, so the fixed-pattern runs repeat identically
and their agreement shows determinism, not independent confirmation. Timer check (job 1): 100000 dependent adds = 100017 cycles.

### Conditional direction (job 1, `cond_*`)
"Slow" delays branch resolution with 6 chained multiplies. The control replaces the branch with `snez`.

| outcome pattern (same static branch) | slow | fast |
|---|---|---|
| always N | 3.01 | 1.01 |
| always T | 3.02 | 2.00 |
| random 50/50, fresh every repeat | 16.2–16.7 | 6.7–6.9 |
| alternating T/N | 16.01 | 7.01 |
| N,T,N repeating | 11.34 | 4.67 |
| 64 N then 64 T | 3.83 | 1.84 |
| 1/16 N, random | 4.8–5.0 | 2.6–2.8 |
| no-branch control, constant or random data | 3.01 | 1.01 |

- Always-T and always-N both match the no-branch control in the slow test, so neither a static predictor nor "no prediction" fits.
- Random data costs nothing without the branch, so the penalty (about 27 cycles per mispredict) is a branch effect.
- The 64-block pattern costs about 105 extra cycles per 128 iterations, about 4 mispredicts, or 2 per change of direction. That is hysteresis.
- Fixed random patterns of period 8, 16, 32 and 64 also stayed expensive: 6.3–23.2 (slow) over both seeds.
  The cheapest, 6.3, was a period-8 pattern with only one taken branch in eight.

### Direct targets / BTB
Chains of `j` at a fixed spacing, cycles per jump (job 2, `btb_*`):

| spacing | last fast N | first slow N |
|---|---|---|
| 8 B | 64 (1.03) | 96 (2.94), 128 (3.89) |
| 16 B | 32 (1.05) | 48 (2.89), 64 (3.78) |
| 32 B | 16 (1.09) | 32 (3.57) |
| 64 B | 8 (1.17) | 16 (3.08) |

The limit follows code span (512 B at every spacing), not jump count. At 8 B and N=96, a direct-mapped table
leaves 32 of 96 jumps conflict-free, predicting 1 + 2.9 x 2/3 = 2.9; measured 2.94.

Same-code control (job 1, `cond_chain`, 32 B blocks, slow-resolving branches; only a register value differs):

| N | all not taken | all taken |
|---|---|---|
| 16 | 2.50 | 2.51 |
| 64 | 2.50 | 24.02 |
| 1024 | 2.54 | 24.00 |

`nop` chains of the same footprint stay at 0.34 cycles/block from N=64 to N=2048, so the N=64–128 step is not an instruction-cache effect.

### Indirect targets (job 1, `ind_*`)

| target sequence of one `jr` | cycles |
|---|---|
| constant | 4.01 |
| period 2 / 4 / 8 / 16 (all distinct) | 4.01–4.02 |
| random sequence of period 8 | 4.01–4.03 |
| random sequence of period 16 | 4.02 (seed 1), 7.68 (seed 2) |
| random sequence of period 32 | 9.55 (seed 1), 7.73 (seed 2) |
| random over 2 / 4 / 16 targets | 18.3–18.7 / 25.3–26.0 / 31.9–32.1 |
| direct-jump control, constant or random data | 4.01 |

### Returns
**Deliberately wrong return address** (job 1 `ras_*`; the callee always returns to one fixed address that is not the call site):
`ret` 32.01, `jr t4` without call/return hints 6.01. With a matching address both cost 6.01. An indirect predictor would learn
the fixed target, so the `ret` penalty shows that returns follow the pushed call address.

**Random call site, with L random indirect jumps inside the callee to erase useful history** (job 2, `scrub_*`, seed 1):

| L | `ret` | `jr t4`, no hints | difference |
|---|---|---|---|
| 0 | 18.4 | 18.6 | 0.2 |
| 1 | 34.9 | 59.0 | 24 |
| 2 | 52.0 | 73.6 | 22 |
| 4 | 87.5 | 110.6 | 23 |
| 6 | 122.8 | 145.8 | 23 |

At L=0 the indirect predictor can infer the return from the call path. Once that history is erased, only `ret` stays predicted.

**Nested distinct functions, no conditional branches in the nest** (job 2, `nest_*`, cycles per whole nest):

| depth | 4 | 7 | 8 | 9 | 10 | 12 | 16 |
|---|---|---|---|---|---|---|---|
| `ret` | 13.2 | 23.3 | 25.3 | 63.3 | 93.3 | 155.3 | 279.3 |
| `jr t4` control | 13.3 | 23.3 | 25.3 | 29.3 | 31.3 | 37.4 | 50.4 |

Beyond 8, each extra level adds about 31 cycles for `ret`; the identical nest without hints has no such step.

## Method and caveats

- Assembly kernels timed with `rdcycle` between fences. Sources: `exp/bp1`, `exp/bp2` (`gen.py` generates the assembly).
  Only target `alpha` was tested, since the task names none.
- Ruled out: data-pattern effects (no-branch and direct-jump controls), instruction-cache effects (`nop` and not-taken chains),
  BTB-only indirect prediction (periodic targets), and indirect prediction standing in for a RAS (mismatch, scrub and depth tests).
- The direction result rests on behaviour, not structure. A history-based design that is misconfigured or fails on these patterns
  would look the same as a simple counter predictor.
- BTB organisation is inferred from regular strides only. Tag width and associativity were not tested separately.
- Randomly directed recursion (job 1, `rec_*`) was dominated by conditional mispredicts and is not used for the RAS conclusion.
- In the mismatch test, random dispatch cost no more than constant dispatch (both about 32 cycles). I did not establish why.
  A possible cause is that wrong-path execution trains the indirect predictor. The conclusion uses the constant-dispatch case.
- Penalty sizes depend on how late the kernel makes each branch resolve, so they are not a fixed pipeline constant.
