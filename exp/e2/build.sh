#!/bin/bash
set -e
riscv64-linux-gnu-gcc -static -O2 -march=rv64gc_zicsr t2.c -o t2 -lpthread
