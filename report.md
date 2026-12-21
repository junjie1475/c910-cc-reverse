# S2 — Software control and clearing of branch-predictor state (TH1520 / C910 board)

## Answer

**Mechanism and privilege**
- I found **no way for user mode (U) to control, invalidate or clear any branch-predictor structure**.
  - Every T-Head custom CSR I tried traps with SIGILL when U-mode reads or writes it. That covers M-range
    0x7C0–0x7C6, 0x7CC and 0x7CE, the S-range "shadow" CSRs 0x5C0–0x5C8 and 0x5CC, and 0x9C0–0x9C5.
    Standard S/M CSRs also trap.
  - U-mode can read cycle, instret and hpmcounter3..31, and the user-custom CSRs 0x800–0x805 and 0xCC0–0xCC5.
  - Of the T-Head cache-maintenance (CMO) instructions, `th.icache.iall`, `th.icache.ialls`, `th.icache.ipa`,
    `th.dcache.call`, `th.dcache.ciall`, `th.l2cache.call` and `th.l2cache.ciall` trap in U-mode.
    `th.icache.iva`, `th.dcache.cva`, `th.dcache.civa`, `th.dcache.cval1`, `th.sync`, `th.sync.s`,
    `th.sync.i` and `th.sync.is` run in U-mode. So does standard `fence.i`.
- The predictor control/invalidate mechanism, if one exists, can only be in CSRs that need **S-mode or
  M-mode**. Even the S-mode shadow range does not work from U-mode. Which CSR, which bit, and whether
  S-mode is enough remain **UNDETERMINED**. I could not run any S- or M-mode code: I built no kernel
  module, I found no sysfs/proc knob, and kallsyms has no BTB/BHT flush routine (only `flush_icache_*`).
- **No software path the kernel exposes to users** (syscalls, signals, mprotect, fork, context switch,
  migration, `riscv_flush_icache`) clears predictor state.

**Structures observed**
- Conditional-branch direction predictor (BHT): works. 256 trained branches give about 9 mispredicts;
  a fresh pattern gives about 128.
- BTB for direct jumps: works. Warm jumps cost about 2 cycles each, cold ones about 4. Its capacity
  depends on code layout (roughly 2K entries, apparently set-indexed).
- Zero-bubble taken-branch path ("L0" predictor or loop buffer): seen only on a tight 2–3 instruction loop,
  which runs at 1.0 cycle per iteration.
- Return stack (RAS): works. A call/ret pair costs 5 cycles.
- **Indirect target prediction (indirect predictor / BTB for indirect jumps): not working.** Every indirect
  `jalr`/`jr` that is not a return is mispredicted, even with one constant target (about 12–15 cycles,
  indirect-mispredict counter = 1.0 per jump). So whether its state can be cleared is **not testable**
  (UNDETERMINED / not applicable).

**User-reachable actions tested: none of them restores a cold predictor state**
- **Direction predictor (hardware mispredict counter; trained state kept)**:
  - Nothing lost: `fence.i`, `riscv_flush_icache` (local and all harts), `th.icache.iva` over the code,
    `th.sync`, `th.sync.s`, `th.sync.i`, `th.sync.is`, `getpid` (×1 and ×1000), `sched_yield`, 1 ms of spinning,
    `mprotect` RW→RWX on the code pages, signal delivery.
  - Small loss: context switch to another process and back (pipe ping-pong); migrating to another core and back.
  - Partial loss that matches eviction, not clearing: `fork`+`wait`; sleeps of 1 ms, 10 ms and 100 ms;
    running a large branch-thrash workload in this process or in another process on the same core.
    None of these comes close to the cold level.
  - Cold level seen only when **measuring on a different core** (the predictors are per core).
- **State is shared across processes.** If a child process trains the patterns and exits, the parent still
  benefits (28/256 mispredicts against 128 cold). Context switches do not flush the predictor, and it is
  not partitioned by process or ASID.
- **BTB (direct jumps)**:
  - Kept after `fence.i`, `riscv_flush_icache`, `th.icache.iva`, `th.sync*`, `getpid`, `yield`, signal,
    `mprotect`, migrate-and-back, and training in a child process.
  - Lost after the thrash workload, which evicts it.
  - Unclear for sleep, fork and context switch: an extra slowdown I could not explain hides the BTB effect
    there (see Caveats).
- **"L0"/zero-bubble path**: whether any action clears it is **UNDETERMINED** (the job meant to measure this, s2d, never got a runner).
- **CPU hotplug of the core (root)**: **UNDETERMINED**. Writes to `cpuN/online` returned I/O errors
  (an "aon subsys" notify failure). The one job that retried hotplug lost its runner, so I stopped trying.

## Evidence

All numbers are medians over 100 trials unless noted, measured on core 1. Each trial does this:
1. Generate a new random pattern A.
2. Train with A 16 times.
3. Do the action.
4. Measure **one** pass.

DIR = 256 data-driven conditional branches. Kind `A` = measure the trained pattern; kind `F` = measure a
fresh random pattern (the untrained reference).

