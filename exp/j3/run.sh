#!/bin/bash
set -x
gcc -O2 -o ijt ijt.c ij_asm.S && ./ijt && ./ijt
gcc -O2 -o rassweep rassweep.c bench_asm.S && ./rassweep
sudo sysctl -w net.core.bpf_jit_enable=1
gcc -O2 -o xpriv xpriv.c && sudo OUT=$OUT ./xpriv
sudo sysctl -w net.core.bpf_jit_enable=0
for f in $OUT/p2call*.bin; do A=$(basename $f .bin); A=${A##*_}; objdump -D -b binary -m riscv:rv64 --adjust-vma=0x$A $f | head -80; done
for f in $OUT/p1dir*.bin; do A=$(basename $f .bin); A=${A##*_}; objdump -D -b binary -m riscv:rv64 --adjust-vma=0x$A $f | head -40; objdump -D -b binary -m riscv:rv64 --adjust-vma=0x$A $f | tail -30; done
