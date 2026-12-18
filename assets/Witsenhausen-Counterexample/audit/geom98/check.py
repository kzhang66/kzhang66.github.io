"""Check the path implications using integers. Run by verify.py."""
import numpy as np
from pathlib import Path
from fractions import Fraction as F
import hashlib
D=Path(__file__).resolve().parent
S=10**11
threshold=F('0.166922311')+F(1,25)*F(1,25)**2*F(5,12)
target=int(threshold*S)+1
print('integer ceiling',target)
def data(name):
    p=D/'build'/name
    print(name,hashlib.sha256(p.read_bytes()).hexdigest())
    return np.loadtxt(p,dtype=np.int64)
m=data('margins')
assert m.shape==(1201,21)
assert np.array_equal(m[:,0],np.arange(-600,601))
print('minimum red through 11.4',m[abs(m[:,0])<=285,2:].min())
assert m[abs(m[:,0])<=285,2:].min()>target
e=np.loadtxt(D/'build'/'edges',dtype=np.int64)
e=e[np.lexsort((e[:,1],e[:,0]))]
print('ordered edges',hashlib.sha256(e.astype('<i8').tobytes()).hexdigest())
pairs=[(i,j) for i in range(-600,601) for j in range(i+88, min(i+200,601))]
pairs+=[(i if i>=-600 else -10000,j if j<=600 else 10000) for i in range(-601,601) for j in range(i+1,602) if i==-601 or j==601 or j-i>=200]
assert np.array_equal(e[:,:2],np.array(sorted(pairs)))
def test(span,lo,hi):
    x=e[(e[:,0]<=span)&(e[:,1]>=-span)]
    g=x[:,1]-x[:,0]
    print('span',span,'non GG and open',x[:,3:].min())
    assert x[:,3:].min()>target
    a={int(i):int(x[g==i,2].min()) for i in set(g)}
    n=F(1,25)
    for val,sgn in [(F(lo),1),(F(hi),-1)]:
        j=int(val/n)
        rest=[v for i,v in a.items() if (j-i)*sgn>=0] if sgn>0 else [v for i,v in a.items() if i>j]
        b=(1-val/n+j)*a[j]+(val/n-j)*a[j+1]
        print(val,'outside',min(rest),'interpolated',b)
        assert min(rest)>target and b>target
test(100,'6.193','7.222')
test(0,'6.259','6.859')
test(130,'6.134','7.460')
floor=int((D/'build'/'price').read_text().split()[1])
print('unconditional floor',floor,'corrected',F(floor,S)-F(1,37500))
assert F(floor,S)-F(1,37500)>F('.16576594335')
for span,limit in [(295,17),(323,22)]:
    z=m[abs(m[:,0])<=span,limit-14:].min()
    print('risk-bin exclusion',span,limit,z)
    assert z>target

edge=e
for i,j,k in [(130,163,145),(163,200,140)]:
    ok=(i<=edge[:,0])&(edge[:,0]<=j)&(edge[:,1]-edge[:,0]<=k)
    val=edge[ok,2:4].min()  # G,G or G,D
    print('rounded outer gap',i,j,k,int(val))
    assert val>16694897767
