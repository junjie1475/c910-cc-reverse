#!/usr/bin/env bash
# Wait (bounded) for a dispatched run and fetch its output.
# Usage: ./wait.sh <run-id> <exp-name> <tag>
set -uo pipefail
RID="$1"; EXP="$2"; TAG="$3"
cd "$(dirname "$0")"
WAIT="${WAIT:-480}"
end=$(( $(date +%s) + WAIT ))
st=""
while [ "$(date +%s)" -lt "$end" ]; do
  st=$(gh run view "$RID" --json status --jq .status 2>/dev/null || echo unknown)
  [ "$st" = completed ] && break
  sleep 15
done
if [ "$st" != completed ]; then
  echo "NOT FINISHED (status: $st). Resume with: ./wait.sh $RID $EXP $TAG"
  exit 2
fi
DEST="results/$EXP/$TAG"
mkdir -p "$DEST"
gh run download "$RID" -n out -D "$DEST" 2>/dev/null || gh run view "$RID" --log > "$DEST/log.txt" 2>/dev/null
gh run view "$RID" --json conclusion,createdAt,updatedAt > "$DEST/run.json"
echo "conclusion: $(gh run view "$RID" --json conclusion --jq .conclusion)"
echo "results: $DEST  ($(wc -l < "$DEST/log.txt") lines in log.txt)"
