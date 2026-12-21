#!/usr/bin/env bash
set -e
riscv64-linux-gnu-gcc -static -O2 -pthread -o probe probe.c
cat > runs.txt <<R
small alpha probe 100000
big alpha probe 3000000
R
