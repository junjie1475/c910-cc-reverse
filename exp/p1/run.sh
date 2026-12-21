#!/usr/bin/env bash
set -u
echo "=== uname / platform (identification only) ==="
uname -a
echo "nproc=$(nproc)"
echo "=== build ==="
gcc-13 -O2 -march=rv64gc -o p1 p1.c || { echo BUILD_FAIL; exit 1; }
echo "built ok"

# pin to one core, high priority, for stable timing (sudo for negative nice)
run(){ echo "### $*"; sudo taskset -c 1 nice -n -20 ./p1 "$@" 2>/dev/null || taskset -c 1 ./p1 "$@"; }

echo "=== main run (N=2000, 4MiB thrash) ==="
run 2000 $((4<<20))

echo "=== repeat for stability (N=2000) ==="
run 2000 $((4<<20))

echo "=== larger thrash control (N=1500, 8MiB) ==="
run 1500 $((8<<20))

echo DONE
