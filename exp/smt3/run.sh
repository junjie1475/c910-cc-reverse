#!/bin/bash
uptime
sudo sh -c 'for c in /sys/devices/system/cpu/cpu[0-9]*/cpufreq; do echo performance > $c/scaling_governor; done' 2>&1
gcc-12 -O2 -pthread -o smt3 smt3.c || exit 1
./smt3
uptime
