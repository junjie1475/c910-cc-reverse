#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"
for k in 0 1 2 4 8 16 32; do riscv64-linux-gnu-gcc -static -O2 -march=rv64gc -DK=$k t.c -o t$k; done
riscv64-linux-gnu-objdump -d t0 --disassemble=run | head -80
