#!/bin/bash
hostname
gcc -O2 -o btb5 btb5.c || exit 1
uptime
for m in ft pairs stale; do ./btb5 2 $m | grep -v '^done'; done
echo done
