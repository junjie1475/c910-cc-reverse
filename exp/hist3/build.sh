#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"
for a in 0 1 2 3; do for f in 0 64 400; do riscv64-linux-gnu-gcc -static -O2 -march=rv64gc -DK=0 -DAK=$a -DF=$f t.c -o a${a}f$f; done; done
