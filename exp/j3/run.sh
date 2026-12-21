#!/bin/bash
set -x
gcc-12 -O2 -DVH='"vA.h"' -o benchA main.c kA.S 2>&1 | head -30
gcc-12 -O2 -DVH='"vB.h"' -o benchB main.c kB.S 2>&1 | head -30
./benchA 1000000 3 2>&1 | tee $OUT/j3A.txt
./benchB 200000 2 2>&1 | tee $OUT/j3B.txt
