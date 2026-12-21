#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"
riscv64-linux-gnu-gcc -static -O2 -march=rv64gc -o t m.c t.S
riscv64-linux-gnu-objdump -d t | grep -A24 -E '<(A_0|QA_0|probes|stub0|tT1|N_0)>:' | head -150
