import random, itertools
W=4
class Pol:
    def __init__(s,name): s.name=name; s.lines=[None]*W; s.t=0; s.meta=[0]*W; s.tree=[0]*3; s.rng=random.Random(1)
    def access(s,x):
        s.t+=1
        if x in s.lines:
            i=s.lines.index(x); s.hit(i); return 0
        if None in s.lines: i=s.lines.index(None)
        else: i=s.victim()
        s.lines[i]=x; s.fill(i); return 1
    def touch_tree(s,i):
        # tree PLRU: bits point toward victim; on access point away
        s.tree[0]= 1 if i<2 else 0
        if i<2: s.tree[1]= 1 if i==0 else 0
        else: s.tree[2]= 1 if i==2 else 0
    def tree_victim(s):
        if s.tree[0]==0: return 0 if s.tree[1]==0 else 1
        return 2 if s.tree[2]==0 else 3
    def hit(s,i):
        n=s.name
        if n in("LRU","MRU"): s.meta[i]=s.t
        elif n=="LIP": s.meta[i]=s.t
        elif n=="PLRU": s.touch_tree(i)
        elif n=="LFU": s.meta[i]+=1
        elif n=="NRU": s.meta[i]=1; 
        elif n in("SRRIP","BRRIP"): s.meta[i]=0
        elif n=="2ndCh": s.meta[i]=1
        if n=="NRU" and all(s.meta[j]==1 for j in range(W)):
            s.meta=[0]*W; s.meta[i]=1
    def fill(s,i):
        n=s.name
        if n in("LRU","MRU","FIFO"): s.meta[i]=s.t
        elif n=="LIP": s.meta[i]=-s.t   # insert at LRU position
        elif n=="PLRU": s.touch_tree(i)
        elif n=="LFU": s.meta[i]=1
        elif n=="NRU":
            s.meta[i]=1
            if all(s.meta[j]==1 for j in range(W)): s.meta=[0]*W; s.meta[i]=1
        elif n=="SRRIP": s.meta[i]=2
        elif n=="BRRIP": s.meta[i]=2 if s.rng.random()<1/32 else 3
        elif n=="2ndCh": s.meta[i]=0; s.fq=getattr(s,'fq',[]); s.fq.append(i)
    def victim(s):
        n=s.name
        if n in("LRU","FIFO","LIP"): return min(range(W),key=lambda j:s.meta[j])
        if n=="MRU": return max(range(W),key=lambda j:s.meta[j])
        if n=="PLRU": return s.tree_victim()
        if n=="LFU": return min(range(W),key=lambda j:(s.meta[j],j))
        if n=="Random": return s.rng.randrange(W)
        if n=="NRU": return min(j for j in range(W) if s.meta[j]==0)
        if n in("SRRIP","BRRIP"):
            while True:
                for j in range(W):
                    if s.meta[j]==3: return j
                s.meta=[m+1 for m in s.meta]
        if n=="2ndCh":
            while True:
                j=s.fq.pop(0)
                if s.meta[j]: s.meta[j]=0; s.fq.append(j)
                else: return j
POLS=["LRU","FIFO","PLRU","Random","MRU","LIP","LFU","NRU","SRRIP","BRRIP","2ndCh"]
def run(pol,seq,periods=400,warm=100,seeds=20):
    tot=0; cnt=0
    for sd in range(seeds if pol in("Random","BRRIP") else 1):
        p=Pol(pol); p.rng=random.Random(sd)
        for k in range(periods):
            m=sum(p.access(x) for x in seq)
            if k>=warm: tot+=m; cnt+=1
    return tot/cnt
SEQS={
 "c4":"ABCD","c5":"ABCDE","c6":"ABCDEF","c8":"ABCDEFGH",
 "s1":"ABCDAE","s2":"ABCDAEAF","s3":"ABCDABCE","s4":"AAAABCDE","s5":"ABACADAE",
 "s6":"ABCDEDCB","s7":"ABCDEABCDF","s8":"ABCADBCE","s9":"ABCDBE","s10":"ABCDCE",
 "s11":"ABCDDE","s12":"ABCDEAB","s13":"ABCDEBA","s14":"ABACABADE",
}
if __name__=="__main__":
    print("seq".ljust(12)+"".join(p[:6].rjust(7) for p in POLS))
    for k,v in SEQS.items():
        print((k+":"+v).ljust(12)+"".join(("%.2f"%run(p,v)).rjust(7) for p in POLS))
