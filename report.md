# C4: SMT support per physical core (gem5 target `alpha`)

## Answer

- **Hardware threads per core: 1 (no SMT).**
- The program can have at most **2 hardware contexts** at the same time. A third `pthread_create` fails with EAGAIN; this was seen twice. Those 2 contexts behave as **2 separate physical cores with 1 thread each**, not as 2 SMT siblings on one core. When both threads run at once, neither slows down at all (within about 0.1%). I tested every resource that SMT siblings would have to share: issue/execute bandwidth (6 IPC per thread), the integer divider, the FP divider and L1D capacity. In each case a single-thread control shows the resource is already the bottleneck for one thread, so a shared core would have to slow each thread by about 2x (5.6x for the L1D test).
- Number of cores visible to the program: 2. getcpu reports cpu0 and cpu1. Clock: 2 GHz.

## Evidence

Result directories:
- J1 = `results/c4a/gem5_C4_179787166025021`
- J2 = `results/c4b/gem5_C4_179787175227341`. This job failed to build/run: nested-function trampolines needed syscall 259, which the simulator does not support. No data.
- J3 = `results/c4b/gem5_C4_179787180420323`
- J4 = `results/c4c/gem5_C4_179787187812765`

### 1. Number of hardware contexts
| test | result | job |
|---|---|---|
| sched_getaffinity mask | `0x03`, i.e. 2 CPUs | J1 |
| keep threads alive by blocking in futex, add threads until creation fails (default stacks) | 2nd extra thread fails with EAGAIN, so 2 threads total | J1 |
| same with 64 KB stacks | fails at the 2nd extra thread, so 2 total | J4 |
| control: create and join 10 threads one after another (64 KB stacks) | 10/10 succeed | J4 |

The control shows the limit is on the number of *concurrent* contexts, not on memory or stack space.

### 2. Is the timer sound?
Over a 1.6M dependent-add loop, `clock_gettime` gave 800,020 ns and `rdcycle` gave 1,600,126 cycles, which is exactly 2 cycles per ns. `rdinstret` matched the instruction count exactly (J1). `rdtime` ticks at 1/100 of the ns rate. In every pair run, the overlap computed from global `clock_gettime` start/end stamps was ≥ 97% of each run's duration, so the two threads really did run at the same time.

### 3. Contention between the 2 contexts
Each round runs t0 alone, t1 alone, both together, then each alone again. Times are in cycles (ns × 2).

| workload | solo t0 / t1 (repeat) | **pair t0 / t1** | 1-thread saturation control | job |
|---|---|---|---|---|
| ilp: 8 independent add chains, 18 instr/iter, 20k iter | 60,168 / 60,139 | **60,162 / 60,139** | 6.0 IPC; 2x work takes 120,081 (2.00x) | J1, J3 |
| ilp, 50k iter | 200,151 / 200,132 | **200,150 / 200,140** | — | J4 |
| lat: dependent adds, 20k iter | 320,181 / 320,138 | **320,175 / 320,146** | (latency-bound, a negative control) | J3 |
| div: 4 independent `div` per iter, 5k iter | 200,177 / 200,167 | **200,179 / 200,175** | 10 cycles/div even though the divs are independent; 2x work takes 400,082 (2.00x) | J3 |
| div, 3k iter | 120,180 / 120,164 | **120,179 / 120,170** | — | J4 |
| fdiv: 4 independent `fdiv.d` per iter, 5k iter | 120,192 / 120,154 | **120,214 / 120,182** | 6 cycles/fdiv; 2x work takes 240,093 (2.00x) | J3 |
| fdiv, 8k iter | 192,175 / 192,168 | **192,184 / 192,186** | — | J4 |

- **Issue width.** One thread with 8 independent chains reaches only 6 IPC, so about 6 IPC is the most one core can sustain. Two threads together sustain 6 + 6 = 12 IPC. Siblings sharing one core's front end and issue stage could not do that.
- **Dividers.** One thread with 4 independent divides is held to one divide per 10 cycles (one per 6 cycles for fdiv). That figure is the whole divider throughput of a core: out-of-order issue would already use a second unit if the core had one. Two threads together get twice that throughput, so each has its own divider.

