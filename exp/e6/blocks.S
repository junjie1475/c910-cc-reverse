.option norvc
.text
# D: 128 conditional branches, a0 = dir bytes (1=taken). returns cycles
.macro PRE
  li t0,300
9: addi t0,t0,-1
  bnez t0,9b
  rdcycle t5
.endm
.macro POST
  rdcycle t6
  sub a0,t6,t5
  ret
.endm
.globl d_run,d_units,j_run,j_units,i_run,i_units,n_run,n_units
.balign 64
d_run: PRE
  jr a1
.balign 4096
d_units:
.set i,0
.rept 128
  lbu t0,i(a0)
  bnez t0,1f
  addi t1,t1,1
  addi t1,t1,1
1: j 2f
  ret           # slot +20
2: addi t2,t2,1
  .rept 10
  nop
  .endr
.set i,i+1
.endr
  POST
.balign 64
j_run: PRE
  jr a1
.balign 4096
j_units:
.rept 128
  j 1f
  nop
  nop
  nop
  nop
  ret
1: j 2f
  nop
2: j 3f
  nop
3:
  .rept 7
  nop
  .endr
.endr
  POST
.balign 64
i_run: PRE
  jr a1
.balign 4096
i_units:
.set i,0
.rept 128
  ld t0,i*8(a0)
  jr t0
  nop
  j 2f          # A = +12
  j 2f          # B = +16
  ret           # +20
2:
  .rept 11
  nop
  .endr
.set i,i+1
.endr
  POST
.balign 64
n_run: PRE
  jr a1
.balign 4096
n_units:
.rept 128*17
  nop
.endr
  POST
# H: a0=pattern bytes, a1=n iterations
.globl h_run
.balign 64
h_run: rdcycle t5
1: lbu t0,0(a0)
  addi a0,a0,1
  beqz t0,2f
  addi t1,t1,1
2: addi a1,a1,-1
  bnez a1,1b
  POST
# RAS: ras_run(mask, action): 8 nested functions, 2 call sites each
.globl ras_run
.balign 64
ras_run: addi sp,sp,-32
  sd ra,0(sp)
  sd s0,8(sp)
  sd s1,16(sp)
  mv s0,a0
  mv s1,a1
  call r0
  rdcycle t6
  sub a0,t6,s0
  ld ra,0(sp)
  ld s0,8(sp)
  ld s1,16(sp)
  addi sp,sp,32
  ret
.macro RF n,m
.balign 64
r\n: addi sp,sp,-16
  sd ra,0(sp)
  andi t0,s0,1
  srli s0,s0,1
  beqz t0,1f
  call r\m
  ld ra,0(sp)
  addi sp,sp,16
  ret
1: call r\m
  nop
  ld ra,0(sp)
  addi sp,sp,16
  ret
.endm
RF 0,1
RF 1,2
RF 2,3
RF 3,4
RF 4,5
RF 5,6
RF 6,7
RF 7,8
.balign 64
r8: addi sp,sp,-16
  sd ra,0(sp)
  jalr s1
  li t0,300
9: addi t0,t0,-1
  bnez t0,9b
  ld ra,0(sp)
  addi sp,sp,16
  rdcycle s0
  ret
# ---- actions
.macro ACT name,cnt,ins:vararg
.globl \name
.balign 64
\name:
.rept \cnt
  \ins
.endr
  ret
.endm
.globl x_run
.balign 64
x_run: la t3,3f
  rdcycle t5
1: ld t0,0(a0)
  addi a0,a0,8
  add t0,t0,t3
  jr t0
  .balign 64
3: addi t1,t1,1
  j 4f
  nop
  nop
  addi t2,t2,1
  j 4f
  nop
4: addi a1,a1,-1
  bnez a1,1b
  POST
