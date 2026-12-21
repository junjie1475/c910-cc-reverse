import sim
meas=[l.split() for l in open(__import__('sys').argv[1])]
def coll(q):
    o=[q[0]]
    for c in q[1:]:
        if c!=o[-1]: o.append(c)
    return "".join(o)
pols=sim.POLS
tot={p:0 for p in pols}; mx={p:0 for p in pols}
print("seq".ljust(17)+"meas  m_est"+"".join(p[:6].rjust(7) for p in pols))
for q,c in meas:
    c=float(c); L=len(q); qc=coll(q); same=L-len(qc)
    m=(c-1-(L-same))/13.0
    pr=[sim.run(p,qc) for p in pols]
    for p,v in zip(pols,pr): tot[p]+=abs(v-m); mx[p]=max(mx[p],abs(v-m))
    print(q.ljust(17)+("%5.0f %5.2f"%(c,m))+"".join(("%.2f"%v).rjust(7) for v in pr))
print("sum|err|".ljust(28)+"".join(("%.1f"%tot[p]).rjust(7) for p in pols))
print("max|err|".ljust(28)+"".join(("%.1f"%mx[p]).rjust(7) for p in pols))
