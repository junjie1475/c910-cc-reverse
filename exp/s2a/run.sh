#!/bin/bash
set -x
uname -a
nproc
# platform identification only (not used as evidence)
grep -m4 -E "isa|uarch|model name|mmu" /proc/cpuinfo
cat /proc/sys/kernel/perf_event_paranoid
sudo sh -c 'echo -1 > /proc/sys/kernel/perf_event_paranoid'; cat /proc/sys/kernel/perf_event_paranoid
ls /sys/bus/event_source/devices/
for d in /sys/bus/event_source/devices/*; do echo "== $d"; ls $d; ls $d/events 2>/dev/null | head -50; cat $d/type; done
ls /sys/devices/system/cpu/cpu1/cpuidle 2>&1; for s in /sys/devices/system/cpu/cpu1/cpuidle/state*; do echo $s $(cat $s/name $s/desc $s/latency 2>/dev/null); done
cat /sys/devices/system/cpu/cpuidle/current_driver 2>&1
ls -l /sys/devices/system/cpu/cpu3/online 2>&1
sudo grep -iE " [tT] .*(btb|bht|branch_pred|bpred|mhcr|mcor|flush_bp|spectre|icache)" /proc/kallsyms | head -40
ls /sys/devices/system/cpu/vulnerabilities 2>&1 && grep . /sys/devices/system/cpu/vulnerabilities/* 2>&1
cat /proc/cmdline
set +x
gcc -O2 -o probe probe.c && gcc -O2 -o clear clear.c || exit 1
echo "##### PROBE"
timeout 300 ./probe
echo "##### CLEAR"
timeout 900 ./clear 100
