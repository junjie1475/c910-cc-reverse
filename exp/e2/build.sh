#!/bin/bash
set -e
cd "$(dirname "$0")"
riscv64-linux-gnu-gcc -static -O2 -o b b.c
: > runs.txt
r(){ echo "$1 alpha b $2 $3 $4 8 8 $5" >> runs.txt; }
F="1 2 3 4 5 6 7 8 10 12 14 16 20 24 32 48 64 96 128 160 192 224 240 248 252 256 260 264 272 288 320 352 384 416 448 480 496 512 528 544 576 640 768 1024"
G="8 32 64 128 192 224 240 248 256 264 272 288 320 384 448 512 640 1024 2048 4096"
r c2 c 2 0 "$F"; r c2o64 c 2 64 "$F"; r c2o338 c 2 338 "$F"
r c4 c 4 0 "$F"; r c8 c 8 0 "$F"
for s in 6 10 14 18 34 66; do r c$s c $s 0 "$G"; done
for s in 6 10 18 34; do r b$s b $s 0 "$G"; done
for s in 6 10 18; do r j$s j $s 0 "$G"; done
for s in 10 14 18 34; do r r$s r $s 0 "1 2 4 $G"; done
for s in 64 128 192 256 320 384 448 508 510 512 514 516 640 768 1022 1024 1026 1536 2046 2048 2050 4096 131072 524288; do r p$s j $s 0 "2 3 4"; done
