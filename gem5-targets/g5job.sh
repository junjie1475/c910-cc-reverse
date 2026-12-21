#!/usr/bin/env bash
# Mac mini job runner (trusted). Usage: g5job.sh <tag>
# Job dir: ~/gem5-work/jobs/<tag>/exp (agent's experiment dir, copied in).
# 1) build.sh runs in a container with only the exp dir mounted, no network.
# 2) each runs.txt line is simulated in a second container; the hidden target config
#    is streamed in per run and deletes itself on load; only program output returns.
export PATH=/opt/homebrew/bin:/usr/local/bin:$PATH
set -u
TAG="$1"
W="$HOME/gem5-work"
J="$W/jobs/$TAG"
OUT="$J/out"
PAR="${PAR:-2}"
mkdir -p "$OUT"
LOG="$OUT/log.txt"; : > "$LOG"
C="g5_$TAG"

finish() { docker rm -f "$C" >/dev/null 2>&1; touch "$OUT/DONE"; }
trap finish EXIT

# 1) build
docker run --rm --network none -v "$J/exp:/exp" -w /exp g5runner \
  bash -c 'chmod +x build.sh && timeout 15m ./build.sh' > "$OUT/build.txt" 2>&1
echo "build_rc=$?" >> "$OUT/build.txt"
[ -f "$J/exp/runs.txt" ] || { echo "no runs.txt written by build.sh" >> "$LOG"; exit 0; }
cp "$J/exp/runs.txt" "$OUT/runs.txt"

# 2) simulate
docker run -d --name "$C" --network none -v "$J/exp:/exp" -v "$W/bin:/g5:ro" g5runner sleep infinity >/dev/null

run_one() {
  local i="$1" label="$2" target="$3" prog="$4"; shift 4
  local cfg="/tmp/c${RANDOM}${RANDOM}.py" t0 t1 rc
  docker exec -i "$C" sh -c "cat > $cfg" < "$W/.targets/target.py"
  t0=$(date +%s)
  docker exec -w /exp "$C" timeout 25m /g5/gem5.fast --dump-config= --json-config= \
      -d "/tmp/m5_$i" -r -e "$cfg" --target "$target" --out "/tmp/po_$i" --cwd /exp \
      -- "/exp/$prog" "$@" >/dev/null 2>&1
  rc=$?; t1=$(date +%s)
  {
    echo "===== RUN $i  label=$label  target=$target  gem5_rc=$rc  wall=$((t1-t0))s"
    docker exec "$C" sh -c "grep -h '^exit: ' /tmp/m5_$i/simerr.txt 2>/dev/null; grep -hiE 'syscall|unimplemented|illegal|unsupported|segmentation|fault' /tmp/m5_$i/simerr.txt /tmp/m5_$i/simout.txt 2>/dev/null | grep -viE 'bp|btb|ras|predictor|cache|l2|xbar|o3cpu|mem_ctrl|dram|config' | head -20 | sed 's/^/[sim] /'"
    echo "----- program output"
    docker exec "$C" sh -c "head -c 300000 /tmp/po_$i 2>/dev/null"
    echo
  } > "$OUT/run_$(printf %03d "$i").txt"
  docker exec "$C" rm -rf "/tmp/m5_$i" "/tmp/po_$i" "$cfg"
}

i=0
while read -r label target prog rest; do
  case "$label" in ''|\#*) continue;; esac
  i=$((i+1))
  # shellcheck disable=SC2086
  run_one "$i" "$label" "$target" "$prog" $rest &
  while [ "$(jobs -rp | wc -l)" -ge "$PAR" ]; do sleep 2; done
done < "$J/exp/runs.txt"
wait
cat "$OUT"/run_*.txt >> "$LOG" 2>/dev/null
rm -f "$OUT"/run_*.txt
echo "runs=$i" >> "$LOG"
