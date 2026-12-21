#!/bin/bash
set -e
cd "$(dirname "$0")"
riscv64-linux-gnu-gcc -static -O2 -march=rv64gc_zicsr_zifencei -pthread main.c blocks.S -o t
