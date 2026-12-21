#!/bin/bash
set -e
CC="riscv64-linux-gnu-gcc -static -O2 -march=rv64gc"
$CC -c bpgen2.S -o bpgen2.o
$CC hist.c bpgen2.o -o hist
$CC alias.c bpgen2.o -o alias
$CC mt2.c bpgen2.o -o mt2 -pthread
$CC fk2.c bpgen2.o -o fk2
ls -l hist alias mt2 fk2
