#!/bin/bash
set -e
cd "$(dirname "$0")"
CC="riscv64-linux-gnu-gcc -static -O2 -march=rv64gc_zicsr_zifencei -pthread main.c blocks.S"
for n in 1 8 64 1024; do
$CC -DSLOT_N=$n -DSLOT_NR=172 -DSLOT_INS=nop -o nop_$n
$CC -DSLOT_N=$n -DSLOT_NR=172 -DSLOT_INS=fence.i -o fencei_$n
$CC -DSLOT_N=$n -DSLOT_NR=172 "-DSLOT_INS=fence rw,rw" -o fence_$n
$CC -DSLOT_N=$n -DSLOT_NR=172 -DSLOT_INS=ecall -o getpid_$n
$CC -DSLOT_N=$n -DSLOT_NR=124 -DSLOT_INS=ecall -o yield_$n
done
