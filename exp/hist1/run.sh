#!/bin/bash
set -x
uname -a; nproc
gcc-12 -O2 -o bh bh.c || exit 1
objdump -d bh | grep -A40 '<kT2>:' | head -45
for seed in 1 2; do
  echo "=== seed $seed (cpu 2)"
  sudo taskset -c 2 ./bh $seed 2>&1 | tee $OUT/bh_seed$seed.txt
done
echo "=== seed 3 as non-root (cpu 3) to check perf availability"
taskset -c 3 ./bh 3 2>&1 | head -20
cp bh.c $OUT/
