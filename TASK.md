# R2 — RAS overflow and empty-stack behaviour

Question: (a) when the call depth exceeds the RAS capacity, what happens to the stored
entries (e.g. the oldest entries are overwritten circularly, new pushes are dropped,
or the stack is reset)? (b) when more returns execute than there are valid entries
(underflow / empty RAS), what does the front end predict as the return target: does it
fall back to the BTB / an indirect predictor, speculate straight-line past the ret, use a
stale entry, or something else?

Required output: overflow policy; underflow behaviour (fallback to BTB yes/no,
straight-line speculation yes/no), with evidence.
