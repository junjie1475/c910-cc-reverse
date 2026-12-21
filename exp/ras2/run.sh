#!/bin/bash
set -x
gcc-12 -O2 -march=rv64gc_zifencei -o ras main.c chain.S || gcc-12 -O2 -o ras main.c chain.S || exit 1
taskset -c 2 ./ras
taskset -c 3 ./ras
