#!/bin/bash
set -e
cd "$(dirname "$0")"
python3 gen.py > ch.S
riscv64-linux-gnu-gcc -static -O2 -ffixed-s10 -march=rv64gc -o ras2 main.c ch.S
