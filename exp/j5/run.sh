#!/bin/bash
set -x
sudo sysctl -w net.core.bpf_jit_enable=1
gcc -O2 -o xmat xmat.c && sudo OUT=$OUT ./xmat
sudo sysctl -w net.core.bpf_jit_enable=0
