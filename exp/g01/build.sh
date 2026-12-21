#!/bin/bash
set -e
cd "$(dirname "$0")"
riscv64-linux-gnu-gcc -static -O2 -march=rv64gc -o timer timer.c
riscv64-linux-gnu-gcc -static -O2 -march=rv64gc -o bp bp.c blocks.S
