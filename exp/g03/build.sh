#!/bin/bash
set -e
cd "$(dirname "$0")"
CC="riscv64-linux-gnu-gcc -static -O2 -march=rv64gc"
$CC -DWAITN=4096 -DRVC -o d_rvc_norw bp.c blocks.S
$CC -DWAITN=4096 -DRVC -DREWARM -o d_rvc_rw bp.c blocks.S
$CC -DWAITN=4096 -o d_norvc_norw bp.c blocks.S
$CC -DWAITN=4096 -DREWARM -o d_norvc_rw bp.c blocks.S
$CC -DWAITN=4096 -DPAD=1 -o d_pad1_norw bp.c blocks.S
$CC -DWAITN=4096 -DPAD=4 -o d_pad4_norw bp.c blocks.S
$CC -DWAITN=262144 -DRVC -DREWARM -o long_rvc_rw bp.c blocks.S
for b in d_rvc_norw d_norvc_norw d_pad1_norw d_pad4_norw; do echo "== $b"; riscv64-linux-gnu-objdump -d $b | grep -A10 '<probe_block>:'; riscv64-linux-gnu-objdump -d $b | grep -A6 '<interf_base>:'; done
