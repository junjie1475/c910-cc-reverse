import re,sys,glob
cur=None
for f in glob.glob(sys.argv[1]+'/*/log.txt'):
  D={}
  for l in open(f):
    m=re.match(r'===== RUN \d+\s+label=(\S+)',l)
    if m: cur=m[1];D[cur]=[]
    m=re.search(r'N=(\d+) .*mean=([\d.]+)',l)
    if m: D[cur].append((int(m[1]),float(m[2])))
  for k,v in D.items(): print(k.ljust(9),' '.join(f'{n}:{c/n:.2f}' if len(sys.argv)<3 else f'{n}:{c:.0f}' for n,c in v))
