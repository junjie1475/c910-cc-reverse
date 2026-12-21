#!/bin/bash
set -e
CC="riscv64-linux-gnu-gcc -static -O2 -march=rv64gc"
$CC -c bpgen.S -o bpgen.o
$CC probe.c -o probe
$CC bp.c bpgen.o -o bp
$CC thr.c -o thr -pthread
$CC mt.c bpgen.o -o mt -pthread
$CC fk.c bpgen.o -o fk
ls -l probe bp thr mt fk
