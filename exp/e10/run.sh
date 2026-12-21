#!/bin/bash
hostname
gcc -O2 -o btb10 btb10.c || exit 1
sudo sysctl -w kernel.perf_event_paranoid=-1 >/dev/null; uptime
for i in 1 2 3; do for c in 0 1 2 3; do ./btb10 $c | grep -v '^done'; done; done
echo done
