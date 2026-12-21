#!/bin/bash
hostname
gcc -O2 -o btb8 btb8.c || exit 1
uptime
for m in pagebits frontier; do ./btb8 2 $m | grep -v '^done'; done
echo done
