#!/bin/bash
gcc-12 -O2 -o p p.c || exit 1
objdump -d p | awk '/<kpathc>:/,/ret/' | head -60
for s in 11 12 13; do echo "=== seed $s cpu $(( s % 4 ))"; taskset -c $(( s % 4 )) ./p $s | tee $OUT/p_$s.txt; done
gcc-14 -O2 -o p14 p.c && { echo "=== gcc-14 build seed 14 cpu 2"; taskset -c 2 ./p14 14 | tee $OUT/p14.txt; }
