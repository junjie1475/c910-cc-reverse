#!/bin/bash
set -e
cd "$(dirname "$0")"
CC="riscv64-linux-gnu-gcc -static -O2 -march=rv64gc -DRVC -DREWARM"
$CC -DWAITN=262144 -o bp_long bp.c blocks.S
$CC -DWAITN=4096 -o bp_short bp.c blocks.S
riscv64-linux-gnu-objdump -d bp_short | grep -A12 '<probe_block>:'
