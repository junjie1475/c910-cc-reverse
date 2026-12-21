# generates k.S.  a0=data ptr a1=count a3=1 a4=aux a5=table
o=[".option norvc",".text"]
def slow(r,k=6): return [f"mul {r},{r},a3"]*k
def fn(n,b): o.extend([".balign 64",f".globl {n}",f"{n}:"]+b)
def loopend(l): return ["addi a1,a1,-1",f"bnez a1,{l}","ret"]
# conditional: K=6 (slow resolve) / K=0
for k in(6,0):
  fn(f"cond{k}",["1: ld t0,0(a0)","addi a0,a0,8"]+slow("t0",k)+["bnez t0,2f","nop","2: nop"]+loopend("1b"))
  fn(f"nobr{k}",["1: ld t0,0(a0)","addi a0,a0,8"]+slow("t0",k)+["snez t0,t0","nop","2: nop"]+loopend("1b"))
# indirect: data holds index 0..15, targets 16B apart starting at a5
for nm,j in(("ind","jr t3"),("dir","j 9f")):
  b=["la a5,8f","1: ld t3,0(a0)","addi a0,a0,8","slli t3,t3,4","add t3,t3,a5"]+slow("t3")+[j,".balign 16","8:"]
  for i in range(16): b+=["9: j 7f" if i==0 else "j 7f","nop","nop","nop"]
  fn(nm,b+["7:"]+loopend("1b"))
# leaf called from 16 random sites. site = 16B
def ras(nm,link,jr,const):
  b=["mv a6,ra","la a5,8f","la a7,6f","1: ld t3,0(a0)","addi a0,a0,8","slli t3,t3,4","add t3,t3,a5","jr t3",".balign 16","8:"]
  for i in range(16): b+=[f"jal {link},5f","j 7f","nop","nop"]
  b+=["6: j 7f","nop","5:"]
  b+=[f"mv {link},a7" if const else "nop"]+slow(link)+[jr.format(link),"nop"]
  fn(nm,b+["7: addi a1,a1,-1","bnez a1,1b","jr a6"])
ras("ras_ok","ra","jr {}",0); ras("ras_nohint","t4","jr {}",0)
ras("ras_mis","ra","jr {}",1); ras("ras_nohint_const","t4","jr {}",1)
# recursion: depth a2, rounds a1, random call site by conditional branch
for nm,l in(("rec_ra","ra"),("rec_t4","t4")):
  fn(nm,["mv a6,ra","1: mv t5,a2",f"jal {l},5f","addi a1,a1,-1","bnez a1,1b","jr a6",
   "5: addi sp,sp,-16",f"sd {l},0(sp)","addi t5,t5,-1","beqz t5,4f","ld t0,0(a0)","addi a0,a0,8","beqz t0,3f",
   f"jal {l},5b","j 4f","nop",f"3: jal {l},5b","nop",f"4: ld {l},0(sp)","addi sp,sp,16"]+slow(l)+[f"jr {l}"])
# chains, a1 passes
def chain(nm,N,blk): fn(nm,["1:"]+[f".rept {N}"]+blk+[".endr","addi a1,a1,-1","beqz a1,2f","la t6,1b","jr t6","2: ret"])
Ns=[16,64,256,512,1024,2048,4096,8192,16384]
for N in Ns:
  chain(f"jd{N}",N,["j .+8","nop"]); chain(f"nd{N}",N,["nop","nop"])
  if N<=8192: chain(f"cb{N}",N,["mul t0,a3,a4"]+slow("t0",4)+["bnez t0,.+12","nop","nop"])
open("k.S","w").write("\n".join(o)+"\n.section .note.GNU-stack,\"\",@progbits\n")
t="".join(f"X({N})" for N in Ns); u="".join(f"X({N})" for N in Ns if N<=8192)
open("chains.h","w").write(f"#define ALLN {t}\n#define CBN {u}\n")
