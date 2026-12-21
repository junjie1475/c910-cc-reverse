# P1 — Cache-signal suppression by tested instructions and transient-window type

Question: when a tested instruction is placed between the transient-window trigger and a
secret-dependent load, does it suppress the observable cache signal (i.e. stop the
transient load from leaving a cache footprint)?

Transient-window type to test: a fault-triggered window (a load or store that faults,
e.g. to an unmapped/null address, with the fault handled by a signal handler), followed
by a transient load whose address encodes a known value.

Tested instructions (each alone, placed after the faulting access and before the encoding load):
fence rw,rw; fence r,r; fence r,w; fence w,r; fence w,w; fence.tso; fence.i;
lr.d (to a valid address); rdcycle (counter CSR read); rdtime (counter CSR read).

Required output: first, establish that the window without any barrier gives a clear cache
signal. Then, for each tested instruction: SUPPRESSES / DOES NOT SUPPRESS / UNDETERMINED,
with hit rates versus the no-barrier baseline.
