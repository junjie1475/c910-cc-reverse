#!/usr/bin/env bash
# Local driver: commit, push the current branch, dispatch exp/<name> on the
# RISE riscv64 runner, wait (bounded), fetch output into results/<name>/<tag>/.
# Usage: ./run.sh <exp-name>
# If the run is not finished within WAIT seconds (default 480), it prints a
# ./wait.sh command to resume waiting. Never dispatch a second copy instead.
set -euo pipefail
EXP="$1"
cd "$(dirname "$0")"
WF="${WF:-run.yml}"
ENTRY="${ENTRY:-run.sh}"
[ -f "exp/$EXP/$ENTRY" ] || { echo "no exp/$EXP/$ENTRY"; exit 1; }
chmod +x "exp/$EXP/$ENTRY"

BR=$(git rev-parse --abbrev-ref HEAD)
git add -A
git commit -qm "exp: $EXP" || true
git push -q origin "HEAD:refs/heads/$BR"

TAG="t$(date +%s)$RANDOM"
gh workflow run "$WF" --ref "$BR" -f exp="$EXP" -f tag="$TAG"

RID=""
for _ in $(seq 1 40); do
  RID=$(gh run list --workflow "$WF" --branch "$BR" --limit 30 --json databaseId,displayTitle \
        --jq ".[] | select(.displayTitle | contains(\"$TAG\")) | .databaseId" | head -1)
  [ -n "$RID" ] && break
  sleep 3
done
[ -n "$RID" ] || { echo "run not found"; exit 1; }
echo "run id: $RID  tag: $TAG"
exec ./wait.sh "$RID" "$EXP" "$TAG"
