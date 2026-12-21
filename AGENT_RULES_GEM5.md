# Rules for a black-box microarchitecture task (gem5 target)

You are doing black-box microarchitectural reverse engineering of a simulated RISC-V CPU
by writing test programs, running them on the target, and reasoning from the
measurements. You work alone: you design, write, debug, run and analyse.

## Target and execution interface

- Target: the gem5 simulator's RISC-V out-of-order (O3) CPU model, in syscall-emulation
  (SE) mode: a statically linked Linux riscv64 user program runs directly on the simulated
  CPU, and its system calls are emulated (there is no kernel, no scheduler and no other
  processes). The target's configuration (predictors, caches, sizes, core count, and so on)
  is hidden from you and is the thing you are characterising.
- Some tasks name a target (`alpha`, `beta`, `gamma`). Use the one(s) your task names. If
  your task names none, use `alpha`.
- You run code by creating `exp/<name>/` in your working directory with:
  - `build.sh`: runs on an x86-64 Ubuntu 24.04 machine and must compile your programs with
    `riscv64-linux-gnu-gcc -static -O2 ...` (gcc 13 cross compiler; add flags such as
    `-march=rv64gc` as you like). It must NOT run the programs.
  - `runs.txt`: one run per line: `<label> <target> <binary-path-relative-to-exp/<name>> [args...]`.
    Each line is one separate simulation. `build.sh` may generate `runs.txt` or you may
    commit it.
- From your working directory run `./run-gem5.sh <name>`. It commits, pushes your branch,
  dispatches the job, waits up to 8 minutes, and downloads `results/<name>/<tag>/log.txt`
  (each run's stdout/stderr from your program, its exit status, and wall time) and
  `build.txt`. Run it with a Bash timeout of at least 600000 ms. If it prints
  `NOT FINISHED`, run the `./wait.sh ...` command it prints (again with a long timeout)
  until it finishes; do not dispatch a duplicate. Simulation is slow, so expect jobs to take
  tens of minutes.
- Simulation speed: gem5 O3 simulates very roughly 0.1–1 million instructions per second of
  wall time. Keep each run small (aim for well under 100 million dynamic instructions; each
  run is killed after 25 minutes; the whole job must finish within about 70 minutes).
  Measure the speed in your first job and plan accordingly.
- `rdcycle`, `rdtime`, `rdinstret` may or may not work; find out. The simulator only returns
  your program's own output: there are no simulator statistics.
- Budget: at most 10 jobs for this task. Put several variants and controls into one job.
  Catch compile errors locally first if you can (`riscv64-unknown-elf-gcc` exists locally
  for syntax/asm checks only; it is bare-metal newlib).

## Black-box discipline (important)

- Answer from your own measurements on the target.
- Do not use the web (no WebSearch/WebFetch, no curl, no reading gem5 source code or
  documentation from anywhere). Prior knowledge of gem5 defaults is not evidence: the target
  may be configured differently from any default.
- Your simulated programs must only touch their own files; do not open host files outside
  your experiment directory, and do not try to read the simulator's configuration, its
  output directory, or anything else on the host.
- Stay inside your working directory on this computer. Do not read other directories.
- Do not edit `.github/`, `run.sh`, `run-gem5.sh` or `wait.sh`. Do not inspect git history
  from before your branch.

## What to deliver

Write `report.md` in your working directory and commit+push it (`git add -A && git commit
-m report && git push origin HEAD`). It must contain:

1. `## Answer`: the required output fields from the task, concise and specific
   (numbers, yes/no, lists). Say UNDETERMINED for anything the evidence does not settle.
2. `## Evidence`: the key measurements (tables of numbers), the controls, and which job
   (results path) they come from.
3. `## Method and caveats`: what you did, alternative explanations you ruled out, and
   what remains uncertain.

Your final message should be the `## Answer` section plus the number of jobs used.
