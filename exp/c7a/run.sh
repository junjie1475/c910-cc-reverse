#!/bin/bash
set -u
echo "== platform id (identification only) =="; uname -a; nproc; grep -E '^(processor|isa|model name|uarch)' /proc/cpuinfo | sort | uniq -c
cat /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor 2>/dev/null | uniq -c; cat /sys/devices/system/cpu/cpu*/cpufreq/scaling_cur_freq 2>/dev/null
gcc-12 -O2 -pthread -o cc cc.c || exit 1
./cc ghz
echo "== pin test core 4 (should fail) =="; ./cc lat 4 16 2>&1 | head -2
echo "== single-core latency =="
./cc lat 0 4 8 16 24 32 48 56 64 72 80 96 128 192 256 384 512 640 768 896 960 1024 1088 1152 1280 1536 2048 3072 4096 8192 16384
./cc lat 3 16 32 64 128 256 512 768 1024 1536 2048 4096
echo "== interference =="
for vkb in 32 256 512; do
  ./cc intf 0 $vkb -1 0 0
  for tc in 1 2 3; do for tkb in 16 256 1024 4096; do ./cc intf 0 $vkb $tc $tkb 0; done; done
  ./cc intf 0 $vkb 1 4096 1
done
./cc intf 0 32 -1 0 0
echo "== parallel aggregate =="
for tot in 128 256 384 512 640 768 896 1024 1280 1536 2048 3072 4096; do
  ./cc par $tot 0; ./cc par $tot 0 1; ./cc par $tot 0 1 2 3
done
echo "== xfer =="
for kb in 32 256 512; do for w in -1 0 1 2 3; do ./cc xfer $kb $w 0; done; done
for w in -1 3 2; do ./cc xfer 256 $w 1; done
./cc ghz
