#!/bin/bash
uname -r; cat /proc/sys/kernel/perf_event_paranoid
gcc -O2 -pthread -o bp bp.c -lm || exit 1
B="timeout 150 ./bp"
R=5000
for seed in 33 44; do
 echo "##### SET A: random pattern, victim pattern random per round, seed $seed"
 for m in inline thread fork_shared fork_sep exec; do $B $m 64 32 8 $R 2 2 0 0 $seed; done
 $B fork_sep 64 32 8 $R 2 3 0 0 $seed
 $B fork_sep 64 32 8 $R 2 2 0 0x1000 $seed
 $B fork_sep 64 32 8 $R 2 2 0 0x40 $seed
 echo "##### SET B: victim always all-not-taken (VFIX=1 PAT=1), seed $seed"
 for m in inline inline_sys thread fork_shared fork_sep exec; do VFIX=1 $B $m 64 32 8 $R 2 2 1 0 $seed; done
 VFIX=1 $B fork_sep 64 32 8 $R 2 3 1 0 $seed
 VFIX=1 $B exec 64 32 8 $R 2 3 1 0 $seed
 VFIX=1 $B fork_sep 64 32 8 $R 2 2 1 0x1000 $seed
 VFIX=1 $B fork_sep 64 32 8 $R 2 2 1 0x40 $seed
 VFIX=1 $B fork_sep 64 32 1 $R 2 2 1 0 $seed
 echo "##### SET C: victim always all-taken (VFIX=0 PAT=1), seed $seed"
 for m in inline fork_sep exec; do VFIX=0 $B $m 64 32 8 $R 2 2 1 0 $seed; done
 VFIX=0 $B fork_sep 64 32 8 $R 2 3 1 0 $seed
 VFIX=0 $B fork_sep 64 32 8 $R 2 2 1 0x1000 $seed
done
