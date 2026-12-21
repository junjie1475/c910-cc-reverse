#!/usr/bin/env bash
set -u
uname -a; echo "nproc=$(nproc)"
gcc-13 -O2 -march=rv64gc -o p2 p2.c || { echo BUILD_FAIL; exit 1; }
echo built
run(){ echo "### M=$1 thrash=$2"; sudo taskset -c 1 nice -n -20 ./p2 "$@" 2>/dev/null || taskset -c 1 ./p2 "$@"; }
echo "=== sweep A (4MiB) ==="; run 2500 $((4<<20))
echo "=== sweep B repeat (4MiB) ==="; run 2500 $((4<<20))
echo "=== sweep C (8MiB thrash) ==="; run 2000 $((8<<20))
echo DONE
