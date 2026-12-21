#!/bin/bash
# Replication run of earlier experiments (sources unchanged in ../eN) on whatever board this job lands on.
hostname
gcc -O2 -o b2 ../e2/btb2.c && gcc -O2 -o b6 ../e6/btb6.c && gcc -O2 -o b8 ../e8/btb8.c && gcc -O2 -o b9 ../e9/btb9.c && gcc -O2 -o b4 ../e4/btb4.c || exit 1
sudo sysctl -w kernel.perf_event_paranoid=-1 >/dev/null; uptime
./b6 2 sig | grep -v done
./b2 2 wp | grep -v done
./b6 1 tog3 | grep -v done
./b6 3 ways | grep -v done
./b8 2 pagebits | grep -v done
./b9 1 | grep -E "TAKE|SIG"
./b6 2 repl | grep -v done
./b4 3 latpad | grep -v done
echo done
