#!/bin/bash
gcc -O2 -pthread -o bp bp.c -lm || exit 1
B="timeout 150 ./bp"
R=4000
echo "##### CAL: inline, chunk sweep"
for ch in 0 16 32 64 128; do
  for vf in 1 0; do CHUNK=$ch VFIX=$vf $B inline 32 32 8 $R 2 2 1 0 7; done
  CHUNK=$ch $B inline 32 32 8 $R 2 2 0 0 7
done
for seed in 55 66; do
 for ch in 32 64; do
  for cfg in "VFIX=1 PAT=1" "VFIX=0 PAT=1" "PAT=0"; do
   eval "export $cfg"; [ "$cfg" = "PAT=0" ] && unset VFIX
   echo "##### MAIN seed=$seed CHUNK=$ch $cfg"
   for m in inline thread fork_shared fork_sep exec; do CHUNK=$ch $B $m 32 32 8 $R 2 2 $PAT 0 $seed; done
   CHUNK=$ch $B fork_sep 32 32 8 $R 2 3 $PAT 0 $seed
   CHUNK=$ch $B exec 32 32 8 $R 2 3 $PAT 0 $seed
   for off in $ch 0x1000 0x10000 0x100000; do CHUNK=$ch $B fork_sep 32 32 8 $R 2 2 $PAT $off $seed; done
   unset VFIX
  done
 done
done
