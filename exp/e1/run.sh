#!/bin/bash
set -x
uname -a; nproc; grep -m1 -E 'isa' /proc/cpuinfo; grep -m1 -E 'uarch|model name' /proc/cpuinfo
cat /proc/sys/kernel/perf_event_paranoid; ls /sys/bus/event_source/devices/ 2>&1
for d in /sys/bus/event_source/devices/*/; do echo $d; ls $d; cat $d/type 2>/dev/null; ls $d/events 2>/dev/null | head -50; done
gcc -O2 -o btb btb.c || exit 1
sudo sysctl -w kernel.perf_event_paranoid=-1 || true
uptime
./btb 2 all
