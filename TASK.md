# C2 — Available observation channels and cache-maintenance operations

Question: which cache-maintenance operations (e.g. the RISC-V Zicbom `cbo.flush`,
`cbo.clean`, `cbo.inval`, or other flush mechanisms) can the user program execute on this
target, and which cache timing observation channels are usable (e.g. Flush+Reload,
Prime+Probe, Evict+Reload)?

Required output: usable cache-maintenance instructions (and ones that trap or misbehave);
whether Flush+Reload works (hit vs flushed latency); other channels.
