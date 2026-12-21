#!/bin/bash
set -x
uname -a; nproc
gcc-12 -O2 -o ras main.c chain.S || exit 1
objdump -d ras | grep -A6 '<C94>:' | head
taskset -c 2 ./ras asc
taskset -c 3 ./ras desc
taskset -c 1 ./ras asc
