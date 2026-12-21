#!/bin/bash
for c in /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor; do echo performance | sudo tee $c >/dev/null 2>&1; done
cat /sys/devices/system/cpu/cpu*/cpufreq/scaling_cur_freq
gcc-12 -O2 -o btb4 btb4.c || exit 1
timeout 500 ./btb4 2 | tee $OUT/b4c2.txt
timeout 300 ./btb4 0 | tee $OUT/b4c0.txt
echo exit=$?
