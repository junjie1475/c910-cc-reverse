#!/usr/bin/env bash
# Submit exp/<name> to the gem5 target (runs remotely; build.sh compiles, runs.txt
# lists the simulations), wait up to WAIT seconds (default 480), fetch output into
# results/<name>/<tag>/. If it prints NOT FINISHED, run the ./wait-gem5.sh command it
# prints; never submit a duplicate.
# Usage: ./run-gem5.sh <exp-name>
set -euo pipefail
EXP="$1"
cd "$(dirname "$0")"
H=junjiezhang@junjies-mac-mini
[ -f "exp/$EXP/build.sh" ] || { echo "no exp/$EXP/build.sh"; exit 1; }
git add -A; git commit -qm "gem5 exp: $EXP" || true
BR=$(git rev-parse --abbrev-ref HEAD)
TAG="$(echo "$BR" | tr '/' '_')_$(date +%s)$RANDOM"
ssh -o BatchMode=yes "$H" "mkdir -p gem5-work/jobs/$TAG"
rsync -a --exclude results "exp/$EXP/" "$H:gem5-work/jobs/$TAG/exp/"
ssh -o BatchMode=yes "$H" "nohup gem5-work/g5job.sh $TAG > gem5-work/jobs/$TAG/runner.log 2>&1 < /dev/null &"
echo "submitted: $TAG"
exec ./wait-gem5.sh "$EXP" "$TAG"
