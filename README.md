# c910-cc-reverse

Testing whether a single Claude Code agent can do black-box microarchitectural
reverse engineering of the XuanTie C910 (ProcReverser, arXiv:2611.20827),
using RISE RISC-V GitHub Actions runners (Scaleway EM-RV1 / TH1520) as the
remote executor.

- `exp/<name>/run.sh` runs on the riscv64 runner (with `probe.c` etc. alongside)
- `./run.sh <name>` (local) pushes, dispatches, waits, downloads to `results/<name>/<tag>/`
