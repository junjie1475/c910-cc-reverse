#!/bin/bash
hostname
gcc -O2 -o btb9 btb9.c || exit 1
uptime
./btb9 2
./btb9 1 | grep SIGSTALE
echo done
