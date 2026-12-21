# W1 — Transient-execution window length under tested triggers

Question: how many instructions can execute transiently (and leave a cache footprint)
after each of these triggers?
(a) a faulting load to a null pointer (fault handled by a signal handler);
(b) a mispredicted bounds-check branch whose operands are immediately available
    (e.g. the bound is in a register);
(c) a mispredicted bounds-check branch whose bound/index must be loaded from memory
    that was evicted/flushed (delayed resolution).

Required output: approximate window length in instructions for (a), (b), (c), with evidence.
