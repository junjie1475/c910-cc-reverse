#!/bin/bash
set -e
cd "$(dirname "$0")"
riscv64-linux-gnu-gcc -static -O2 -march=rv64gc -o timers timers.c
riscv64-linux-gnu-gcc -static -O2 -march=rv64gc -o ras ras.c ras.S ras2.S
