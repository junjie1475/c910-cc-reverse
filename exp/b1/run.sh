#!/bin/bash
set -x
uname -a
grep -m3 -i -E 'model name|isa|uarch' /proc/cpuinfo
cat /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor 2>/dev/null
cat /sys/devices/system/cpu/cpu*/cpufreq/scaling_cur_freq 2>/dev/null
for c in /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor; do echo performance | sudo tee $c >/dev/null 2>&1; done
cat /sys/devices/system/cpu/cpu*/cpufreq/scaling_cur_freq 2>/dev/null
gcc-12 -O2 -o btb btb.c || exit 1
set +x
timeout 1000 ./btb 2 | tee $OUT/b1.txt
