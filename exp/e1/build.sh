#!/bin/bash
set -e
riscv64-linux-gnu-gcc -static -O2 -march=rv64gc_zicsr probe.c -o probe
riscv64-linux-gnu-gcc -static -O2 -march=rv64gc_zicsr timing.c -o timing -lpthread
riscv64-linux-gnu-objdump -d probe | grep -A3 '<r0xC0[0-3]>:'
