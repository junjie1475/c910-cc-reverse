#!/bin/bash
set -e
cd "$(dirname "$0")"
riscv64-linux-gnu-gcc -static -O2 -march=rv64gc -o bp2 bp2.c
riscv64-linux-gnu-objdump -d bp2 | awk '/<kern>:/,/ret/'
