#!/bin/bash
set -x
uname -a; nproc; gcc-12 --version | head -1
gcc-12 -O2 -o bench main.c kernels.S 2>&1 | head -30
./bench 1000000 3 2>&1 | tee $OUT/j2.txt
