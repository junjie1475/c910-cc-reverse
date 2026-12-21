#!/bin/bash
for c in /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor; do echo performance | sudo tee $c >/dev/null 2>&1; done
cat /sys/devices/system/cpu/cpu2/cpufreq/scaling_cur_freq
gcc-12 -O2 -o btb2 btb2.c || exit 1
timeout 1100 ./btb2 | tee $OUT/b2.txt
echo exit=$?
