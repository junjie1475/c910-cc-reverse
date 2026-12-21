#!/bin/bash
set -x
uname -a; nproc
gcc-12 --version | head -1
gcc-12 -O2 -o w1 w1.c gadgets.S helpers.S || exit 1
cat /proc/sys/kernel/perf_user_access 2>/dev/null
time ./w1 300 2
