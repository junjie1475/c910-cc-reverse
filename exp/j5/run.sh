#!/bin/bash
sudo sh -c 'for c in 0 1 2 3; do echo performance > /sys/devices/system/cpu/cpu$c/cpufreq/scaling_governor; done' 2>&1
uptime; ls /sys/bus/event_source/devices/thead_xt_pmu/ /sys/bus/event_source/devices/thead_xt_pmu/format 2>&1; cat /sys/bus/event_source/devices/thead_xt_pmu/format/* 2>&1
gcc -O2 -o j5 j5.c 2>&1 || exit 1
sudo ./j5 2
