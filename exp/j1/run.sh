#!/bin/bash
uname -a
nproc
grep -E 'processor|isa|uarch|mmu|model name' /proc/cpuinfo | sort | uniq -c   # platform identification only
cat /sys/kernel/mm/transparent_hugepage/enabled /sys/kernel/mm/transparent_hugepage/defrag 2>&1
cat /proc/sys/vm/nr_hugepages 2>&1
sudo sh -c 'echo 16 > /proc/sys/vm/nr_hugepages' 2>&1; cat /proc/sys/vm/nr_hugepages
for c in 0 1 2 3; do echo "cpu$c gov=$(cat /sys/devices/system/cpu/cpu$c/cpufreq/scaling_governor 2>&1) cur=$(cat /sys/devices/system/cpu/cpu$c/cpufreq/scaling_cur_freq 2>&1)"; done
cat /sys/devices/system/cpu/cpu0/cpufreq/scaling_available_frequencies 2>&1
sudo sh -c 'for c in 0 1 2 3; do echo performance > /sys/devices/system/cpu/cpu$c/cpufreq/scaling_governor; done' 2>&1
for c in 0 1 2 3; do echo "cpu$c gov=$(cat /sys/devices/system/cpu/cpu$c/cpufreq/scaling_governor 2>&1) cur=$(cat /sys/devices/system/cpu/cpu$c/cpufreq/scaling_cur_freq 2>&1)"; done
ls /sys/bus/event_source/devices/ 2>&1
cat /proc/sys/kernel/perf_event_paranoid 2>&1
uptime
gcc -O2 -o j1 j1.c 2>&1 || exit 1
sudo ./j1 2
