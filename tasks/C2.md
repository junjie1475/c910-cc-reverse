# C2 — Available observation channels and cache-maintenance operations

Question: which cache-maintenance operations (flush/clean/invalidate of a data cache line)
can an unprivileged user-mode program execute on this processor, and which cache timing
observation channels are usable from user mode (e.g. Flush+Reload, Prime+Probe,
Evict+Reload)?

Required output: list of usable user-mode cache-maintenance instructions (and ones that
trap); whether Flush+Reload works (hit vs. flushed latency distributions); other channels.
