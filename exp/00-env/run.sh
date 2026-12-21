#!/usr/bin/env bash
# Environment probe: confirm the hardware is a C910, and find which
# timing / flush interfaces user mode can use (tasks C1, C2, C4).
set -u
sec() { echo; echo "===== $* ====="; }

sec uname;        uname -a
sec cpuinfo;      cat /proc/cpuinfo
sec lscpu;        lscpu 2>&1
sec dt-model;     tr -d '\0' < /proc/device-tree/model 2>&1; echo
sec dt-compat;    tr '\0' '\n' < /proc/device-tree/compatible 2>&1
sec dt-cpu0;      for f in compatible riscv,isa d-cache-size d-cache-sets d-cache-block-size i-cache-size next-level-cache; do
                    printf '%s: ' "$f"; od -An -tx1 "/proc/device-tree/cpus/cpu@0/$f" 2>/dev/null | head -2 | tr -s ' ' || echo none; done
                  tr -d '\0' < /proc/device-tree/cpus/cpu@0/riscv,isa 2>/dev/null; echo
sec sysfs-cache;  for d in /sys/devices/system/cpu/cpu0/cache/index*; do
                    [ -d "$d" ] && echo "$d: L$(cat $d/level) $(cat $d/type) $(cat $d/size) ways=$(cat $d/ways_of_associativity 2>/dev/null) line=$(cat $d/coherency_line_size 2>/dev/null) shared=$(cat $d/shared_cpu_list)"; done
sec meminfo;      head -3 /proc/meminfo
sec container;    id; cat /proc/1/cgroup 2>&1 | head; nproc; taskset -p $$ 2>&1
sec compilers;    for c in gcc gcc-12 gcc-13 gcc-14 clang; do command -v $c >/dev/null && echo "$c: $($c --version | head -1)"; done
sec perf-sysctl;  cat /proc/sys/kernel/perf_user_access 2>&1; cat /proc/sys/kernel/perf_event_paranoid 2>&1; command -v perf || echo "no perf binary"
sec dmesg-thead;  sudo dmesg 2>&1 | grep -iE 'thead|c910|th1520|sbi|pmu|perf' | head -40

sec build
CC=$(command -v gcc-12 || command -v gcc)
echo "CC=$CC"
$CC -O2 -Wall -Wextra -o probe probe.c && echo built

sec "probe (default sysctl)"
./probe

sec "probe (perf_user_access=2)"
sudo sysctl -w kernel.perf_user_access=2 2>&1
./probe

sec "probe pinned to cpu0..3"
for c in 0 1 2 3; do echo "-- cpu$c"; taskset -c $c ./probe --quick 2>&1 | tail -3; done
