#!/bin/bash
set -x
uname -a
nproc
# identification only (not used as evidence):
grep -E 'processor|hart|isa|uarch|mmu' /proc/cpuinfo
for c in /sys/devices/system/cpu/cpu[0-9]*; do echo "$c core_id=$(cat $c/topology/core_id 2>/dev/null) pkg=$(cat $c/topology/physical_package_id 2>/dev/null) siblings=$(cat $c/topology/thread_siblings_list 2>/dev/null) online=$(cat $c/online 2>/dev/null)"; done
cat /sys/devices/system/cpu/possible /sys/devices/system/cpu/present /sys/devices/system/cpu/online
cat /sys/devices/system/cpu/smt/control 2>/dev/null; cat /sys/devices/system/cpu/smt/active 2>/dev/null
for c in /sys/devices/system/cpu/cpu[0-9]*/cpufreq; do echo "$c gov=$(cat $c/scaling_governor 2>/dev/null) cur=$(cat $c/scaling_cur_freq 2>/dev/null) min=$(cat $c/scaling_min_freq 2>/dev/null) max=$(cat $c/scaling_max_freq 2>/dev/null)"; done
sudo sh -c 'for c in /sys/devices/system/cpu/cpu[0-9]*/cpufreq; do echo performance > $c/scaling_governor; done' 2>&1
cat /sys/devices/system/cpu/cpu0/cpufreq/scaling_governor 2>/dev/null
uptime
set +x
gcc-12 -O2 -pthread -o smt smt.c || exit 1
./smt
uptime
