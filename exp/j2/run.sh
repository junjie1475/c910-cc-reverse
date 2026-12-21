#!/bin/bash
set -x
gcc -O2 -o ident ident.c bench_asm.S ident_asm.S dch_asm.S && ./ident
cat /proc/sys/net/core/bpf_jit_enable /proc/sys/net/core/bpf_jit_harden /proc/sys/net/core/bpf_jit_kallsyms
sudo sysctl -w net.core.bpf_jit_enable=1; cat /proc/sys/net/core/bpf_jit_enable
sudo sysctl -w net.core.bpf_jit_kallsyms=1
gcc -O2 -o bpfjit bpfjit.c && sudo OUT=$OUT ./bpfjit
for f in $OUT/*.bin; do echo "== $f"; A=$(basename $f .bin); A=${A##*_}; objdump -D -b binary -m riscv:rv64 --adjust-vma=0x$A $f | head -150; done
sudo grep -E 'bpf_get_prandom_u32|bpf_user_rnd_u32|__bpf_prog_run' /proc/kallsyms | head
sudo grep -E ' bpf_prog_' /proc/kallsyms | head
sudo sysctl -w net.core.bpf_jit_enable=0
