.text
.globl th_civa      # th.dcache.civa a0
th_civa:
 .word 0x0275000b
 ret
.globl th_sync
th_sync:
 .word 0x0180000b
 ret
.globl rd_cycle
rd_cycle:
 rdcycle a0
 ret
.globl rd_time
rd_time:
 rdtime a0
 ret
.globl time_load    # a0=addr -> cycles
time_load:
 fence rw,rw
 rdcycle t0
 ld t1,0(a0)
 fence rw,rw
 rdcycle t2
 sub a0,t2,t0
 ret
.globl time_empty
time_empty:
 fence rw,rw
 rdcycle t0
 fence rw,rw
 rdcycle t2
 sub a0,t2,t0
 ret
.globl touch
touch:
 ld t1,0(a0)
 ret
