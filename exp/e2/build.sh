#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"
G="riscv64-linux-gnu-gcc -static -O2 -march=rv64gc m.c t.S"
$G -o t
$G -DPAD -o tp
b(){ $G -DPAD -Wl,-e,mystart -DVPUSH=$1 -DVPRE=$2 -DVTRAIN=$3 -DVJR=$4 -o s_$1_$2_$3_$4; }
b 0 0 0 0; b 0 0 6 0; b 0 3 0 0; b 0 3 6 0; b 0 9 0 0; b 0 20 6 0
b 1 0 0 0; b 1 0 6 0; b 1 1 0 0; b 1 1 6 0; b 1 8 0 0; b 0 0 6 1; b 0 0 0 1
riscv64-linux-gnu-objdump -d s_0_3_6_0 | grep -A60 '<mystart>:'