.globl a_none,a_none2
.balign 64
a_none: ret
.balign 64
a_none2: ret
ACT a_fencei1,1,fence.i
ACT a_fencei8,8,fence.i
ACT a_fencei64,64,fence.i
ACT a_fencei1024,1024,fence.i
ACT a_fence1,1,fence rw,rw
ACT a_fence8,8,fence rw,rw
ACT a_fence64,64,fence rw,rw
ACT a_nop8,8,nop
ACT a_nop64,64,nop
ACT a_nop1024,1024,nop
ACT a_csr64,64,csrw fcsr,x0
ACT a_pause64,64,.word 0x0100000f
.macro SYS name,nr,cnt
.globl \name
.balign 64
\name:
.rept \cnt
  li a0,0
  li a1,0
  li a2,0
  li a7,\nr
  ecall
.endr
  ret
.endm
SYS a_getpid1,172,1
SYS a_getpid8,172,8
SYS a_getpid64,172,64
SYS a_yield1,124,1
SYS a_yield64,124,64
SYS a_getuid64,174,64
SYS a_flushic1,259,1
.globl a_smc
.balign 64
a_smc: la t0,smcw
  lw t1,0(t0)
  sw t1,0(t0)
  fence.i
  .balign 64
smcw: nop
  ret
# RAS corruption: k calls never returned
.macro CORR name,k
.globl \name
.balign 64
\name: mv t3,ra
.rept \k
  jal ra,1f
1:
.endr
  mv ra,t3
  jr t3
.endm
CORR a_corr4,4
CORR a_corr64,64
.globl a_floodT,a_floodN,a_floodJ
.balign 4096
a_floodT: li t0,4
1:
.rept 16384
  beq x0,x0,.+4
.endr
  addi t0,t0,-1
  beqz t0,2f
  la t1,1b
  jr t1
2: ret
.balign 4096
a_floodN: li t0,4
1:
.rept 16384
  bne x0,x0,.+4
.endr
  addi t0,t0,-1
  beqz t0,2f
  la t1,1b
  jr t1
2: ret
.globl a_floodT8
.balign 4096
a_floodT8: li t0,4
1:
.rept 8192
  beq x0,x0,.+8
  nop
.endr
  addi t0,t0,-1
  beqz t0,2f
  la t1,1b
  jr t1
2: ret
.macro FLN n
.globl a_fN\n
.balign 65536
a_fN\n: li t0,4
1:
.rept \n
  bne x0,x0,.+8
.endr
  addi t0,t0,-1
  beqz t0,2f
  la t1,1b
  jr t1
2: ret
.endm
.macro FLT n
.globl a_fT\n
.balign 65536
a_fT\n: li t0,4
1:
.rept \n
  beq x0,x0,.+8
  nop
.endr
  addi t0,t0,-1
  beqz t0,2f
  la t1,1b
  jr t1
2: ret
.endm
FLN 16
FLN 64
FLN 256
FLN 512
FLN 1024
FLN 2048
FLN 4096
FLN 8192
FLT 16
FLT 64
FLT 256
FLT 512
FLT 1024
FLT 2048
FLT 4096
FLT 8192

#ifndef SLOT_N
#define SLOT_N 1
#define SLOT_INS nop
#define SLOT_NR 172
#endif
.globl a_slot
.balign 65536
a_slot: li a7,SLOT_NR
.rept SLOT_N
  SLOT_INS
.endr
  ret
.balign 65536
# indirect microtests: y_run(kind, n): fixed target known early
.globl z_run,z_a,z_b
.balign 64
z_run: rdcycle t5
1: addi t1,t1,1
  ld t0,0(a0)
  jr t0
  .balign 64
z_a: addi t2,t2,1
4: addi a1,a1,-1
  bnez a1,1b
  POST
  .balign 64
z_b: addi t2,t2,1
  addi a1,a1,-1
  bnez a1,1b
  POST
.globl y_j,y_jr,y_jalr,y_ld
.macro YY name,ins:vararg
.balign 64
\name: la t3,3f
  la t4,ycell
  sd t3,0(t4)
  rdcycle t5
1: addi t1,t1,1
  \ins
  .balign 64
3: addi t2,t2,1
  addi a1,a1,-1
  bnez a1,1b
  POST
.endm
YY y_j,j 3f
YY y_jr,jr t3
YY y_jalr,jalr t0,t3
YY y_ld,ld t0,0(t4); jr t0
.section .bss
.balign 64
ycell: .zero 64
.text
.section .note.GNU-stack,"",@progbits
