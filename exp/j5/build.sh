#!/bin/sh
set -e
riscv64-linux-gnu-gcc -static -O2 -march=rv64gc -o main main.c
