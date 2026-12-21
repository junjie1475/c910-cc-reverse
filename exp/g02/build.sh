#!/bin/bash
set -e
cd "$(dirname "$0")"
riscv64-linux-gnu-gcc -static -O2 -march=rv64gc -DWAITN=262144 -o bp_long bp.c blocks.S
riscv64-linux-gnu-gcc -static -O2 -march=rv64gc -DWAITN=4096 -o bp_short bp.c blocks.S
riscv64-linux-gnu-objdump -d bp_short | grep -A3 '<interf_base>:' 
riscv64-linux-gnu-objdump -d bp_short | grep -c 'bnez' 
