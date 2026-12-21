import random
N=8000;random.seed(1)
P={'per2':'01','TTNN':'1100','TTN':'110'}
def pat(v,n):return [(v>>i)&1 for i in range(n)]
P={'per2':pat(2,2),'TTNN':pat(3,4),'TTN':pat(3,3),'per8':pat(0x4b,8),'per16':pat(0xa539,16),'per32':pat(0x5c1d9a6b,32)}
# branch taken when bit==0
def sim(h,seq):
  t={};H=0;m=0;n=0
  for k,(pc,o) in enumerate(seq):
    i=(pc,H&((1<<h)-1));c=t.get(i,INIT);mis=(c>=2)!=o
    if pc==1 and k>len(seq)//2:m+=mis;n+=1
    t[i]=min(3,c+1) if o else max(0,c-1);H=H*2+o
  return m/n
for INIT in(0,1,2,3):
 print('init',INIT)
 for n,p in P.items():
  seq=[x for i in range(2*N) for x in((0,True),(1,p[i%len(p)]==0),(2,True))]
  print(n,[round(sim(h,seq),3) for h in(0,2,8,12)])
 r=[random.random()<.5 for _ in range(2*N)]
 print('B=A',[round(sim(h,[x for a in r for x in((0,a),(1,a),(2,True))]),3) for h in(0,2,8)])
