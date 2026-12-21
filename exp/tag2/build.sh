#!/bin/bash
set -e
riscv64-linux-gnu-gcc -static -O2 -march=rv64gc -o tag2 tag2.c
