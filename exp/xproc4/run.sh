#!/bin/bash
gcc -O2 -pthread -o bp bp.c -lm || exit 1
B="timeout 150 ./bp"
R=4000
for seed in 77 88; do
 for ch in 16 0; do
  for cfg in "VFIX=1 PAT=1" "VFIX=0 PAT=1" "PAT=0"; do
   eval "export $cfg"; [ "$cfg" = "PAT=0" ] && unset VFIX
   echo "##### MAIN seed=$seed CHUNK=$ch $cfg"
   for m in inline inline_sys thread fork_shared fork_sep exec; do CHUNK=$ch $B $m 32 32 8 $R 2 2 $PAT 0 $seed; done
   CHUNK=$ch $B fork_sep 32 32 8 $R 2 3 $PAT 0 $seed
   CHUNK=$ch $B exec 32 32 8 $R 2 3 $PAT 0 $seed
   CHUNK=$ch $B thread 32 32 8 $R 2 3 $PAT 0 $seed
   for off in 0x10 0x1000 0x10000 0x100000; do CHUNK=$ch $B fork_sep 32 32 8 $R 2 2 $PAT $off $seed; done
   for k in 1 2 32; do CHUNK=$ch $B exec 32 32 $k $R 2 2 $PAT 0 $seed; done
   unset VFIX
  done
 done
done
