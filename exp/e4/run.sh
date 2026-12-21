#!/bin/bash
hostname
gcc -O2 -o btb4 btb4.c || exit 1
sudo sysctl -w kernel.perf_event_paranoid=-1; uptime
for m in perf pages upd latpad; do ./btb4 2 $m | grep -v '^done'; done
echo done
