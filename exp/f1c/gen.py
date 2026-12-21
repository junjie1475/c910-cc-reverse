import re
o=[]; w=o.append
w("    .text\n    .option norvc")
# reuse f1a's ind_loop and ret_loop_R/J by extracting from f1a asm
src=open("../f1a/bp_asm.S").read()
def grab(start,end):
    i=src.index(start); j=src.index(end,i); return src[i:j]
w(grab("    .globl ind_loop\n","    .globl ind_loop_h\n"))
w(grab("    .globl ret_loop_R\n","    .globl jchain_16\n"))
# nested chain (same as f1b): a0 sel bytes, a1 n, a2 depth
DMAX=24
w("""    .globl rasnest
rasnest:
    addi sp, sp, -16
    sd ra, 8(sp)
    li t2, 0
1:  mv a3, a2
    lbu t0, 0(a0)
    beqz t0, 3f
    .balign 16
2:  jal ra, g_1
    j 4f
    .balign 16
3:  jal ra, g_1
    j 4f
    .balign 16
4:  addi a0, a0, 1
    addi a1, a1, -1
    bnez a1, 1b
    mv a0, t2
    ld ra, 8(sp)
    addi sp, sp, 16
    ret
""")
for i in range(1,DMAX+1):
    nxt = f"jal ra, g_{i+1}" if i<DMAX else "nop"
    w(f"""    .balign 32
g_{i}:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    {nxt}
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret""")
# sequential (non-nested) control: rasseq_D calls h_1..h_D one after another (depth 1)
SEQ=[1,2,4,6,7,8,9,10,12,16,20,24]
for i in range(1,DMAX+1):
    w(f"""    .balign 32
h_{i}:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz zero, 1f
    nop
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret""")
for d in SEQ:
    w(f"""    .globl rasseq_{d}
    .balign 64
rasseq_{d}:
    addi sp, sp, -16
    sd ra, 8(sp)
    li t2, 0
1:""")
    for i in range(1,d+1): w(f"    jal ra, h_{i}")
    w("""    addi a1, a1, -1
    bnez a1, 1b
    ld ra, 8(sp)
    addi sp, sp, 16
    ret""")
open("bp_asm.S","w").write("\n".join(o)+"\n")
with open("seq.h","w") as f:
    for d in SEQ: f.write(f"long rasseq_{d}(const unsigned char*,long,long);\n")
    f.write("static struct {int d; long(*f)(const unsigned char*,long,long);} SEQ[]={"+",".join(f"{{{d},rasseq_{d}}}" for d in SEQ)+"};\n")
# data table for ind_loop
o2=["    .data","    .balign 8","ind_loop_tbl:"]+[f"    .dword ind_loop_t{i}" for i in range(8)]
open("bp_asm.S","a").write("\n".join(o2)+"\n")
