#!/usr/bin/env bash
# Local driver: push, dispatch exp/<name> on the RISE C910 runner, wait, fetch output.
# Usage: ./run.sh <exp-name>
set -euo pipefail
EXP="$1"
cd "$(dirname "$0")"
[ -x "exp/$EXP/run.sh" ] || chmod +x "exp/$EXP/run.sh"

git add -A
git commit -qm "exp: $EXP" || true
git push -q origin HEAD:main

TAG="t$(date +%s)"
gh workflow run run.yml --ref main -f exp="$EXP" -f tag="$TAG"

# Find the run we just dispatched
RID=""
for _ in $(seq 1 30); do
  RID=$(gh run list --workflow run.yml --limit 20 --json databaseId,displayTitle \
        --jq ".[] | select(.displayTitle | contains(\"$TAG\")) | .databaseId" | head -1)
  [ -n "$RID" ] && break
  sleep 3
done
[ -n "$RID" ] || { echo "run not found"; exit 1; }
echo "run id: $RID"

gh run watch "$RID" --interval 15 --exit-status >/dev/null 2>&1 || true

DEST="results/$EXP/$TAG"
mkdir -p "$DEST"
gh run download "$RID" -n out -D "$DEST" 2>/dev/null || gh run view "$RID" --log > "$DEST/log.txt"
gh run view "$RID" --json conclusion,createdAt,updatedAt > "$DEST/run.json"
echo "results: $DEST"
cat "$DEST/run.json"
