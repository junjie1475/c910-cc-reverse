#!/bin/sh
set -e
cd "$(dirname "$0")"
riscv64-linux-gnu-gcc -static -O2 -march=rv64gc -o hist main.c gen.S
