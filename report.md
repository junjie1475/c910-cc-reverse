# R3: Are the branch predictors tagged or partitioned by privilege level? (TH1520 / C910, Linux 5.10)

## Answer

| Structure | Privilege-tagged / partitioned? | Basis |
|---|---|---|
| Return address stack (RAS) | **No. One RAS is shared by user and kernel.** Trap entry and `sret` do not flush, switch or save/restore it. Kernel calls push onto the same stack and overwrite the user's older entries. | j1, j3 |
| Indirect-branch target predictor | **UNDETERMINED.** No indirect-target prediction can be seen at all on this board, in user or kernel code, so there is nothing to test for sharing. Every non-return `jalr`/`jr`/`c.jr`/`c.jalr` costs about 8 extra cycles. That cost is the same for a constant target and for an alternating target. It grows when the target register is produced later. That pattern means the jump is resolved in the back end, not predicted. | j2, j3, j4 |
| Conditional-branch direction predictor (BHT/PHT) | **No. It is shared and not tagged by privilege.** When the kernel executes the same branches (same VA bits [37:0], same history) in one direction, user mode then mispredicts those branches. It works the other way too. The size of the effect matches user-to-user training through a second mapping of the same code. The index ignores VA bits ≥14, and it ignores privilege. | j3, j4, j5 (j1 supporting) |

Supporting details:
- RAS capacity is about 10–11 entries. A user return mispredict costs about 10.6 cycles.
- Kernel net RAS effect per syscall is 0 pushes and 0 pops. Leaf syscalls (`sys_ni_syscall`) leave a user call stack 8 deep intact. Syscalls whose kernel path nests calls (`getpid`, `getuid`, `getppid`, `clock_gettime`, `pread`) destroy the user entries in the same way extra user call depth does.
- Direction predictor: kernel-to-user transfer was +6…+14 mispredicts out of 8 test branches, against 0…2 in the control where the kernel went the same direction. User-to-kernel transfer was +8…+16 mispredicts.

Jobs used: **5** of 12.

## Evidence

The raw logs are in `results/<job>/<tag>/log.txt`:
- j1 = `results/j1/t1797838298685`
- j2 = `results/j2/t179783864112866`
- j3 = `results/j3/t17978390226275`
- j4 = `results/j4/t179783933430866`
- j5 = `results/j5/t179783982027562`

Timing uses `rdcycle`. The program is pinned to CPU 1. Each figure is the median of 1000–2000 trials, and every block was run in at least two passes. The passes agreed to within a few cycles.

### Performance counters used (my own identification, j2/j3)
User mode can read `hpmcounter3..31`. I worked out what the counters mean from microbenchmarks with known event counts (deltas per 1000 iterations, j2):
- **hpm8 = conditional-branch mispredicts.** It reads 0–2 for a predictable loop and 436 for an LFSR-random branch.
- **hpm9 = conditional branches executed.** The counts are exact: +1000, +3000, +512.
- **hpm10/hpm11 = non-return indirect jumps executed.** They read +1000 for 1000 `jr`, +65 for a 64-jump chain, and 0 for returns.
- **The counters also count in S-mode.** 100 `getpid` calls add about 9 conditional branches and 5 indirect jumps per call.

### 1. Return address stack

**k-sweep (j1, chain depth n=4, cycles for the return cascade after the action).** Every return mispredicted gives 94 cycles. None mispredicted gives 41.

| action between push-chain and returns | k=0 | k=1 extra user `jal ra` push | k=2 |
|---|---|---|---|
| nothing | 41 | — | — |
| user: 1 push (upush1) / 1 pop (upop1) / push+pop | 94 / 94 / 41 | | |
| `getpid` syscall | **41** | 94 | 94 |
| invalid syscall nr (`sys_ni_syscall`) | **41** | 94 | 94 |
| spin 3000 iterations (time control) | 41 | | |

What the k-sweep shows:
- The kernel entry/exit path removes no user entry. With one extra user push, the off-by-one survives the syscall, so the cascade still mispredicts.
- The kernel path adds no entry either.
- The RAS is not flushed on trap or `sret`. A flush would give 94 at k=0.

**Depth sweep (j3 `rassweep`, cascade cycles vs user depth n=1..12):**

| n → | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
|---|---|---|---|---|---|---|---|---|---|
| none | 32 | 35 | 38 | 41 | 44 | 47 | 50 | 56 | 68 |
| user extra depth 2 | 32 | 35 | 38 | 41 | 44 | 47 | 53 | 141 | 153 |
| user extra depth 4 | 32 | 35 | 38 | 41 | 44 | 50 | 129 | 141 | 153 |
| user extra depth 6 | 32 | 35 | 38 | 44 | 56 | 117 | 129 | 141 | 153 |
| `enosys` (leaf kernel path) | 32 | 35 | 38 | 41 | 44 | 47 | 50 | 56 | 68 |
| `getpid` | 32 | 35 | 38 | 41 | 44 | 50 | 62 | 141 | 86 |
| `getuid` | 32 | 35 | 38 | 41 | 44 | 50 | 62 | 141 | 153 |
| `getppid` | 32 | 38 | 50 | 62 | 74 | 86 | 98 | 110 | 153 |

