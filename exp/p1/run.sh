#!/bin/bash
set -x
uname -a; nproc; grep -m1 -E 'isa|model name|uarch' /proc/cpuinfo; grep -E '^(isa|mmu|uarch|mvendorid|marchid|mimpid)' /proc/cpuinfo | sort -u
cat /sys/kernel/mm/transparent_hugepage/enabled
cat /proc/sys/kernel/perf_event_paranoid 2>/dev/null
gcc --version | head -1
set +x
CF="-O2 -Wall -Wno-unused-function -Wno-unused-result -pthread"
gcc $CF chk.c -o chk && R=$(./chk) ; echo "rdcycle trap check: $R"
TS=""; [ "$R" != "0" ] && TS="-DTS_THREAD" && echo "USING THREAD TIMER"
gcc $CF $TS probe.c -o probe || exit 1
gcc $CF $TS geo.c -o geo || exit 1
gcc $CF $TS xcore.c -o xcore || exit 1
echo "################ PROBE as runner"; timeout 300 ./probe; echo "probe exit=$?"
echo "################ PROBE as root (sudo; still U-mode, pagemap PA available)"; timeout 300 sudo ./probe; echo "probe exit=$?"
echo "################ XCORE"
for m in civa cbo walk none; do timeout 120 ./xcore $m 0 1; done
timeout 120 sudo ./xcore cipa 0 1
timeout 120 ./xcore civa 1 2
echo "################ GEO"; timeout 400 sudo ./geo; echo "geo exit=$?"
