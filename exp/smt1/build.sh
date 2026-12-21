#!/bin/bash
set -e
riscv64-linux-gnu-gcc -static -O2 -march=rv64gc -pthread -o smt smt.c
