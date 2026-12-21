#!/bin/sh
set -e
CC="riscv64-linux-gnu-gcc -static -O2 -march=rv64gc -mabi=lp64d"
$CC -o probe probe.c
$CC -o main main.c blocks.S
riscv64-linux-gnu-objdump -d main | grep -A3 '<do_action>:' | head -5
