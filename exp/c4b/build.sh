#!/bin/bash
set -e
cd "$(dirname "$0")"
riscv64-linux-gnu-gcc -static -O2 -march=rv64gc -pthread -Wl,-z,noexecstack -o smt smt.c
