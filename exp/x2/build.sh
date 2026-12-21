#!/bin/sh
set -e
cd "$(dirname "$0")"
riscv64-linux-gnu-gcc -static -O2 -march=rv64gc -o xm main.c gen.S
ls -la xm
