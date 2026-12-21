#!/usr/bin/env bash
# Dispatch exp/<name> to the gem5 target: build.sh compiles, runs.txt lists runs.
# Usage: ./run-gem5.sh <exp-name>
WF=run-gem5.yml ENTRY=build.sh exec "$(dirname "$0")/run.sh" "$@"
