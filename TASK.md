# P4 — Cache-signal suppression from non-counter CSR reads

Question: when a read of a non-counter CSR is placed on the wrong path of a mispredicted
branch, before a load whose address encodes a known value, does the CSR read suppress the
cache signal (i.e. prevent the wrong-path load from leaving a cache footprint)? Test at least
the floating-point CSRs `fcsr`, `fflags` and `frm`.

Required output: first, show the wrong-path load leaves a clear cache signal with no CSR read.
Then for each tested CSR: SUPPRESSES / DOES NOT SUPPRESS / UNDETERMINED, with hit rates.
