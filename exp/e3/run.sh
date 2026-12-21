#!/bin/bash
hostname
gcc -O2 -o btb3 btb3.c || exit 1
cat /sys/kernel/mm/transparent_hugepage/enabled
sudo sh -c 'echo always > /sys/kernel/mm/transparent_hugepage/enabled; echo always > /sys/kernel/mm/transparent_hugepage/defrag'
cat /sys/kernel/mm/transparent_hugepage/enabled
uptime
./btb3 2 info
THP=1 ./btb3 2 info
THP=1 ./btb3 2 sweep
THP=1 ./btb3 2 tog
./btb3 2 tog
THP=1 ./btb3 2 cap
THP=1 ./btb3 2 latpad
./btb3 1 info
./btb3 3 info
echo done
