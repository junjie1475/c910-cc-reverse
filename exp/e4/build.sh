#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"
for v in 0_0_0_0_0 0_3_0_0_0 0_9_0_0_0 0_0_1_0_0 0_0_6_0_0 0_0_40_0_0 0_3_6_0_0 0_3_40_0_0 0_9_40_0_0 0_0_6_0_1 0_0_40_0_1 0_3_40_0_1 0_0_6_1_0 0_0_40_1_0 0_3_40_1_0 0_0_40_1_1 0_3_40_1_1 0_0_0_1_0 0_0_0_2_0 1_0_0_0_0 1_0_6_0_0 1_1_0_0_0 1_7_0_0_0 1_8_0_0_0; do IFS=_ read a b c d e <<< "$v"
riscv64-linux-gnu-gcc -static -O2 -march=rv64gc m.c t.S -DPAD -Wl,-e,mystart -DVPUSH=$a -DVPRE=$b -DVTRAIN=$c -DVJR=$d -DVBR=$e -o s_$v; done
riscv64-linux-gnu-objdump -d s_0_3_40_0_0 | grep -A60 '<mystart>:'
