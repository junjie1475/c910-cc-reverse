#!/bin/bash
gcc -O2 -o btb btb.c || exit 1
echo "##### BTB main"
timeout 600 ./btb 60
echo "##### hotplug diagnostics"
for i in 1 2 3; do
  sudo sh -c 'echo 0 > /sys/devices/system/cpu/cpu3/online'; echo "off rc=$? online=$(cat /sys/devices/system/cpu/online) cpu3=$(cat /sys/devices/system/cpu/cpu3/online)"
  sleep 0.5
  sudo sh -c 'echo 1 > /sys/devices/system/cpu/cpu3/online'; echo "on rc=$? online=$(cat /sys/devices/system/cpu/online) cpu3=$(cat /sys/devices/system/cpu/cpu3/online)"
  sleep 0.5
done
for c in 1 2; do sudo sh -c "echo 0 > /sys/devices/system/cpu/cpu$c/online"; echo "cpu$c off rc=$?"; sudo sh -c "echo 1 > /sys/devices/system/cpu/cpu$c/online"; echo "cpu$c on rc=$?"; done
cat /sys/devices/system/cpu/online
echo "##### BTB hotplug"
timeout 240 ./btb 20 hotplug
sudo sh -c 'echo 1 > /sys/devices/system/cpu/cpu3/online'; cat /sys/devices/system/cpu/online
