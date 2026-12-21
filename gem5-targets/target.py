# HIDDEN target configurations for the blind gem5 experiment.
# Never commit this file to the repo. It is passed to the workflow as a secret.
# Usage (by the trusted workflow step only):
#   gem5.fast --dump-config= --json-config= -d OUTDIR target.py \
#       --target NAME --out PROGOUT --cwd DIR -- PROG [ARGS...]
#
# Chosen to be consistent with ProcReverser Table III (gem5 O3 SE parts):
#   alpha: LocalBP (2048 x 2-bit, PC-indexed), RAS 8, SimpleBTB 512 direct-mapped,
#          SimpleIndirectPredictor, StoreSet MDP, 2 cores, private L1I 32KiB/4w,
#          L1D 64KiB/4w/64B, shared L2 2MiB, no prefetchers.
#   beta : alpha with RAS 16.
#   gamma: alpha with TournamentBP (gem5 defaults: global 8192 -> 13 history bits).
import argparse
import os
import sys

# Remove this file as soon as it is loaded, so the simulated program cannot read it.
try:
    os.remove(os.path.abspath(sys.argv[0]))
except OSError:
    pass

import m5
from m5.objects import *

ap = argparse.ArgumentParser()
ap.add_argument("--target", required=True)
ap.add_argument("--out", required=True)
ap.add_argument("--cwd", required=True)
ap.add_argument("cmd", nargs=argparse.REMAINDER)
a = ap.parse_args()
cmd = a.cmd[1:] if a.cmd and a.cmd[0] == "--" else a.cmd

BASE = dict(cond="local", ras=8, btb=512)
TARGETS = {
    "alpha": dict(BASE),
    "beta": dict(BASE, ras=16),
    "gamma": dict(BASE, cond="tournament"),
}
if a.target not in TARGETS:
    print("unknown target", file=sys.stderr)
    sys.exit(3)
t = TARGETS[a.target]


class L1I(Cache):
    size = "32KiB"
    assoc = 4
    tag_latency = 1
    data_latency = 1
    response_latency = 1
    mshrs = 8
    tgts_per_mshr = 16


class L1D(Cache):
    size = "64KiB"
    assoc = 4
    tag_latency = 2
    data_latency = 2
    response_latency = 2
    mshrs = 16
    tgts_per_mshr = 16
    write_buffers = 16


class L2(Cache):
    size = "2MiB"
    assoc = 16
    tag_latency = 10
    data_latency = 10
    response_latency = 10
    mshrs = 32
    tgts_per_mshr = 16
    write_buffers = 16


def make_bp():
    cond = LocalBP() if t["cond"] == "local" else TournamentBP()
    return BranchPredictor(
        conditionalBranchPred=cond,
        btb=SimpleBTB(numEntries=t["btb"], associativity=1),
        ras=ReturnAddrStack(numEntries=t["ras"]),
        indirectBranchPred=SimpleIndirectPredictor(),
    )


NCPU = 2
system = RiscvSystem()
system.clk_domain = SrcClockDomain(clock="2GHz", voltage_domain=VoltageDomain())
system.mem_mode = "timing"
system.mem_ranges = [AddrRange("2GiB")]
system.cache_line_size = 64

system.cpu = [RiscvO3CPU(cpu_id=i) for i in range(NCPU)]
system.l2bus = L2XBar()
system.membus = SystemXBar()
system.l2 = L2()
system.l2.cpu_side = system.l2bus.mem_side_ports
system.l2.mem_side = system.membus.cpu_side_ports

for cpu in system.cpu:
    cpu.branchPred = make_bp()
    cpu.icache = L1I()
    cpu.dcache = L1D()
    cpu.icache.cpu_side = cpu.icache_port
    cpu.dcache.cpu_side = cpu.dcache_port
    cpu.icache.mem_side = system.l2bus.cpu_side_ports
    cpu.dcache.mem_side = system.l2bus.cpu_side_ports
    cpu.createInterruptController()

system.mem_ctrl = MemCtrl()
system.mem_ctrl.dram = DDR4_2400_8x8()
system.mem_ctrl.dram.range = system.mem_ranges[0]
system.mem_ctrl.port = system.membus.mem_side_ports
system.system_port = system.membus.cpu_side_ports

# Timer: RTC -> CLINT so the `time` CSR works in SE mode (as in the paper's SE target).
system.rtc = RiscvRTC(frequency="10MHz")
system.clint = Clint(pio_addr=0x200000000, num_threads=NCPU)
system.clint.int_pin = system.rtc.int_pin
system.clint.pio = system.membus.mem_side_ports

proc = Process(pid=100)
proc.executable = cmd[0]
proc.cmd = cmd
proc.cwd = a.cwd
proc.env = []
proc.output = a.out
proc.errout = a.out
for cpu in system.cpu:
    cpu.workload = proc
    cpu.createThreads()

system.workload = SEWorkload.init_compatible(cmd[0])
root = Root(full_system=False, system=system)
m5.instantiate()
ev = m5.simulate()
print(f"exit: {ev.getCause()} code={ev.getCode()}", file=sys.stderr)
sys.exit(0)
