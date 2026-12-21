#!/bin/bash
uptime; ps -eo pid,pcpu,comm --sort=-pcpu | head -8
cat /sys/kernel/mm/transparent_hugepage/enabled 2>/dev/null; getconf PAGESIZE
sudo sh -c 'for c in /sys/devices/system/cpu/cpu[0-9]*/cpufreq; do echo performance > $c/scaling_governor; done' 2>&1
gcc-12 -O2 -pthread -o smt2 smt2.c || exit 1
./smt2
uptime