### 4. L1D sharing (pointer chase, 64 B lines, random order)
Single-thread sweep (J4), in load-to-use cycles:

| footprint (KB) | 4–48 | 64 | 96–1024 | 2048 | 4096 |
|---|---|---|---|---|---|
| cycles/load | 3.0 | 7.4 | 17.0 | 17–19 | 144–164 |

So the private L1D is between 48 and 64 KB (the 64 KB point is a partial miss), and the next level is about 17 cycles out to at least 1 MB.

| test (J4) | result |
|---|---|
| one thread, 48 KB chain | 150,115 cy per 50k loads (3 cy/load) |
| **positive control**: one thread running two 48 KB chains interleaved (96 KB combined) | 1,000,022 cy per 50k load pairs, i.e. both chains miss L1 |
| **two threads, 48 KB chain each (96 KB combined)** | **pair: 150,213 / 150,262 cy, same as solo (150,200 / 150,262)** |
| two threads, 16/24/32 KB each | pair equals solo (150,199 / 150,190) |
| two threads, 128 or 256 KB each (both miss L1) | pair equals solo (850,261 / 850,269), so no measurable contention in the shared outer cache either |

If the two contexts shared an L1D, the 48 KB + 48 KB pair would behave like the positive control and run at about 17 cycles/load. Each thread actually kept 3 cycles/load, so each context has its own L1D.

### 5. Cache-line ping-pong between the 2 threads (supporting evidence only)
The round trip is 57.7 / 56.1 cycles (N = 2000 and 5000; J3, J4), so about 28 cycles one way. That is well above the 3-cycle L1 hit and above the 17-cycle next-level latency. This fits a line moving between private L1s, not within a shared L1. It is not conclusive on its own because I have no measurement of what a same-core transfer would cost.

## Method and caveats

**Method.** One static pthread binary in several modes (`exp/c4a`, `exp/c4b`, `exp/c4c`, file `smt.c`):
- I counted the maximum number of concurrent threads, using threads that block in futex so they use no pipeline resources.
- Contention: thread t0 is the main thread on cpu0 and t1 is on cpu1. They use `pthread_barrier`, which is futex-based, so a thread with no work waits without spinning. I ran solo/pair/solo rounds with hand-written asm kernels. The measured region is bracketed by `rdcycle` and `clock_gettime`.
- Every kernel that can saturate a resource came with a single-thread control. That control shows the kernel already saturates the resource (doubling the work doubles the time, and wider ILP gives no gain), so sharing would have been visible.
- The compute kernels were repeated in two jobs with different iteration counts, and solo runs were repeated before and after the pair runs. Results agree to within about 0.1%.

**Alternatives ruled out.**
- Thread creation failing for memory/stack reasons: smaller stacks give the same limit, and sequential create/join works.
- The threads not actually running at the same time: the measured overlap is ≥ 97%.
- Kernels too light to show contention: the single-thread saturation controls rule this out.
- A timer artefact: `rdcycle` and `clock_gettime` agree exactly at 2:1.

**Caveats.**
- `rdcycle` absolute values on the two contexts are almost identical (for example 292,098 vs 292,096). It seems to count global simulated cycles, idle ones included, so it cannot tell siblings from separate cores. I did not use it for that.
- getcpu reporting cpu0/cpu1 is only what the simulator's syscall emulation returns, so it is supporting evidence only.
- The program can only see contexts that the simulator lets `clone` use. If the hidden machine had more cores or contexts that were not offered to this process, I cannot observe them. Within what this program can observe, there are 2 single-thread cores.
- A "core" with 2 contexts and fully duplicated pipeline, divider and L1 resources would also fit the data. However, such a core shares nothing, so it is functionally 2 cores, and nothing in the data points to SMT.

Jobs used: 4 of 10 (one of them, J2, failed with a build/runtime error and gave no data).
