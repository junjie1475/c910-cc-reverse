# S2 — Software control and clearing of predictor state

Question: can the user program clear or reset trained branch-predictor state (direction
predictor, BTB, indirect predictor, return stack)? Which user-reachable actions observably
restore the predictors to a cold state and which do not? Test at least: `fence.i` (executed 1,
8 and 64 times), `fence rw,rw`, `nop` sequences, and system calls.

Required output: which tested actions fully clear, partially disturb, or do not affect trained
direction-predictor state (and other structures if measured); with evidence.
