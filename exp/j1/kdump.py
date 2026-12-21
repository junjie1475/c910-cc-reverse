import sys,struct
# usage: kdump.py addr_hex len out
addr=int(sys.argv[1],16); ln=int(sys.argv[2]); out=sys.argv[3]
f=open('/proc/kcore','rb'); h=f.read(64)
phoff=struct.unpack_from('<Q',h,32)[0]; phentsz,phnum=struct.unpack_from('<HH',h,54)
f.seek(phoff); ph=f.read(phentsz*phnum)
for i in range(phnum):
    t,fl,off,va,pa,fsz,msz,al=struct.unpack_from('<IIQQQQQQ',ph,i*phentsz)
    if t==1 and va<=addr<va+msz:
        f.seek(off+addr-va); open(out,'wb').write(f.read(ln)); print("dumped",hex(addr),ln); break
else: print("not found")
