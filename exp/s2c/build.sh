#!/bin/sh
set -e
riscv64-linux-gnu-gcc -static -O2 -march=rv64gc -mabi=lp64d -o main main.c blocks.S ras.S
