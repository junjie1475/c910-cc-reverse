#!/usr/bin/env bash
set -e
riscv64-linux-gnu-gcc -static -O2 -march=rv64gc cal.c -o cal
