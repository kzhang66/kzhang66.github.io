"""Run python nodes.py PATH_TO_REFERENCE > nodes.dat."""
from phase import *
import math, struct
rows,cuts=geom(Q(0)); j=0
strings=(src/'lift13.txt').read_text().split()
mat=list(map(float,strings))
for dec,v in zip(strings,mat):
    assert Q(math.nextafter(v,-math.inf))+Q(v)<2*Q(dec)<Q(v)+Q(math.nextafter(v,math.inf))
assert len(mat)==143
def emit(x,tol=Q('1e-12')):
    assert abs(Q(float(x))-x)<tol
    print(struct.unpack('>Q',struct.pack('>d',float(x)))[0])
for x,u,m,l in rows:
    emit(Q(x,S)); emit(Q(u,S))
    assert m==0 or Q(m,S)>Q('1e-28')
    emit(Q(m,S), max(Q(m,S)*Q('1e-13'),Q('1e-50')))
for i in range(13):
    assert sum(abs(Q(v)) for v in mat[i*11:i*11+11])<Q('1.1')
    for j in range(11): emit(mat[i*11+j])
for k in range(1,13):
    if k==7: continue
    b=cuts[k][0]
    lam=math.sqrt(b/S)
    assert Q(lam)**2>Q('3e-16') and abs(Q(lam)**2-Q(b,S))<Q(b,S)*Q('1e-13')
    emit(lam)
