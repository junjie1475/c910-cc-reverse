#!/bin/bash
set -x
uname -a
gcc --version | head -1
nproc
cat /proc/sys/kernel/perf_event_paranoid
python3 gen.py kern.S.check && cmp kern.S kern.S.check && echo gen-consistent
gcc -O2 -o probe probe.c kern.S || exit 1
./probe > $OUT/unpriv.txt 2>&1; head -8 $OUT/unpriv.txt
if grep -q "perf brmiss ok" $OUT/unpriv.txt; then cat $OUT/unpriv.txt; else sudo ./probe; fi