### 1. Privilege probe (results/s2a/t179786002425385/log.txt, "PROBE")
- `csrr` of 0x7C0–0x7CE, 0x5C0–0x5CC and 0x9C0–0x9C5 from U-mode gives sig=4 (SIGILL).
  Writes to 0x5C1 and 0x7C1 also give SIGILL.
- 0xC00–0xC08, 0x800–0x805 and 0xCC0–0xCC5 are readable.
- Instruction results:
  - SIGILL: `th.icache.iall` 0x0100000b, `th.icache.ialls` 0x0110000b, `th.icache.ipa`,
    `th.dcache.call`, `th.dcache.ciall`, `th.l2cache.call`, `th.l2cache.ciall`, `sfence.vma`, `wfi`.
  - Execute: `fence.i`, `th.icache.iva`, `th.dcache.cva`, `th.dcache.civa`, `th.dcache.cval1`,
    `th.sync`, `th.sync.s`, `th.sync.i`, `th.sync.is`.
- `/proc/kallsyms` (sudo grep for btb|bht|branch_pred|mhcr|mcor|spectre|icache): only
  `sys_riscv_flush_icache` and `flush_icache_all`/`flush_icache_mm`/`flush_icache_pte`.
- There is no `/sys/devices/system/cpu/vulnerabilities` directory.

### 2. Counter identification (results/s2b/t17978614092770/log.txt, PROBE2 part A)
Per-pass deltas of the U-readable hpmcounters:

| kernel | hpm8 | hpm9 | hpm10/11 |
|---|---|---|---|
| DIRfresh1024 (random each pass) | 508 | 1024 | 2 |
| DIRfixed1024 (trained) | 3 | 1025 | 3 |
| INDfresh128 | 0 | 0 | 130 |
| ICHAIN64 (64 `jalr` with constant targets) | 0 | 1 | 66 |

So hpm8 = conditional mispredicts, hpm9 = conditional branches, and hpm10/hpm11 = indirect jumps /
indirect mispredicts. They are equal in every test.

### 3. Indirect, RAS and loop microbenchmarks (s2b PROBE2 part C)

| loop | cycles/iter | indirect mispredicts/iter |
|---|---|---|
| addi+bne (2 instr) | 1.00 | 0 |
| +1 nop | 1.00 | 0 |
| +2 nops | 2.00 | 0 |
| call/ret | 5.00 | 0 |
| `jr a1`, constant target | 12.0 | 1.00 |
| `jalr ra,a1`, constant target | 15.0 | 1.00 |
| `ld`+`jr`, constant / alternating / random target | 15.4 / 15.4 / 15.8 | 1.04 |
| `jr t0` (link register, treated as a return) | 12.0 | 0 (RAS pop, wrong) |

Job 1 shows the same thing: IND_A (trained) = IND_B (complement) = 875 cycles in every condition.
So **indirect targets are never predicted**.

Jump-chain calibration (s2a, warm, cycles per jump). The rise from about 2 to about 4 cycles per jump is
the BTB-miss regime:

| spacing | ~2.0 cycles/jump up to | ~4 cycles/jump beyond |
|---|---|---|
| 4 B | 2048 jumps | 3072 |
| 8 B | 1024 | 1536 |
| 16 B | 384 | 768 |
| 32 B | 192 | 384 |
| 64 B | 128 | 256 |

### 4. Direction-predictor retention (s2b CLEAR2 main; hpm8 = mispredicts in the single measured pass of 256 branches)

| action | DIR_A mispredicts | DIR_F (fresh) | retained ≈ (F−A)/(F−9) |
|---|---|---|---|
| none | 9 | 128 | 1.00 |
| getpid | 9 | 129 | 1.00 |
| sched_yield | 9 | 129 | 1.00 |
| spin 1 ms (n=50) | 11 | 128 | 0.98 |
| fence.i | 10 | 128 | 0.99 |
| riscv_flush_icache (local) | 9 | 126 | 1.00 |
| th.icache.iva over code | 9 | 127 | 1.00 |
| th.sync.is | 9 | 128 | 1.00 |
| signal delivery | 11 | 128 | 0.98 |
| mprotect RW→RWX | 12 | 128 | 0.97 |
| ctx switch ping-pong | 17 | 129 | 0.93 |
| migrate core1→2→1 | 20 | 128 | 0.91 |
| sleep 1 ms | 22 | 127 | 0.89 |
| sleep 10 ms (n=50) | 34 | 127 | 0.79 |
| fork+wait | 46 | 128 | 0.69 |
| thrash (in-process, ~34K other branches) | 58 | 130 | 0.60 |
| ping-pong to a process that thrashes | 58 | 128 | 0.59 |
| sleep 100 ms (n=20) | 77 | 126 | 0.42 |
| train in child process, measure in parent | 28 | 128 | 0.84 |
| **measure on other core** | **127** | **128** | **0.01** |

Job 1 (s2a CLEAR, cycles only) agrees.
- Cycles for DIR_A/DIR_F: none 551/1830; fence.i 1697/3411; flush_icache 1738/3430; icache.iva 1594/3230;
  sync* about 550/1810; other core 3125/3222.
- `getpid`×1000 and `riscv_flush_icache` with all harts also leave A ≪ F.