- **Leaf syscall:** it is identical to "none" at every depth. There is no flush or partition side effect.
- **Syscalls whose kernel path makes nested calls:** they corrupt the user's older entries once user depth plus kernel call depth exceeds the RAS capacity. That is the same signature as extra user-mode call depth.
- j1 shows the same thing at n=8, where all user returns mispredict:
  - `getpid` k0: 142
  - `enosys` k0: 56
  - `sched_yield`, `pread(/proc/self/status)`, `uname`, `clock_gettime`: 142–155

**Conclusion:** user and kernel share one stack.

### 2. Indirect-branch target prediction

| loop (1000 iterations unless noted) | cycles/iteration (j3/j4) |
|---|---|
| direct `j` to next block | 4.0–4.3 |
| `jr t1`, constant target (also `jr a5`, `c.jr a4`, `jalr x0,64(t1)`) | 12.0–12.3 |
| `jr`, alternating A/B targets | 12.3 |
| `jr`, AABB pattern (target computed by a 4-op chain) | 15.3 |
| `jr`, constant target reloaded by `ld` each iteration | 15.3 |
| `jalr ra` / `c.jalr` call+ret vs direct `call`+ret | 16–17 vs 7.0 |
| 4 consecutive `jr` vs 4 `j` per iteration (125 iterations) | (5292 − 1282)/500 = **8.0 cycles per `jr`** |
| 64-jump `ld`+`jr` chain, fixed tables vs randomly alternating tables (j2) | 2288 vs 2293 cycles (direct-jump chain: 1573) |

What the indirect-jump measurements show:
- **The cost does not depend on the target pattern.** Constant, ABAB and random targets cost the same.
- **The cost does depend on when the target register is ready.** That only happens if the jump waits for its operand.
- **The penalty matches a full mispredict.** It is about 8 cycles, close to the RAS mispredict cost of about 10.

So non-return indirect jumps are not target-predicted on this configuration.

j3 also ran a cross-privilege test on the kernel's own code: a BPF-JIT helper call (`auipc t1; jalr ra,t1`), patched in the user copy to call a user stub. It showed no target-specific effect:
- User trainers at aliasing addresses (bits 24, 30, 37 flipped) jumping to a different target left the probe at baseline, 448 vs 447 cycles.
- The kernel trainer's slowdown (886 cycles) came with +8 conditional mispredicts plus the generic BTB/syscall disturbance.

So the cross-privilege question for this structure cannot be answered: **UNDETERMINED**.

### 3. Conditional-branch direction predictor

**Method.**
- **Kernel code under my control.** With sudo I enabled the eBPF JIT (`net.core.bpf_jit_enable=1`) and loaded a socket-filter program into the kernel. It runs in S-mode via `BPF_PROG_TEST_RUN`. The program has 8 test branches (`if len > 100`), and each one is preceded by 40 always-taken branches, so the global history at each test branch is the same in both modes.
- **Exact user copy.** I read the JIT image and its kernel address (`ffffffdff8xxxxxx`) via `BPF_OBJ_GET_INFO_BY_FD`. I mapped a byte-identical copy in user space at the address with the same VA bits [37:0] (`0x1ff8xxxxxx`). The kernel and user copies differ only in VA bits ≥38 and in privilege.
- **Direction control.** The packet length sets the direction of the test branches, so kernel and user run identical code with only that outcome changed.
- **Sanity check.** Return values confirm the directions in both modes: NT gives 8, T gives 0.
- **Probe and training.** The probe is one run with taken data; its baseline is 0 mispredicts. The trainer runs the code 4 times just before.

**Kernel → user (j5, hpm8 medians over 3 passes; kernel NT and T differ only by packet length 114 vs 116 bytes):**

| trainer → probe | kernel NT ×4 | kernel T ×4 (control) | user NT ×4 through second copy | user T ×4 |
|---|---|---|---|---|
| A → A (aliasing) | 11, 14, 14 | 0, 0, 0 | 14, 14, 14 | 0, 0, 0 |
| B → B (aliasing) | 10, 10, 10 | 1, 1, 2 | 12, 11, 12 | 0, 0, 0 |
| C → C (aliasing) | 7, 6, 7 | 2, 2, 2 | 6, 4, 6 | 0, 0, 0 |
| no trainer | 0 (all) | | | |

- **The transfer is direction-specific.** The extra mispredicts appear only when the kernel executed the branches in the opposite direction. A kernel run in the same direction, through the same syscall path, gives 0–2.
- **It matches user-to-user training.** The size of the effect follows the user-to-user transfer program by program: A largest, C smallest.
- **Off-diagonal pairs agree too.** For pairs of copies at different low addresses, the kernel→user direction effect (NT − T) follows the user→user pattern. Some pairs alias in the history/PC hash: A→C gives 10 user and 8–10 kernel. Some pairs barely alias: A→B gives 0–2 user and 0–6 kernel.
- **j3/j4 reproduce it at other JIT addresses.**
  - j3: kernel NT 6.0 vs kernel T 0.01.
  - j4, copy B: kernel NT 9–11 vs T 0.05–0.9.
  - j4, copy A: kernel NT 9.4–10.2 vs T 3.7.

