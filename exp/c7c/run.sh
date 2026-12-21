#!/bin/bash
set -u
gcc-12 -O2 -Wall -pthread -o pc pc.c || exit 1
P="sudo ./pc"
echo "== L1 region, balanced (contiguous-like) pages, cores 0 and 3, 2 reps =="
for rep in 1 2; do $P lat 64 0 16 24 32 40 48 56 60 64 68 72 80 96 128; $P lat 64 3 16 32 48 60 64 68 72 96; done
echo "== L2 region, balanced =="
for rep in 1 2; do $P lat 256 0 128 256 384 512 576 640 704 768 832 896 960 1024 1088 1152 1216 1280 1408 1536 2048 4096; done
$P lat 256 2 256 512 768 896 960 1024 1088 1152 1280 2048
echo "== control: random (unbalanced) pages =="
$P latrand 256 0 32 48 64 512 768 896 1024 1152 1280
echo "== parallel aggregate (balanced, disjoint regions) =="
for tot in 512 768 896 960 1024 1088 1152 1280 1536 2048; do
  $P par 64 $tot 0; $P par 64 $tot 0 1; $P par 64 $tot 2 3; $P par 64 $tot 0 1 2 3
done
echo "== interference: victim c0 256KB chase, thrashers chase their own region =="
$P intf 64 0 256 0
for T in 64 256 512 640 704 768 832 896 1024 1536; do $P intf 64 0 256 $T 1; done
for T in 256 704 768 896; do $P intf 64 0 256 $T 2; $P intf 64 0 256 $T 3; done
for T in 128 192 224 256 320; do $P intf 64 0 256 $T 1 2 3; done
echo "== interference: victim c0 32KB (L1) with 1MB thrashers =="
$P intf 64 0 32 0; $P intf 64 0 32 1024 1; $P intf 64 0 32 1024 2; $P intf 64 0 32 1024 3; $P intf 64 0 32 32 1 2 3
