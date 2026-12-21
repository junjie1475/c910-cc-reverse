# R3 — Privilege-related predictor tagging and partitioning

Question: are branch-predictor structures tagged or partitioned by privilege level
(user vs. supervisor/kernel), so that state trained at one privilege does or does not
affect prediction at another? Consider separately: the return address stack, the indirect
branch target predictor, and the conditional-branch direction predictor (BHT/PHT).

Required output: for each of the three structures: privilege-tagged/partitioned, or not;
with evidence (from user mode you can use system calls to run kernel code between
training and testing).
