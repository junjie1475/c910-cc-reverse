# per-delta table: B2 oppose miss fraction by flipped history bit; validity from T/NT baselines
import re,sys,collections
for f in sys.argv[1:]:
    T=collections.OrderedDict()
    for l in open(f):
        m=re.match(r'two d (\S+) flip (\S+) .*?\| T (.*?) NT (.*?) (?:indep .*?)?corr (.*?) oppose (.*)',l)
        if m:
            d,k,t,n,c,o=m.groups(); ok=set((t+' '+n).split())=={'0.000'}
            c=c.split();o=o.split(); T.setdefault(d,[]).append(f"{k}:{o[1]}/{o[3]}"+('' if ok else '!'))
    for d in T: print(d,' '.join(T[d]))
