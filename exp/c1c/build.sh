#!/bin/bash
set -e
cd "$(dirname "$0")"
riscv64-linux-gnu-gcc -static -O2 -march=rv64gc -o probe probe.c
riscv64-linux-gnu-gcc -static -O2 -march=rv64gc -pthread -o probe3 probe3.c
: > runs.txt
for i in $(seq 3 31); do echo "hpm$i alpha probe hpm $i $i" >> runs.txt; done
echo "clkint alpha probe3 clk" >> runs.txt
echo "thrclk alpha probe3 thr" >> runs.txt
echo "cyc_repeat alpha probe cyc" >> runs.txt