**User → kernel (j5; counts span the whole `bpf(PROG_TEST_RUN)` syscall, hpm8 median, kernel probe with taken data):**

| trainer → kernel probe | user NT ×4 | user T ×4 | none |
|---|---|---|---|
| A → KA (aliasing) | 30, 29, 26 | 16, 13, 18 | 11, 13, 8 |
| B → KB (aliasing) | 26, 24, 25 | 14, 12, 11 | 12, 24, 20 |
| C → KC (aliasing) | 24, 15, 18 | 19, 14, 13 | 11, 12, 9 |

User training in the opposite direction adds about 8–16 kernel mispredicts for A and B. C is weaker and noisier, as in the other direction. A control in j4 points the same way:
- trainer user NT: 27 / 27
- trainer user T: 18 / 16
- trainer kernel NT (kernel-to-kernel positive control): 27 / 29

**What part of the address is used (user↔user, j4):**
- A trainer copy at uA^(1<<b) for b = 14…37 transfers direction to the probe at uA as strongly as a copy at the same address: 7.7–8.7 mispredicts vs 8.7.
- A copy at a different low-12-bit offset (uB) transfers nothing: 0.3.

So the direction-predictor index uses only low PC bits (below bit 14) plus history. Nothing distinguishes user from kernel.

**Capacity view (j1).** This was a 512-branch random-direction block, measured as cycles after the action:

| action before block | cycles |
|---|---|
| nothing | 794–801 |
| `pread(/proc/self/status)` | 1313 |
| user polluter (4096 conditional branches) | 1206 |
| 128 KB nop sled (I-cache flush only) | 1651 |

All-not-taken block, same actions:

| action before block | cycles |
|---|---|
| nothing | 547 |
| `pread(/proc/self/status)` | 674 |
| user polluter | 581–613 |
| nop sled | 1383 |

The kernel's pattern (large damage for random and taken blocks, small for not-taken) looks like the user predictor polluter, not like the I-cache-only control.

## Method and caveats

**What I did, and what I used from the system.**
- **Programs.** All tests are small C/asm programs. Code layout was generated by script with distinct call sites, 64-byte aligned blocks, and branchless target selection where needed.
- **Kernel code under my control.** I used eBPF + JIT. Sudo was available in the container, and the JIT was enabled only during each job and disabled afterwards.
- **Locating the kernel code.** I read `/proc/kallsyms` (j1) only to locate symbols, and the JIT image address and bytes via the bpf syscall.
- **Platform identification.** I used `uname` only.
- **What I did not use.** No cache or predictor parameters from the kernel, device tree or sysfs. No web.

**Controls and alternative explanations ruled out.**
- **Time and interrupts.** Spin loops of 300 and 3000 iterations never changed the RAS or branch results.
- **I-cache effects.** A 128 KB nop sled flushes the I-cache without touching the predictors, and its signature differs from the predictor effects.
- **RAS flush on trap.** Excluded, because a leaf syscall leaves an 8-deep user stack intact (k=0 equals "none" at every depth).
- **Data size of the BPF run.** Excluded as a cause. In j5 the NT and T kernel runs differ only by a 2-byte packet length. In j4, a non-aliasing kernel program run with NT vs T data shows no direction dependence on probe A (about 10 vs 10).
- **The probe is user mode in every case.** Kernel→user effects are measured with counters read in user mode around a pure user-mode run.

**Remaining uncertainty.**
1. **VA bit 38.** The kernel and user copies necessarily differ in VA bits ≥38 (the Sv39 sign bit). I cannot separate "privilege not in tag" from "bit 38 not in tag". But the direction predictor already ignores bits 14–37, and the kernel demonstrably trains user state, so for security purposes it is not partitioned.
2. **Background disturbance.** Kernel runs also cause direction-independent extra mispredicts on non-aliasing copies, for example kernel B → user A gives about 4–10 even with T training. That is consistent with a shared, history-dominated table, but I did not model the hash.
3. **RAS tagging.** Whether individual RAS entries carry a privilege bit cannot be tested from user mode, because the kernel's own call/return activity is balanced. What is established is that kernel pushes overwrite user entries in a single shared stack; there is no separate per-privilege stack and no save/restore.
4. **Indirect predictor.** A predictor may exist in the core but be disabled by machine-mode configuration that I cannot read. On this board as configured, none is observable, so its privilege behaviour is UNDETERMINED.
5. **Counter meanings.** They were inferred by me (hpm8, hpm9, hpm10/11) and not taken from documentation. All main conclusions are also visible in raw cycle counts.
