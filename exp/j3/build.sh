#!/bin/bash
set -e
CC="riscv64-linux-gnu-gcc -static -O2 -march=rv64gc"
$CC -c gen3.S -o gen3.o
$CC alias.c gen3.o -o alias
ls -l alias
