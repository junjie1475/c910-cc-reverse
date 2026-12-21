#!/bin/bash
set -e
CC="riscv64-linux-gnu-gcc -static -O2 -march=rv64gc"
$CC -c gen5.S -o gen5.o
$CC grp.c gen5.o -o grp
$CC -c bpgen.S -o bpgen.o
$CC bp.c bpgen.o -o bp
ls -l grp bp
riscv64-linux-gnu-nm bp | grep -E " pair_[0-9]+_32(_A|_B|_loop|_padB|_tail)?$" | sort
