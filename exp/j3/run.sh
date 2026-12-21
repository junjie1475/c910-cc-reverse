#!/bin/bash
set -x
uname -a; nproc; gcc --version | head -1
cat /sys/devices/system/cpu/cpu0/cpufreq/scaling_governor /sys/devices/system/cpu/cpu0/cpufreq/scaling_cur_freq 2>/dev/null
gcc -O2 -o pred pred.c -lpthread || exit 1
set +x
./pred 01234
