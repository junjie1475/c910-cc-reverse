#!/bin/bash
set -e
cd "$(dirname "$0")"
riscv64-linux-gnu-gcc -static -O2 -fno-ipa-icf -march=rv64gc -o md2 md2.c
