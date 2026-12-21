#!/bin/bash
cat /proc/sys/kernel/perf_event_paranoid
sudo sysctl -w kernel.perf_event_paranoid=-1
gcc -O2 -o pred pred.c -lpthread || exit 1
timeout 1000 ./pred 0623 40
