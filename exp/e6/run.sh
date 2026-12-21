#!/bin/bash
hostname
gcc -O2 -o btb6 btb6.c || exit 1
uptime
for m in sig ways tog3 repl stale2; do ./btb6 2 $m | grep -v '^done'; done
echo done
