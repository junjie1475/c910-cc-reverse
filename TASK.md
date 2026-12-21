# R4 — Direction-predictor state persistence across address spaces / process switches

Question: does conditional-branch direction-predictor state trained by one process persist
across a context switch and influence the prediction of a branch (at the same virtual
address) in a different process / address space on the same core?

Required output: yes (training crosses address spaces) / no, with evidence.
