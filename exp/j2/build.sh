#!/bin/bash
set -e
cd "$(dirname "$0")"
riscv64-linux-gnu-gcc -static -O2 -march=rv64gc -o dside dside.c
riscv64-linux-gnu-gcc -static -O2 -march=rv64gc -o iside iside.c sled.S ichain.S iline.S iassoc.S
ls -la dside iside
