#!/bin/bash
set -x
uname -a; nproc; id; sudo -n true && echo SUDO_OK
gcc --version | head -1; which objdump python3
gcc -O2 -o probe probe.c && ./probe && sudo ./probe | tail -3
cat /proc/sys/net/core/bpf_jit_enable /proc/sys/kernel/unprivileged_bpf_disabled /proc/sys/kernel/kptr_restrict
sudo grep -E ' (handle_exception|ret_from_exception|ret_from_syscall|ret_from_syscall_rejected|handle_syscall|check_syscall_nr|sys_getpid|__riscv_sys_getpid|__sys_getpid|sys_ni_syscall|do_trap_ecall_u|sys_call_table|_stext|_etext|__switch_to|sys_sched_yield|__arm64_sys_getpid|ksys_pread64|sys_pread64)$' /proc/kallsyms | tee $OUT/ksyms.txt
HE=$(awk '/ handle_exception$/{print $1}' $OUT/ksyms.txt)
GP=$(awk '/ sys_getpid$/{print $1}' $OUT/ksyms.txt)
for A in $HE $GP; do sudo python3 kdump.py $A 1536 $OUT/k_$A.bin && objdump -D -b binary -m riscv:rv64 --adjust-vma=0x$A $OUT/k_$A.bin | head -420; done
gcc -O2 -o bench bench.c bench_asm.S && ./bench 1
