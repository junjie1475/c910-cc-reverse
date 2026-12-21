#!/bin/bash
gcc -O2 -o btb2 btb2.c || exit 1
sudo sysctl -w kernel.perf_event_paranoid=-1; uptime
for m in wp stale nt idx lat sweep; do ./btb2 2 $m | grep -v '^done'; done
echo done
