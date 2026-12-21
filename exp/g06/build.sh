#!/bin/bash
set -e
cd "$(dirname "$0")"
CC="riscv64-linux-gnu-gcc -static -O2 -march=rv64gc -DRVC -DREWARM -DWAITN=4096"
$CC -DIPAD=0 -DISTRIDE=16 -o i16 bp.c blocks.S
$CC -DIPAD=1 -DISTRIDE=20 -o i20 bp.c blocks.S
$CC -DIPAD=0 -DIRVC -DISTRIDE=12 -o i12 bp.c blocks.S
$CC -DIPAD=3 -DIRVC -DISTRIDE=18 -o i18 bp.c blocks.S
for b in i16 i20 i12 i18; do echo "== $b"; riscv64-linux-gnu-objdump -d $b | grep -A12 '<interf_base>:'; riscv64-linux-gnu-objdump -d $b | grep -B3 -A3 'interf_base+0x' | tail -8; done
