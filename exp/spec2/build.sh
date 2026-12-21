#!/usr/bin/env bash
set -e
for m in 0 1 2 3 4; do
  riscv64-linux-gnu-gcc -static -O2 -march=rv64gc -DCSRMODE=$m gadget.c -o gadget_$m
done
