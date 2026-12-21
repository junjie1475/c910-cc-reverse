#!/bin/bash
# platform identification only (no cache params used as evidence)
uname -a; nproc; grep -m3 -E 'model name|uarch|isa' /proc/cpuinfo || true
gcc -O2 -pthread -o bp bp.c || exit 1
B="timeout 120 ./bp"
R=4000
for seed in 11 22; do
 for H in 0 8 32; do $B inline 64 $H 8 $R 2 2 0 0 $seed; done
 $B inline 64 32 8 $R 2 2 1 0 $seed
 $B inline_sys 64 32 8 $R 2 2 0 0 $seed
 $B thread 64 32 8 $R 2 2 0 0 $seed
 $B fork_shared 64 32 8 $R 2 2 0 0 $seed
 $B fork_sep 64 32 8 $R 2 2 0 0 $seed
 $B fork_sep 64 32 8 $R 2 2 1 0 $seed
 $B exec 64 32 8 $R 2 2 0 0 $seed
 $B fork_sep 64 32 8 $R 2 3 0 0 $seed
 $B thread 64 32 8 $R 2 3 0 0 $seed
 $B fork_sep 64 32 8 $R 2 2 0 0x40 $seed
 $B fork_sep 64 32 8 $R 2 2 0 0x1000 $seed
 $B fork_sep 64 32 8 $R 2 2 0 0x400000 $seed
 $B fork_sep 64 32 1 $R 2 2 0 0 $seed
done
echo "=== SUMMARY LINES"
