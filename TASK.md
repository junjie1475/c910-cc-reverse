# C5 — Presence of a memory-dependence predictor

Question: does the CPU have a memory-dependence predictor, i.e. does it speculatively execute
loads ahead of older stores with unresolved addresses and then learn to stop doing so for
load/store pairs that conflicted?

Required output: memory-dependence prediction present yes/no (and observed behaviour), with
evidence.
