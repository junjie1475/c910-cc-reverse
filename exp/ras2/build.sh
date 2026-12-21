#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"
bash gen.sh
riscv64-linux-gnu-gcc -static -O2 -march=rv64gc -o ras ras.c chain.S
