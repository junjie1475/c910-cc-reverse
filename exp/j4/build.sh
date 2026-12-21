#!/bin/bash
set -e
CC="riscv64-linux-gnu-gcc -static -O2 -march=rv64gc"
$CC -c gen4.S -o gen4.o
$CC grp.c gen4.o -o grp
ls -l grp
