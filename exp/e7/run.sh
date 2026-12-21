#!/bin/bash
hostname
gcc -O2 -o btb7 btb7.c || exit 1
uptime
for m in repl trig; do ./btb7 2 $m | grep -v '^done'; done
echo done
