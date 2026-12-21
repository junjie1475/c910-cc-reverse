# R1: RAS capacity

## Answer

- **alpha: RAS capacity = 8 entries**
- **beta: RAS capacity = 16 entries**

Measurement: N nested calls are made, then each return is timed individually. The first 8 (alpha) or 16 (beta)
returns are fast (about 15 cycles including the timer, 0% slow). Every return from the 9th (alpha) or 17th (beta) on
is slow (20 cycles with fixed call sites, 24 with random ones, 100% slow). Likewise the outermost return of an N-deep
chain is predicted for N <= 8 / N <= 16 and mispredicted in 100% of iterations from N = 9 / N = 17.

## Evidence

Job 1: `results/ras1/gem5-o56low_R1_179788649810251/log.txt`. Job 2: `results/ras2/gem5-o56low_R1_179788673215800/log.txt`.

**Per-return time (job 2; N=20 nested calls; mean cycles / % of samples >= 19 cycles; seed 1).** k=1 is the innermost return.

| target | variant | k=7 | k=8 | k=9 | k=10 | k=15 | k=16 | k=17 | k=18 |
|---|---|---|---|---|---|---|---|---|---|
| alpha | fixed call sites (tfix) | 15.0/0 | 15.0/0 | **20.0/100** | 20.0/100 | 20.0/100 | 20.0/100 | 20.0/100 | 20.0/100 |
| alpha | random sites, padded (tpad) | 15.4/0 | 15.3/0 | **24.2/100** | 24.0/100 | 24.0/100 | 24.0/100 | 24.0/100 | 24.0/100 |
| alpha | random sites, unpadded (trnd) | 15.6/3 | 22.0/75 | 24.0/100 | 24.0/100 | 24.0/100 | 24.0/100 | 24.0/100 | 24.0/100 |
| beta | fixed call sites (tfix) | 15.0/0 | 15.0/0 | 15.0/0 | 17.0/0 | 15.0/0 | 15.0/0 | **20.0/100** | 20.0/100 |
| beta | random sites, padded (tpad) | 15.4/0 | 15.3/0 | 15.2/0 | 15.1/0 | 15.4/0 | 15.4/0 | **24.3/100** | 24.0/100 |
| beta | random sites, unpadded (trnd) | 15.3/0 | 15.2/0 | 15.2/0 | 15.1/0 | 15.5/4 | 21.3/67 | 24.0/100 | 24.0/100 |

tpadm (random branches and padding, but one call site) has the same knees as tfix. All 3 seeds per target give the same
knees for tfix, tpad, tpadm and the outermost-return test. In job 1 the tfix knee is also the same for N=48 and N=100,
so it does not depend on chain depth.

**Outermost return only (job 2), N = 1..36, fixed inner chain, caller site random or constant** (identical results):

| target | N=7 | N=8 | N=9 | N=15 | N=16 | N=17 | N=36 |
|---|---|---|---|---|---|---|---|
| alpha | 15.0 | 15.0 | **20.0** | 20.0 | 20.0 | 20.0 | 20.0 |
| beta | 15.0 | 15.0 | 15.0 | 15.0 | 15.0 | **20.0** | 20.0 |

**Whole-chain cycles (job 1, N = 1..72, seed 1).** "fix" = fixed chain with normal returns; "jr" = the same nested calls,
but returning through a non-link register (`jr t2`), so the return does not use the RAS.

| N | 7 | 8 | 9 | 10 | 15 | 16 | 17 | 18 |
|---|---|---|---|---|---|---|---|---|
| alpha fix | 15.2 | 17.2 | **30.5** | 43.2 | 108.2 | 121.5 | 134.2 | 153.4 |
| beta fix | 15.2 | 17.2 | 19.5 | 21.2 | 31.2 | 33.5 | **46.2** | 65.4 |
| jr (both targets) | 15.2 | 17.7 | 19.2 | 21.7 | 31.7 | 33.2 | 35.7 | 41.2 |

The fixed chain costs about 2 cycles per level up to the knee and about 13 or more per level beyond it. The jr control has
no step at 8->9 or 16->17, so BTB, I-cache, store or stack-memory limits do not explain the knees.

## Method and caveats

- Jobs used: 2 of 10. Job 1: 2 seeds per target, plus one N=48 timing run per target. Job 2: 3 seeds per target.
- A chain of N distinct functions is entered so that exactly N calls (including the call from the harness) are followed by
  N returns. `rdcycle` is read after every return. It was checked first: 100,000 nops took 100,206 cycles.
- **Off-by-one discrepancy, investigated.** With random call sites and no padding, the last return that should fit (k=8 / k=16)
  is also often slow. Job 1 alone therefore could be read as 7 / 15. My hypothesis was that calls fetched on the wrong path
  after a mispredicted site-selection branch overwrite the oldest RAS entry. Job 2 put a fence and 96 nops between that branch
  and the call: the k=8 / k=16 slow rate fell to 0% and the knee became exactly 8 / 16, matching the branch-free chains.
  This supports the hypothesis; the exact corruption mechanism was not isolated further.
- The job 1 whole-chain random-site curves (rnd, mrg, flat) are dominated by branch mispredictions, and are not used to locate the knee.
- Job 1's single-call-site recursion (rec) has no knee at 8 / 16, as expected when all the entries hold the same address. It does
  have a one-off step at N=3 on alpha and N=9 on beta. Wrong-path recursive calls overwriting the outermost entry would
  explain this, but I did not test it.
- The jr curve becomes steeper from N=18 to about N=33 on both targets. I did not investigate it; it is the same on both, and
  the per-return knees do not depend on it.
- The occasional 17-cycle returns (e.g. k=6, 10, 14) also occur below the knee and are distinct from the 20/24-cycle level.
- "Capacity" is the number of nested return addresses predicted correctly. A structure with extra entries that can never
  be used for prediction would be indistinguishable from this.
