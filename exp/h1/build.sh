#!/bin/bash
set -e
cd "$(dirname "$0")"
riscv64-linux-gnu-gcc -static -O2 -march=rv64gc -o bp bp.c
riscv64-linux-gnu-objdump -d bp | awk '/<m3>:/,/ret/' | head -60
