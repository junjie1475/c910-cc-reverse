#!/bin/bash
set -x
python3 gen.py kern.S.check ktab.h.check && cmp kern.S kern.S.check && cmp ktab.h ktab.h.check && echo gen-consistent
gcc -O2 -o probe probe.c kern.S || exit 1
./probe
