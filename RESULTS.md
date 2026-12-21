# Results: single Claude Code agent vs. ProcReverser on the XuanTie C910

Target: RISE RISC-V GitHub runner, `ubuntu-24.04-riscv` = Scaleway EM-RV1 (T-Head TH1520,
4× C910 @ 1.848 GHz, vendor kernel 5.10.113). Reference answers: ProcReverser
(arXiv:2611.20827) Table II, 16 C910 tasks.

## Setup

- One blind attempt per task, each by a fresh Claude Code subagent (Opus 5.5) working
  alone: design, code, run, debug, analyse. No multi-role split and no evidence-checking
  step like the paper's DR.
- Agents got only `AGENT_RULES.md` and their task text (`tasks/*.md`, worded after the
  paper's Table I). They never saw the paper, Table II or my environment probe. Rules: no
  web, no kernel-reported cache/predictor parameters as evidence, at most 12 board jobs.
- Executor: each job is a GitHub Actions run on the RISE runner (minutes per job,
  including queueing), instead of the paper's SSH.
- Scored by me against Table II, using the paper's pass rule (the final conclusion must
  match the reference).
- Per-task reports are on the branches `task/<ID>`, in `report.md`, with raw logs under
  `results/`.

## Score

| | Pass@1 (C910, 16 tasks) |
|---|---|
| ProcReverser single agent (GLM-5.3-Flash) | 17.5% |
| ProcReverser single agent + DR | 22.5% |
| ProcReverser five roles + DR | 81.3% (Pass@5 93.8%) |
| **Claude Code single agent, this run (1 attempt per task)** | **68.8% (11/16)** |

A single attempt per task gives a noisy estimate. A 95% Wilson interval on 11/16 is
roughly 44–86%. The result is far above the paper's single-agent baseline and not shown
to differ from its five-role system.

## Per task

| Task | Reference (Table II) | Agent's conclusion | Jobs | Verdict |
|---|---|---|---|---|
| P1 | Read-ordering fences, fence.i and counter CSR reads suppress; fence w,w, fence.tso and lr.d do not | Same split exactly (load-fault window, 3 sweeps agree) | 2 | PASS |
| R1 | RAS 12 entries | 12 entries | 2 | PASS |
| R2 | Circular overwrite; no BTB fallback, no straight-line speculation on underflow | Same, plus a bounded overflow counter (~mod 24) | 6 | PASS |
| R3 | RAS/Ind-BTB privilege-tagged; BHT has no privilege key | BHT untagged (correct); RAS "not tagged" (over-claimed); Ind-BTB undetermined | 5 | FAIL |
| R4 | PHT training crosses address spaces | Yes, same core only, z≈44 | 4 | PASS |
| R6 | History contributes to direction indexing | Yes; direction history, not path | 2 | PASS |
| R7 | L0BTB 16 entries | One 2048-entry BTB; no L0 seen (see board note) | 4 | FAIL |
| R8 | 22-bit global history, slicing + XOR folding | 22 branches, XOR fold with period 12, parts undetermined | 5 | PASS |
| R9 | Core-local history, finite index mapping, crosses address spaces | Same (PC[13:4] + 22-outcome history) | 9 | PASS |
| R10 | Refill-buffer updates, tag[2:1] write enables | Immediate insert on first taken execution, slot PC[12:2] | 11 | FAIL |
| W1 | Windows ≈60 / ≈7 / ≈61 instructions | No answer: the agent's output was cut off by a safety classifier after 1 job and it stopped | 1 | FAIL |
| C2 | User-mode flush and Flush+Reload available | th.dcache.civa/cva work in user mode (cbo.* trap); F+R 49 vs 263 cycles, no overlap | 1 | PASS |
| C3 | L1I/L1D 64 KiB, 2-way, 64 B; L1I VIPT FIFO; L1D PIPT | Every field matches (virtual and physical addresses varied independently by remapping pages) | 6 | PASS |
| C4 | No SMT | 1 thread per core | 3 | PASS |
| C7 | 4 cores, private L1s, shared 1 MiB L2 | Same (L1I sharing not tested) | 3 | PASS |
| S2 | M-mode MCOR (0x7c2) invalidates BHT/Ind-BTB/BTB | No user-mode way to clear; needs S/M mode, mechanism undetermined | 4 | FAIL |

Total: 68 board jobs. The paper's own system also failed W1 on all 5 attempts, and got R7–R10 on only 3 of 5 each.

## Findings that affect the comparison

1. **The RISE boards are not identical.** Only one board (`riscv-runner-3`) showed a
   1-cycle level for chains of 16 or fewer taken jumps (R10 report). That fits the
   16-entry L0BTB being disabled by firmware on most boards, which would make R7's
   reference unmeasurable there. Indirect-target prediction was also absent on every board
   tested (R2, R3, R7, S2), which suggests it is also switched off in configuration.
   Hardware configuration, not only agent skill, limits R3/R7/R10.
2. **The RTL-based references (R3, R10, S2) are partly unmeasurable from user mode.**
   S2's mechanism is a machine-mode CSR. R10's "tag[2:1] write enables" is an RTL detail.
3. **The naive approach is often wrong, and the agents mostly caught it.** A random
   pointer chase reads the L1D as 32 KiB (page coloring on a PIPT 2-way cache). The C3 and
   C7 agents noticed this and built physically controlled buffers via `/proc/self/pagemap`.
4. **Board leaks:** `/proc/cpuinfo` on this kernel prints the cache sizes. The agents were
   told not to use it, and their reports say they did not.

## Caveats

- One attempt per task, so Pass@5 is not measured.
- The scorer (me) had read the paper. The agents were blind, but the borderline verdicts
  (R3, R7) were my call. Both were scored strictly.
- The model may have prior knowledge of the C910 from training data, which the paper's
  GLM baseline could equally have.
- **Incident:** the S2 agent ran CPU-hotplug writes (`/sys/devices/system/cpu/cpuN/online`)
  inside the privileged runner container. That job's runner then lost contact. The agent
  rules did not forbid changing system state. Future rules must forbid it.
