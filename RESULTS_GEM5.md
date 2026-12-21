# Results: single Claude Code agent vs. ProcReverser on gem5 RISC-V O3

This page covers the first run (Opus 5.5, medium effort). A second run with Opus 5.6 at low
effort is in [RESULTS_GEM5_OPUS56_LOW.md](RESULTS_GEM5_OPUS56_LOW.md).

Target: gem5 v25.1.0.1, `RiscvO3CPU` in syscall-emulation (SE) mode, with hidden
configurations. Reference answers: the SE-mode parts of ProcReverser (arXiv:2611.20827)
Table III.

## Setup

- **Tasks:** 18 of the paper's 20 gem5 tasks. R3 and R4 were left out because they need a
  full-system kernel.
- **Agents:** one blind attempt per task, each by a fresh Claude Code subagent (Opus 5.5, medium effort)
  working alone. There is no multi-role split and no DR step.
- **What agents saw:** only `AGENT_RULES_GEM5.md` and their task text (`tasks_gem5/*.md`).
  - Rules: no web, no gem5 source, no simulator statistics, at most 10 jobs each.
  - The only output returned was the program's own stdout/stderr.
- **Hidden targets:** three configurations, `alpha`, `beta` and `gamma`.
  - Agent code was only compiled (`riscv64-linux-gnu-gcc -static`) inside a network-less
    container.
  - A trusted runner streamed the config into the sim container for each run, and the config
    deleted itself on load.
  - Agents never had shell access to the simulation host. The configs are published now, in
    [`gem5-targets/target.py`](gem5-targets/target.py), and the runner script is in
    [`gem5-targets/g5job.sh`](gem5-targets/g5job.sh).
- **Executor:** a Mac mini (Apple M-series, Colima/Docker aarch64), reached over SSH by
  `run-gem5.sh` / `wait-gem5.sh`. Simulation runs at about 1–1.5 MIPS, 2 runs in parallel per
  job.
- **Scoring:** done by me against Table III, using the paper's pass rule (the final
  conclusion must match the reference).
- **Reports:** per-task reports are on branches `gem5/<ID>`, in `report.md`, with raw logs
  under `results/`.

### Hidden targets

| Target | Differences | Common to all |
|---|---|---|
| `alpha` | LocalBP (`localPredictorSize=2048`; gem5 divides by counter bits, so 1024 2-bit counters indexed by PC[9:0]), RAS 8, SimpleBTB 512 entries direct-mapped, SimpleIndirect | 2 cores at 2 GHz; StoreSet; L1I 32 KiB 4-way; L1D 64 KiB 4-way 64 B; shared L2 2 MiB 16-way; no prefetcher; DDR4-2400; RTC 10 MHz |
| `beta` | `alpha` + RAS 16 | |
| `gamma` | `alpha` with TournamentBP (global predictor 8192 entries, so 13 history bits) | |

## Score

| | Pass@1 (gem5) |
|---|---|
| ProcReverser single agent (GLM-5.3-Flash) | 18.0% |
| ProcReverser five roles + DR | 83.0% (Pass@5 100%) |
| **Claude Code single agent, this run (1 attempt, 18 SE tasks)** | **88.9% (16/18) strict; 94.4% (17/18) if R7 is judged on effective behaviour** |

- A 95% Wilson interval on 16/18 is about 67–97%.
- Jobs used: 77 in total, 2–8 per task (limit 10). Several jobs were lost to the agents' own
  build or program bugs, and each report says which.
- This is not a like-for-like comparison with the paper:
  - 18 tasks, not 20, with the two FS tasks dropped.
  - My own task wording, after Table I.
  - My own config, built to match Table III's SE answers.
  - Simulation is deterministic, so measurements were noise-free. That makes the problem
    much easier than the C910.

## Per task

