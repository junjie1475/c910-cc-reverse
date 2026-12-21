#!/bin/bash
set -x
gcc -O2 -o ijt2 ijt2.c ij2_asm.S ij_asm.S && ./ijt2
sudo sysctl -w net.core.bpf_jit_enable=1
gcc -O2 -o xpriv2 xpriv2.c && sudo OUT=$OUT ./xpriv2
sudo sysctl -w net.core.bpf_jit_enable=0
