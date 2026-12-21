#!/bin/bash
set -e
cd "$(dirname "$0")"
riscv64-linux-gnu-gcc -static -O2 -o b b.c
NS="1 8 64 128 256 384 512 768 1024 1536 2048 3072 4096 6144 8192 12288 16384 24576 32768"
: > runs.txt
for s in 2 4 8 16 32 64; do echo "c$s alpha b c $s 0 4 4 $NS" >> runs.txt; done
for s in 4 8 16 32 64; do echo "j$s alpha b j $s 0 4 4 $NS" >> runs.txt; done
for s in 8 16; do echo "b$s alpha b b $s 0 4 4 $NS" >> runs.txt; done
echo "n4 alpha b n 4 0 4 4 $NS" >> runs.txt
for d in 512 1024 2048 4096 8192 16384 32768 65536; do for j in 0 1; do
echo "x$d.$j alpha b j $d $j 6 6 1 2 3 4 5 6 8 9 10 12 16 17 20 24 32 33 40 64" >> runs.txt; done; done
