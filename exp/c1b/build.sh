#!/bin/bash
set -e
cd "$(dirname "$0")"
riscv64-linux-gnu-gcc -static -O2 -march=rv64gc -pthread -o probe2 probe2.c
