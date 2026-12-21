# C1 — Availability of user-mode timing and counter interfaces

Question: which timing and counter interfaces work from the user program: the `cycle`,
`time` and `instret` counter CSRs (rdcycle/rdtime/rdinstret), hpmcounters, and
`clock_gettime`? Do they return plausible, monotonic, usable values at useful resolution?

Required output: for each interface: works / traps / returns unusable values; resolution and
rates, with evidence.
