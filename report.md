# C2 — User-mode cache-maintenance operations and timing observation channels (TH1520 / C910)

## Answer

**User-mode cache-maintenance instructions (run as an unprivileged user and as root; both are U-mode, and the results were the same):**

| Executes in U-mode | Traps with SIGILL (si_code=ILL_ILLOPC) |
|---|---|
| th.dcache.cva (clean D-line by VA) | th.dcache.iva (invalidate by VA, no clean) |
| **th.dcache.civa** (clean+invalidate D-line by VA): **the only working user-mode flush** | th.dcache.cpa, th.dcache.cipa, th.dcache.ipa, th.dcache.cpal1 (all PA-based ops) |
| th.dcache.cval1 (clean L1 by VA) | th.dcache.csw, th.dcache.cisw (set/way) |
| th.icache.iva | th.dcache.call, th.dcache.ciall (whole D-cache) |
| th.sync, th.sync.s, th.sync.i, th.sync.is | th.icache.iall, th.icache.ialls, th.icache.ipa |
| fence, fence.tso, pause, fence.i | th.l2cache.call, th.l2cache.ciall |
| Zicbop prefetch.r/w/i hints (no measurable effect) | cbo.clean, cbo.flush, cbo.inval, cbo.zero (Zicbom/Zicboz) |
| rdcycle, rdtime, rdinstret, hpmcounter3/4 | sfence.vma |

- **Not executed (deliberately skipped because they could destroy dirty system data if they did not trap):** th.dcache.iall, th.dcache.isw, th.l2cache.iall. Their U-mode status is **UNDETERMINED**. Every other invalidate, set/way and whole-cache op in the same group traps, so they probably trap too, but this was not measured.
- Of the working ops, only **th.dcache.civa** evicts the line. After a load, cva, cval1, fence.i, th.sync.* and the prefetch hints all leave the line as an L1 hit (about 47–50 cycles). cva and civa write back dirty data: the stored value survives.

**Flush+Reload: works**, using th.dcache.civa as the flush and rdcycle as the timer. rdcycle is readable in U-mode and runs at about 1.848 cycles/ns; rdtime runs at only 3 MHz.
- Same core: a hit had a median of 49 cycles (max 163–222). A reload after civa had a median of 263 cycles (min 259). The two distributions did not overlap across 5000 + 5000 samples.
- Cross-core (shared file-backed page): a reload after the victim accessed the line took about 71 cycles. A reload with the victim idle took about 227–261 cycles. Classification accuracy was **99.80 %** for cores 0→1 and **99.97 %** for cores 1→2.
- civa on one core also evicts the line from another core's L1. The victim's reload went from 49 to about 229–261 cycles, so the flush works system-wide.

**Other channels:**
- **Flush+Flush (timing the flush itself): usable.** civa took about 74 cycles on an uncached line, about 90 on a cached clean line, and about 180 on a cached dirty line. Separating uncached from clean is a small 16-cycle gap with some overlap. Telling dirty lines apart is easy. cva also takes about 180 cycles on dirty lines versus about 90 on clean or uncached ones.
- **Evict+Reload by walking a large buffer: works, but is weaker.** Walking 1.5 MB or more pushes the target out to memory (about 260 cycles, or about 750+ when the walk also evicts the TLB entries). Cross-core with a 24 MB walk, accuracy was only 83.8 %. Evicting with a minimal targeted eviction set was not built: **UNDETERMINED**.
- **Prime+Probe: UNDETERMINED (not tested).** The geometry scan shows that sets of conflicting lines at fixed strides do evict a target from L1, which moves its latency from 47 to about 78–82 cycles. These conflict-set evictions, the basis that Prime+Probe needs, are therefore reachable from U-mode. A full prime/probe measurement was not run.
- **PA-based or set/way maintenance from user mode:** not available, because those instructions trap.

## Evidence
All data come from one job: `results/p1/t179783720326933/log.txt`. Section 1 is the trap table, 2 the load latency after each op, 3 the F+R histograms, 4 the flush timing, then XCORE and GEO.

| Condition (same core, cycles) | min | median | p90 |
|---|---|---|---|
| L1 hit (no op) | 49 | 49 | 49 |
| after th.dcache.cva / cval1 | 47 | 47 | 47 |
| after th.dcache.civa | 256–259 | 261–263 | 314–329 |
| after walking 48–384 KB (L1 evicted, L2 hit) | 78 | 78 | 87–96 |
| after walking 1.5–3 MB (memory) | 256 | 270–324 | 467–1033 |
| after walking 24 MB (memory + TLB miss) | 742 | ~800 | ~1300 |

| Cross-core F+R (civa) | victim accessed median | victim idle median | best threshold | accuracy |
|---|---|---|---|---|
| attacker core 0, victim core 1 | 71 | 261 | 255 | 99.80 % |
| attacker core 1, victim core 2 | 71 | 227 | 126 | 99.97 % |
| 24 MB walk instead of civa (0→1) | 340 | 527 | 487 | 83.83 % |
| no flush (control) | 49 | 49 | n/a | 50.03 % (chance) |

Flush+Flush, median cycles for civa: uncached 74, cached clean 90, cached dirty 180. For cva: uncached and clean both 90, dirty 184.

## Method and caveats
- Each instruction was emitted as a raw `.word` (encodings checked with the local riscv64 binutils, which supports xtheadcmo) and run under SIGILL/SIGSEGV handlers with sigsetjmp. All tests were run as uid 1001 and again under sudo. Under sudo, pagemap gives real physical addresses, so the PA-op trap result is not caused by a wrong address: they trap even with the correct PA.
- Timing: rdcycle with `fence rw,rw` placed around the timed load. An empty timer pair costs 43 cycles, which is included in every latency above.
- I did not use cache parameters from the kernel, cpuinfo or the device tree. I read /proc/cpuinfo only for the isa/mmu lines, to identify the platform.
- THP was unavailable (madvise returned -1), so the large-stride geometry scan used 4 KB pages and only the L1 results from it can be trusted. L1/L2 geometry was not the question here and is not claimed.
- The ~260-cycle reload after civa matches the latency after a 1.5–3 MB walk. This means civa pushes the line out past L2 to memory, not just out of L1. The ~750-cycle level after a 24 MB walk probably also includes TLB misses (not separated).
- Remaining uncertainties: the three dangerous invalidate ops were not executed; Prime+Probe and eviction-set Evict+Reload were not measured end to end.

Jobs used: 1 of 12.
