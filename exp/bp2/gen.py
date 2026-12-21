o=[".option norvc",".text"]; H=[]
def slow(r,k=6): return [f"mul {r},{r},a3"]*k
def fn(n,b): o.extend([".balign 4096",f".globl {n}",f"{n}:"]+b)
# (1) leaf from 16 random sites, L random 16-way indirect jumps inside leaf to scrub history, then return
Ls=[0,1,2,3,4,6]
for L in Ls:
 for nm,link,const in(("ret","ra",0),("jr","t4",0),("retmis","ra",1)):
  b=["mv a6,ra","la a5,8f","la a7,6f","1: ld t3,0(a0)","addi a0,a0,8","slli t3,t3,4","add t3,t3,a5","jr t3",".balign 16","8:"]
  for i in range(16): b+=[f"jal {link},5f","j 7f","nop","nop"]
  b+=["6: j 7f","nop","5:"]
  for q in range(L):
   b+=[f"la t1,{20+q}f","ld t3,0(a0)","addi a0,a0,8","slli t3,t3,4","add t3,t3,t1","jr t3",".balign 16",f"{20+q}:"]
   for i in range(16): b+=[f"j {40+q}f","nop","nop","nop"]
   b+=[f"{40+q}:"]
  b+=[f"mv {link},a7" if const else "nop"]+slow(link)+[f"jr {link}","nop","7: addi a1,a1,-1","bnez a1,1b","jr a6"]
  fn(f"s_{nm}_{L}",b)
 H.append(f"S({L})")
# (2) straight-line nest of D distinct functions, no conditional branches; every return has its own site
Ds=[1,2,3,4,6,7,8,9,10,12,14,15,16,17,18,20,24,28,31,32,33,34,36,40,48,64,65,80]
for D in Ds:
 for nm,l in(("ret","ra"),("jr","t4")):
  b=["mv a6,ra",f"1: jal {l},100f","addi a1,a1,-1","bnez a1,1b","jr a6"]
  for i in range(D):
   b+=[f"{100+i}: addi sp,sp,-16",f"sd {l},0(sp)"]
   b+=[f"jal {l},{101+i}f"] if i<D-1 else ["nop"]
   b+=[f"ld {l},0(sp)","addi sp,sp,16"]+slow(l)+[f"jr {l}"]
  fn(f"n_{nm}_{D}",b)
# (3) taken-jump chains by stride
Ns=[8,16,32,48,64,96,128,192,256,512]; Ss=[8,16,32,64]
for S in Ss:
 for N in Ns: fn(f"j_{S}_{N}",["1:"]+[f".rept {N}",f"j .+{S}"]+["nop"]*(S//4-1)+[".endr","addi a1,a1,-1","beqz a1,2f","la t6,1b","jr t6","2: ret"])
open("k.S","w").write("\n".join(o)+"\n.section .note.GNU-stack,\"\",@progbits\n")
open("t.h","w").write("#define SS "+"".join(H)+"\n#define NN "+"".join(f"N({d})" for d in Ds)+"\n#define JJ "+"".join(f"J({s},{n})" for s in Ss for n in Ns)+"\n")
