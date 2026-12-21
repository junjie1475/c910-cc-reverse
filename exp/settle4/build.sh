#!/bin/bash
set -e
riscv64-linux-gnu-gcc -static -O2 -march=rv64gc -mcmodel=medany -o d m.c k.S
riscv64-linux-gnu-gcc -static -O2 -march=rv64gc -mcmodel=medany -o s s.c k.S
