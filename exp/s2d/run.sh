#!/bin/bash
# no CPU hotplug in this job (previous job with hotplug diagnostics lost the runner)
gcc -O2 -o btb btb.c || exit 1
date
echo "##### BTB main"
timeout 700 ./btb 40
date
