SEQS=["ABCD","ABCDE","ABCDEF","ABCDEFG","ABCDEFGH","ABCDAE","ABCDAEAF","ABCDABCE","AAAABCDE","ABACADAE",
 "ABCDEDCB","ABCDEABCDF","ABCADBCE","ABCDBE","ABCDCE","ABCDDE","ABCDEAB","ABCDEBA","ABACABADE",
 "ABCDEDCBA","ABCDEEDCBA","AABBCCDDEE","ABCDEEEE","ACEBD","AECBD","EDCBA","A","AB","ABCDEFGHIJKLMNOP","ABCDAEBF","ABCDEAFB","ABACAD","ABCDAEB","ABCDEC"]
HDR=".option norvc\n.option norelax\n.text\n"
tab=[]
with open("srepl.S","w") as f:
    f.write(HDR)
    for T in [8192,32768]:
        NB=16; items=[]
        for s,q in enumerate(SEQS):
            name="sr%d_%d"%(T,s); base=0x100+s*64; occ={}
            labs=[]
            for j,c in enumerate(q):
                b=ord(c)-65; k=occ.get(b,0); occ[b]=k+1; assert j<16
                labs.append((b*T+base+4*j,"%s_v%d"%(name,j)))
            for j,(off,lab) in enumerate(labs):
                tgt=labs[j+1][1] if j+1<len(labs) else name
                items.append((off,"%s: j %s\n"%(lab,tgt),4))
            items.append((NB*T+0x1000+16*s,".globl %s\n%s: addi a0,a0,-1\nbltz a0,%s_d\nj %s\n%s_d: ret\n"%(name,name,name,labs[0][1],name),16))
            tab.append((name,T,q))
        items.sort(); cur=0
        f.write(".balign 65536\nsr%d_R:\n"%T)
        for off,txt,sz in items:
            assert off>=cur
            if off>cur: f.write(".skip %d\n"%(off-cur))
            f.write(txt); cur=off+sz
# D-side rodata chains: lines at stride T in a const array, chain per sequence uses distinct line offset base
with open("dtab.h","w") as f:
    for t in tab: f.write("extern void %s(long);\n"%t[0])
    f.write("struct ent{void(*fn)(long);long T;const char*q;};\nstatic struct ent ents[]={\n")
    for t in tab: f.write('{%s,%d,"%s"},\n'%t)
    f.write("};\n#define NENT %d\n"%len(tab))