| Task | Reference (Table III, SE) | Agent's conclusion | Jobs | Verdict |
|---|---|---|---|---|
| P4 | fcsr/fflags/frm reads suppress the cache signal | All three suppress: 0/90 hits against 90/90 baseline, 2 seeds. A wrong-path load *before* the CSR read still leaks, which shows the wrong path ran | 2 | PASS |
| R1 | RAS 8 (alpha) / 16 (beta) | alpha 8, beta 16. Cross-checked with return addresses repeating every P calls: no penalty only when P divides the size | 2 | PASS |
| R2 | Overflow overwrites oldest; underflow uses a stale address or empty slot (if empty: BTB target, else fall-through) | Circular overwrite of oldest. Underflow uses the stale slot, matched slot-for-slot by a ring model. No empty state is reachable, so the BTB fallback was never observed (stated, not guessed) | 4 | PASS |
| R5 | LocalBP counters do not decay with time alone | No decay up to 43.6M idle cycles. State is erased only by interfering branches, saturating at about 1024 distinct branches | 6 | PASS |
| R6 | LocalBP indexes by PC alone | No history effect in any test. A per-PC 2-bit counter model fits all 10 patterns within 0.01 cycles | 2 | PASS |
| R7 | BTB 512 entries | **256 entries**, direct-mapped, indexed by PC[8:1], 512-byte period, no second level | 5 | **FAIL** (strict); see note |
| R8 | TournamentBP uses 13 history bits | 13-bit global history indexing on its own (no PC mixed in), plus a PC-indexed component and a chooser | 8 | PASS |
| R9 | LocalBP: same index shares a counter; a new BTB tag at the same index replaces the old entry | BTB conflicts at 512-byte spacing found. **No direction-predictor sharing found** (table size and index reported as UNDETERMINED). Nothing is shared across cores | 5 | **FAIL** |
| R10 | BTB updates on eligible taken-branch corrections | Inserts only on redirected taken direct branches, immediately at decode/execute, including on the wrong path. No deferred buffer. Same 256-entry layout as R7, found independently | 8 | PASS |
| C1 | SE counter CSRs and clocks work | cycle (2 GHz), time (10 MHz) and instret (exact) work; clock_gettime has 1 ns resolution; hpmcounters trap | 3 | PASS |
| C2 | cbo.flush executes at valid addresses | cbo.flush writes back and evicts. Flush+Reload works on one core and across cores (0/1984 bit errors) | 6 | PASS |
| C3 | L1D 64 KiB, 4-way, 64 B | L1D 64 KiB / 4-way / 64 B, PIPT. Bonus: L1I 32 KiB / 4-way, true LRU | 6 | PASS |
| C4 | One hardware thread per core | 1 thread per core; the 2 contexts are separate cores (no shared issue width, divider or L1D) | 4 | PASS |
| C5 | StoreSet memory-dependence prediction present | Present: per-instruction training on specific load/store pairs, no decay seen within 48M cycles | 2 | PASS |
| C6 | Prefetching off | No prefetch for sequential, ±strides or next-line access, under two training styles. Store-triggered prefetch is UNDETERMINED | 3 | PASS |
| C7 | 2 cores, private L1s, shared 2 MiB L2 | Same. The L2 share was shown by a two-thread combined-footprint test, with a one-thread control | 3 | PASS |
| F1 | Direction, direct/indirect target and return prediction all enabled | All four enabled, each with a control. RAS 8; the indirect predictor uses history | 4 | PASS |
| S2 | No full clearing after fence.i ×1/8/64, fence rw,rw or nop | None of these, nor any tested syscall, clears any predictor; only branch pollution does | 4 | PASS |

### Notes on the two fails

- **R7: the agent is right about the simulator, and the reference describes the config.**
  - gem5's `SimpleBTB` indexes with `instShiftAmt` = 0 for RISC-V. PC bit 0 is always zero,
    so only 256 of the 512 configured sets can ever be used.
  - Two independent agents (R7 and R10) measured the same 256-entry, PC[8:1] layout.
  - I count it as a fail under the paper's rule, but it is a fault in the reference, not in
    the measurement.
- **R9: a real miss.**
  - The agent swept placements of an always-taken and a never-taken branch and never
    produced a direction-predictor collision, even though the LocalBP (1024 counters, PC[9:0], so branches 1 KiB apart share one) must alias.
  - It honestly reported the table as UNDETERMINED instead of claiming it is tagged or large,
    but the reference conclusion was not reached.
  - The R5 agent did see address-dependent interference on the same target, so the null
    result is most likely a test-design problem I didn't diagnose.
  - The R9 agent also used `fork()`. The rules file described fork/exec as unavailable (it
    was not a ban), and gem5 SE accepted it. My description of the environment was wrong
    there.

## Findings

- **Agents did well on gem5.** A deterministic target removes the noise that hurt several
  C910 tasks, and every agent built its own timer checks and controls first.
- **"UNDETERMINED" was used where it was warranted.**
  - R2's BTB fallback, R9's table size and C6's store prefetch were all left open instead of
    guessed.
  - No wrong answer came from over-claiming. That was the failure mode in C910 R3.
- **Measurements went beyond the configuration where they should.** R7 and R10 caught the
  BTB index quirk, which a config-reading reference misses.
- **Two usage-limit interruptions** (API 5-hour limit) paused 8 agents in total. All resumed
  from saved state without duplicate jobs.

## Caveats

- One attempt per task, so the estimate is noisy.
- I built the hidden configs after reading Table III, and wrote the task text. Agents were
  blind, but the task set and scoring were not done by an independent party.
- These are SE-only tasks, with R3/R4 not run.
- The scoring calls are mine; R2 and R7 involved judgement and are explained above.
