# R1: Return address stack (RAS) capacity on alpha and beta

## Answer

- **alpha: RAS capacity = 8 entries.**
  - With 8 nested calls, each returning to a different address, every return is predicted correctly. Each nesting level beyond 8 adds about 11 cycles, which is one mispredict per extra level.
  - Ring test: if the return addresses repeat with period P, deep chains (D = 48, 49) have no penalty only for P in {1, 2, 4, 8}. Those are exactly the divisors of 8; P = 16 is penalised.
- **beta: RAS capacity = 16 entries.**
  - All returns are predicted correctly up to 16 nested distinct return addresses. The extra cost starts at the 17th: about 11 cycles for the first extra level.
  - Ring test: no penalty only for P in {1, 2, 4, 8, 16}, the divisors of 16.
- Both targets behave like a circular stack: on overflow, the newest entry overwrites the oldest. Deep recursion from a single call site (all return addresses the same) has no per-level penalty, even at depth 129.

## Evidence

Timers were checked first (job 1, `results/ras1/gem5_R1_17978716385688`, runs a_probe_*):
- `rdcycle`, `rdinstret`, `clock_gettime` and `rdtime` all work.
- They scale linearly with loop length.
- `clock_gettime` gives 0.5 ns per cycle (2 GHz). `rdtime` ticks every 10 ns.
- Results were bit-for-bit repeatable: across 5 passes, min = median for nearly every point.

### 1. Depth sweep with distinct return addresses (job 1, ras1)

The chain is `f_0 -> f_1 -> ... -> f_n`, with every call site different. D = n+1 is the number of return addresses outstanding at once, counting the loop's call into `f_0`. The table shows cycles per chain (rdcycle, R = 100, min of 5 passes), the increase over the previous depth, and the same increase measured with clock_gettime (in ns, = cycles/2).

| D | alpha cyc | alpha Δ | beta cyc | beta Δ | alpha Δ (clk, ns) | beta Δ (clk, ns) |
|---|---|---|---|---|---|---|
| 2..8 | 8.1 → 20.2 | +2.0 each | 8.1 → 20.2 | +2.0 each | +1.0 | +1.0 |
| **9** | 33.2 | **+13.0** | 22.2 | +2.0 | +6.5 | +1.0 |
| 10..16 | ... | +13.0 each | ... | +2.0 each | +6.5 | +1.0 |
| **17** | 137.2 | +13.0 | 49.2 | **+13.0** | +6.5 | +6.5 |
| 18..32 | ... | +19.0 each | ... | +19.0 each | +9.5 | +9.5 |
| 33 | ... | +48 (once) | ... | +48 (once) | | |
| 34..129 | ... | +16.0 each | ... | +16.0 each | +8.0 | +8.0 |

- Each predicted level costs 2 cycles.
- On alpha, each level beyond D = 8 adds 11 more cycles. On beta this starts beyond D = 16. That is one return mispredict per extra level, which is what a circular stack of capacity S gives: N − S mispredicts.
- From about D = 18 onward the two targets behave the same (slope changes at D = 18 and D = 33). This happens after both RASes have overflowed, so it is a second effect that does not depend on RAS size (see the caveats).

**Control (same runs, `a_same_clk`, `b_same_clk`):** the same code shape, but recursing from one call site, so all return addresses are identical. The slope stays at exactly +1.0 ns per level from D = 10 all the way to D = 129 on both targets. There are one-time steps of about 5.5 ns at small depths, but no per-level growth. So the extra cost in the main sweep comes from the *contents* of the return addresses, not from stack depth, memory traffic or instruction count.

### 2. Period-P ring test (job 2, `results/ras2/gem5_R1_179787553521012`, a_ring / b_ring)

P functions call each other in a ring, so return addresses repeat with period P. The table shows extra cycles per chain compared with P = 1, at the same depth. A value of 0 or 1 means no mispredicts.

| P | alpha D=21 | alpha D=48 | alpha D=49 | beta D=21 | beta D=48 | beta D=49 |
|---|---|---|---|---|---|---|
| 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| 2 | 1 | 1 | 1 | 1 | 1 | 1 |
| 3 | 166 | 333 | 331 | 118 | 336 | 337 |
| 4 | 1 | 0 | 1 | 1 | 0 | 1 |
| 5..7 | 174–202 | 347–495 | 349–506 | 114–122 | 345–414 | 346–425 |
| **8** | **1** | **0** | **1** | **1** | **0** | **1** |
| 9..15 | 134–210 | 353–507 | 351–518 | 46–123 | 345–420 | 345–431 |
| **16** | 90 | 265 | 262 | **2** | **1** | **1** |
| 17..24 | 146–216 | 440–567 | 442–578 | 58–128 | 401–479 | 412–490 |

- In a circular RAS of size S, once it overflows, each pop reads the address pushed S levels deeper. So the stack keeps predicting correctly only if P divides S.
- The P values with no penalty are {1, 2, 4, 8} on alpha and {1, 2, 4, 8, 16} on beta. That pins S = 8 and S = 16. It does not depend on how D is counted, and it does not depend on fitting a threshold.

### 3. Different code layout (job 2, a_alt / b_alt)

The chain is rebuilt with 64-byte-aligned functions and extra nops.
- **alpha:** still clean up to D = 8 (+2/level). It jumps at D = 9 (+13), then about +19/level.
- **beta:** the big jump is still at D = 17 (+49). For D = 10..16 there is a smaller rise (+8/level).
- That rise on beta is a layout effect, not the RAS: alpha shows the same +6 cycles/level in this layout, added to its RAS mispredicts, from D = 10 on. Job 1's layout and the ring test show no such rise on beta.

## Method and caveats

**Method**
- The test code was hand-written RISC-V assembly, generated by a script: non-tail calls, each frame saving `ra` on the stack.
- Timing used `rdcycle`, cross-checked with `clock_gettime`.
- Each depth had 3 warm-up chains, then R repetitions, with the minimum taken over 5 passes.
- Both targets ran the same binaries.
- Total: 2 jobs, 14 simulations.

**Alternatives ruled out**
- **Stack depth, memory or call count:** ruled out by the same-call-site control, which shows no per-level penalty to depth 129.
- **BTB or i-cache capacity, or code layout:** ruled out because the threshold stays at the same depth in two different layouts. The ring test also uses at most 24 small functions per ring and still separates P = 8 from P = 16 on alpha.
- **A non-circular stack (for example, one that stops pushing when full):** that design would mispredict the first returns after a deep chain no matter what P is. That would not leave P = 8 or P = 16 free of penalty, so it is ruled out.

**Uncertain or unexplained**
- The second regime that both targets share (about +19 cycles/level for D = 18..32, a one-time +48 at D = 33, then +16/level) is not explained. It happens only once mispredicts are present (it is absent in the same-call-site control), and it is the same on both targets. Likely causes are mispredict-recovery or pipeline-queue effects, not RAS size. It does not affect the capacity result.
- The capacity is stated as the number of return addresses the stack can hold and still predict correctly. If the hardware has an extra internal slot that does no useful prediction, it would not show up in these measurements.
