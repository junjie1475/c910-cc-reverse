#!/bin/bash
sudo sh -c 'echo -1 > /proc/sys/kernel/perf_event_paranoid'
gcc -O2 -o probe2 probe2.c && gcc -O2 -o clear2 clear2.c || exit 1
echo "##### PROBE2"
timeout 300 ./probe2
echo "##### CLEAR2 main"
timeout 700 ./clear2 100
echo "##### CLEAR2 hotplug"
cat /sys/devices/system/cpu/online
timeout 400 ./clear2 40 hotplug
cat /sys/devices/system/cpu/online
sudo sh -c 'echo 1 > /sys/devices/system/cpu/cpu3/online'
dmesg 2>/dev/null | tail -5 || sudo dmesg | tail -5