### 5. BTB retention (s2a CLEAR, rdcycle around one pass of an 8-jump chain)
P = the trained chain at offset 0 of 64 B slots. Q = a second chain at offset 32 in the same cache lines.
In the "QP" kind, Q runs once after the action to refill the I-cache/ITLB, then P is timed.
- Warm reference: 49 cycles.
- Cold-BTB reference: 62 cycles. This is a never-executed copy, with its own Q run first (FQP); its
  second pass takes 50.

| action | CH8_QP cycles |
|---|---|
| none | 49 |
| getpid / getpid×1000 / yield | 49 / 49 / 49 |
| fence.i / flush_icache local / all | 49 / 49 / 49 |
| th.icache.iva / th.sync / .s / .i / .is | 49 / 49 / 49 / 49 / 49 |
| signal / mprotect / migrate-and-back | 51 / 52 / 52 |
| train in child process | 53 |
| thrash | 63 (≈ cold) |
| fork / ping-pong / ping-pong-thrash / other core | 113 / 98 / 111 / 108 (above the cold level: confounded) |
| sleep 1 ms / 100 ms | 277 / 273 (confounded) |

Without the Q warm-up (CH8_P), `fence.i` costs 249 cycles and `icache.iva` 215. Job 2 shows hpm4 rising
by 256 for the 256-jump chain, so the extra cost is I-cache refill; once that is removed, P is back to warm.

### 6. Failed or invalid data
- s2b "CLEAR2 hotplug": every `echo 0/1 > /sys/devices/system/cpu/cpu3/online` printed "I/O error" and
  re-pinning to CPU 3 failed. The hotplug rows were therefore measured on another core and are **invalid**.
- s2c (run 50821922502) included hotplug diagnostics. It ended with "runner lost communication" and
  produced no output.
- s2d (run 50824412498): the in-JIT-timed BTB/L0 retention and looped-chain L0 calibration (exp/s2d/btb.c), rerun without hotplug. It stayed **queued for more than 1 h 45 min** because no board runner was available after s2c, so none of its results are in this report. If it runs later, fetch it with `./wait.sh 50824412498 s2d t17978639298440`.

## Method and caveats
- **Code under test** is JIT-generated in an RWX mapping:
  - DIR: `lbu t0,i(a0); bne t0,x0,+8; nop`, with directions taken from data, so trained and fresh patterns
    run identical code and data footprint.
  - IND: `ld t1; jalr x0,0(t1)`, plus a variant with constant computed targets.
  - Chains of `j`.
  Training uses a new random pattern each trial, so state cannot build up across trials. Kinds are
  randomly interleaved, and every action is paired with its own fresh-pattern reference measured after
  the same action.
- **Controls**:
  - The other-core measurement shows what "no trained state" looks like (A ≈ F).
  - The thrash workload shows what eviction looks like.
  - The Q-warm-up and fresh-copy references separate BTB effects from I-cache refill.
  - The hpm8 counter gives an exact mispredict count, so I-cache, TLB and timing effects cannot be
    mistaken for predictor loss in the direction results.
- **Clearing vs eviction**: the partial losses after sleep, fork and context switch grow with how much
  foreign code runs on the core (sleep 1 ms < 10 ms < 100 ms; ping-pong < ping-pong-to-thrasher). Other
  runner processes use the core while we sleep. That fits eviction by other code, not a hardware flush.
  A flush would drive A to the F level, as the other-core control does, and no action did that.
  I cannot fully exclude a *partial* hardware reset during deep idle, but the only cpuidle state is WFI.
- **BTB caveat**: after sleep, fork and context switches, the QP chain measurement exceeded even the
  cold-BTB reference. The job-1 timing includes trial-harness code and TLB/L2 effects that Q does not
  warm, so the BTB result for those actions is UNDETERMINED. Job 2 tried to fix this with counter reads,
  but its counter-read stub itself suffered I-cache misses inside the timed region (hpm4 > 0), so its
  chain cycle counts are not used.
- **L0 / zero-bubble predictor**: a 2–3 instruction loop runs at 1 cycle per taken branch, but jump chains
  (even 2–16 jumps, run once) cost 2 cycles per jump. A small zero-bubble structure or loop buffer exists,
  but I have not measured its capacity or whether anything clears it.
- **Indirect predictor**: indirect jumps never hit, which suggests indirect prediction is disabled on this
  system or absent. That is consistent with a control bit cleared by firmware, but I cannot read that bit
  from U-mode, so the cause is UNDETERMINED.
- **Privileged mechanism**: from my prior knowledge, the vendor documents M-mode CSRs (a hardware-control
  register with predictor enable bits, and a cache-operation register with BHT/BTB invalidate bits). I
  verified only that the CSR numbers I tried are inaccessible from U-mode. I did not verify their
  function, and they are not used as evidence.
- **Platform info read but not used as evidence**: uname, the `/proc/cpuinfo` isa/mmu lines, and the PMU
  name `thead_xt_pmu` from sysfs. I did not use any cache or predictor parameters from the kernel.
- **Jobs**: 4 dispatched. s2a and s2b completed; s2c lost its runner and produced no output; s2d never left the queue.
