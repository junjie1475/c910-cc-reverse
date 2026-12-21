#!/usr/bin/env bash
# Wait (bounded) for a submitted gem5 job and fetch its output.
# Usage: ./wait-gem5.sh <exp-name> <tag>
set -uo pipefail
EXP="$1"; TAG="$2"
cd "$(dirname "$0")"
H=junjiezhang@junjies-mac-mini
WAIT="${WAIT:-480}"
end=$(( $(date +%s) + WAIT ))
while [ "$(date +%s)" -lt "$end" ]; do
  ssh -o BatchMode=yes "$H" "test -f gem5-work/jobs/$TAG/out/DONE" && break
  sleep 15
done
DEST="results/$EXP/$TAG"
mkdir -p "$DEST"
if ! ssh -o BatchMode=yes "$H" "test -f gem5-work/jobs/$TAG/out/DONE"; then
  echo "NOT FINISHED. Resume with: ./wait-gem5.sh $EXP $TAG"
  exit 2
fi
rsync -a "$H:gem5-work/jobs/$TAG/out/" "$DEST/"
rm -f "$DEST/DONE"
echo "results: $DEST  (build.txt, log.txt: $(grep -c '^===== RUN' "$DEST/log.txt" 2>/dev/null) runs)"
