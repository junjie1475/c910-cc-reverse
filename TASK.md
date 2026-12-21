# R9 — Predictor indexing, aliasing, and cross-context interference

Question: how is direction-predictor state indexed and shared? Specifically: (a) is branch
history private to each core or shared across cores; (b) do different branches alias into a
finite set of index entries (and how); (c) does training in one address space interfere with
prediction in another address space?

Required output: answers to (a), (b), (c), with evidence.
