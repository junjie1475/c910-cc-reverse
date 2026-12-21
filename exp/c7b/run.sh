#!/bin/bash
set -u
cat /sys/kernel/mm/transparent_hugepage/enabled /sys/kernel/mm/transparent_hugepage/defrag 2>&1; grep -i huge /proc/meminfo
gcc-12 -O2 -pthread -o cc cc.c || exit 1
./cc ghz
export CHASE=page
echo "== single-core latency, page-local chase, two independent processes =="
for rep in 1 2; do
./cc lat 0 8 16 24 32 40 48 56 64 80 96 128 192 256 320 384 448 512 576 640 704 768 832 896 960 1024 1152 1280 1536 2048 4096 8192 16384
done
./cc lat 2 16 32 48 64 128 256 512 768 1024 2048
echo "== same, fully random chase (control for TLB effect) =="
CHASE=rand ./cc lat 0 256 512 768 1024 2048
echo "== parallel aggregate, page-local =="
for tot in 256 512 640 768 896 1024 1152 1280 1536 2048 3072; do
  ./cc par $tot 0; ./cc par $tot 0 1; ./cc par $tot 2 3; ./cc par $tot 0 1 2 3
done
echo "== interference: victim c0 128KB, thrasher size sweep =="
./cc intf 0 128 -1 0 0
for tc in 1 2 3; do for tkb in 16 128 384 640 768 896 1024 2048; do ./cc intf 0 128 $tc $tkb 0; done; done
./cc intf 0 128 -1 0 0
echo "== interference: victim c0 16KB (L1) =="
for rep in 1 2; do ./cc intf 0 16 -1 0 0; for tc in 1 2 3; do ./cc intf 0 16 $tc 16 0; ./cc intf 0 16 $tc 4096 0; done; done
echo "== interference: victim c2 384KB =="
./cc intf 2 384 -1 0 0; for tc in 0 1 3; do for tkb in 16 256 1024; do ./cc intf 2 384 $tc $tkb 0; done; done
echo "== xfer =="
for kb in 16 128; do for rc in 0 3; do for w in -1 0 1 2 3; do ./cc xfer $kb $w $rc; done; done; done
./cc ghz
