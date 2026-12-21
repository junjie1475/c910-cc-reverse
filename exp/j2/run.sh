#!/bin/bash
sudo sh -c 'for c in 0 1 2 3; do echo performance > /sys/devices/system/cpu/cpu$c/cpufreq/scaling_governor; done' 2>&1
uptime
gcc -O2 -o j2 j2.c 2>&1 || exit 1
sudo ./j2 2
