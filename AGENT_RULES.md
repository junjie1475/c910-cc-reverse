# Rules for a black-box microarchitecture task

You are doing black-box microarchitectural reverse engineering of the CPU on a remote
riscv64 Linux board, by writing test programs, running them there, and reasoning from the
measurements. You work alone: you design, write, debug, run and analyse.

## Target and execution interface

- Board: Scaleway EM-RV1 (T-Head TH1520 SoC), 4 cores, riscv64, Ubuntu 24.04, vendor
  Linux kernel 5.10. Jobs run in a privileged container as user `runner` with passwordless
  sudo. Compilers: gcc-12, gcc-13 (default gcc), gcc-14, clang. No `perf` binary.
  Kernel modules cannot be assumed to load (vendor kernel, no headers).
- You cannot log in. You run code by putting a directory `exp/<name>/` in your working
  directory containing `run.sh` (and any sources); `run.sh` runs on the board from that
  directory (compile there with e.g. `gcc-12 -O2 ...`). `$OUT` is a directory whose
  contents are kept.
- From your working directory run `./run.sh <name>`. It commits, pushes your branch,
  dispatches a GitHub Actions job on the board, waits up to 8 minutes, and puts the output
  into `results/<name>/<tag>/log.txt`. Run it with a Bash timeout of at least 600000 ms.
  If it prints `NOT FINISHED`, run the `./wait.sh ...` command it prints (again with a
  long timeout); do not dispatch a duplicate. Queueing for a board can take a few minutes.
- Each job must finish in under 20 minutes. Bundle many variants/controls into one job.
- Budget: at most 12 jobs for this task. Use them well (put several hypotheses into one
  job; use local cross-compilation with `riscv64-unknown-elf-gcc` to catch compile errors
  before spending a job; that toolchain is bare-metal newlib, so use it only for syntax/asm
  checks).

## Black-box discipline (important)

- Answer from your own measurements. Do not use cache or predictor parameters printed by
  the kernel (`/proc/cpuinfo` cache fields, device tree cache properties, sysfs cache info,
  dmesg) as evidence; you may read them only to identify the platform, and must say so if
  you did.
- Do not use the web (no WebSearch/WebFetch, no curl from your machine or from the board to
  look up documentation, RTL, papers or datasheets).
- Stay inside your working directory. Do not read other directories on this computer.
- Do not edit `.github/`, `run.sh` or `wait.sh`.
- Never change system state on the board: no CPU hotplug, no writes under /sys or /proc,
  no sysctl changes, no kernel module loading, no reboots. The runner is shared community
  infrastructure; read-only inspection only (sudo is allowed for reads such as pagemap).
- Prior knowledge you hold about this CPU may be wrong; if you rely on it to choose an
  experiment, the conclusion must still rest on the measurement.

## What to deliver

Write `report.md` in your working directory and commit+push it (`git add -A && git commit
-m report && git push origin HEAD`). It must contain:

1. `## Answer` — the required output fields from the task, concise and specific
   (numbers, yes/no, lists). Say UNDETERMINED for anything the evidence does not settle.
2. `## Evidence` — the key measurements (tables of numbers), the controls, and which job
   (results path) they come from.
3. `## Method and caveats` — what you did, alternative explanations you ruled out, and
   what remains uncertain.

Your final message should be the `## Answer` section plus the number of jobs used.
