import random
random.seed(12345)
HDR=".option norvc\n.option norelax\n.text\n"
def cyc(n):
    p=list(range(n)); random.shuffle(p); return p
# sled
with open("sled.S","w") as f:
    f.write(HDR+".globl sled_start\n.globl sled_end\n.balign 4096\nsled_start:\n.rept 131072\nnop\n.endr\nsled_end:\nret\n")
tab=[]
def emit_layout(f, items, base):
    # items: list of (offset, text) sorted; emit with .skip
    items.sort(); cur=0
    f.write(".balign 65536\n%s:\n"%base)
    for off,txt,size in items:
        assert off>=cur,(off,cur)
        if off>cur: f.write(".skip %d\n"%(off-cur))
        f.write(txt); cur=off+size
def chain_fn(f,name,offs):
    # offs: list of block offsets (address order); random cycle among them
    n=len(offs); order=cyc(n)
    items=[]
    nxt={}
    for k in range(n): nxt[order[k]]=order[(k+1)%n] if k+1<n else None
    for i,o in enumerate(offs):
        t = ("%s_b%d"%(name,nxt[i])) if nxt[i] is not None else name
        items.append((o,"%s_b%d: j %s\n"%(name,i,t),4))
    return items,order[0]
with open("ichain.S","w") as f:
    f.write(HDR)
    for kb in [4,8,12,16,20,24,28,32,40,48,64,96,128,256]:
        for bs in [64,8]:
            nj=kb*1024//64; name="ch%d_%d"%(bs,kb)
            items,first=chain_fn(f,name,[i*bs for i in range(nj)])
            f.write(".balign 64\n.globl %s\n%s: addi a0,a0,-1\nbltz a0,%s_d\nj %s_b%d\n%s_d: ret\n"%(name,name,name,name,first,name))
            emit_layout(f,items,name+"_R")
            tab.append(("chain",name,bs,kb,nj))
with open("iline.S","w") as f:
    f.write(HDR)
    B=256;K=1024
    for d in [4,8,16,32,64,128]:
        name="il%d"%d; order=cyc(K); items=[]
        pos={order[k]:k for k in range(K)}
        for i in range(K):
            k=pos[i]; t=("%s_b%d"%(name,order[k+1])) if k+1<K else name
            items.append((i*B,"%s_b%d: j %s_c%d\n"%(name,i,name,i),4))
            items.append((i*B+d,"%s_c%d: j %s\n"%(name,i,t),4))
        f.write(".balign 64\n.globl %s\n%s: addi a0,a0,-1\nbltz a0,%s_d\nj %s_b%d\n%s_d: ret\n"%(name,name,name,name,order[0],name))
        emit_layout(f,items,name+"_R")
        tab.append(("iline",name,d,0,2*K))
with open("iassoc.S","w") as f:
    f.write(HDR)
    NM=24
    for T in [4096,8192,16384,32768,65536]:
        items=[]; ent=""
        NM=24 if T<65536 else 15
        for N in range(1,NM+1):
            name="ia%d_%d"%(T,N); order=cyc(N)
            pos={order[k]:k for k in range(N)}
            for i in range(N):
                k=pos[i]; t=("%s_b%d"%(name,order[k+1])) if k+1<N else name
                items.append((i*T+N*128,"%s_b%d: j %s\n"%(name,i,t),4))
            items.append((NM*T+3584+(N-1)*16,".globl %s\n%s: addi a0,a0,-1\nbltz a0,%s_d\nj %s_b%d\n%s_d: ret\n"%(name,name,name,name,order[0],name),16))
            tab.append(("iassoc",name,T,N,N))
        emit_layout(f,items,"ia%d_R"%T)
with open("itab.h","w") as f:
    for t in tab: f.write("extern void %s(long);\n"%t[1])
    f.write("struct ent{const char*kind;const char*name;void(*fn)(long);long p1,p2,nj;};\nstatic struct ent ents[]={\n")
    for t in tab: f.write('{"%s","%s",%s,%d,%d,%d},\n'%(t[0],t[1],t[1],t[2],t[3],t[4]))
    f.write("};\n#define NENT %d\n"%len(tab))
