# S2 — Software control and clearing of predictor state

Question: can software control, invalidate, or clear branch-predictor state (direction
predictor/BHT, indirect target predictor, BTB, including any first-level BTB)? Through
which mechanism and at which privilege level? Which software actions observably restore
the predictors to a cold state and which do not?

Required output: mechanism(s) and required privilege; which predictor structures they
affect; which tested user-reachable actions do or do not clear state; with evidence.
