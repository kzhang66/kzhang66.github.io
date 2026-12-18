"""Exact phase geometry. Evaluate polynomial inequalities in the Bernstein basis."""
from fractions import Fraction as F
from math import comb
from pathlib import Path
from zipfile import ZipFile
import sys
if not __debug__: raise RuntimeError("Keep assertions enabled")
def read(fn):
    if len(sys.argv)==2: return (Path(sys.argv[1])/fn).read_bytes()
    with ZipFile(Path(__file__).with_name('inputs.zip')) as z:return z.read(fn)
D=F('3.29462462351828166')
M=8*10**20
def data(fn,n):
    a=[tuple(map(int,l.split())) for l in read(fn).splitlines()]
    assert len(a)==21 and all(len(r)==12*n+1 for r in a)
    return [tuple(r) for r in zip(*a)]
A=data('phase/arc.txt',12)
B=data('extrapolate/wide13.txt',13)
C=data('ext/extarc.txt',13)
def mid(a):
    return [F(sum(row[::4])-sum(row[2::4]),M) for row in a]
def controls(a,n,v0,v1):
    # The common variable is v = s-d. Put v=v0+(v1-v0)*w on 0<=w<=1.
    alpha,beta=(1+2*v0/D,2*(v1-v0)/D) if n==12 else (v0/F('.16'),(v1-v0)/F('.16'))
    p=[[F(1)]+[F(0)]*20,[alpha,beta]+[F(0)]*19]
    for k in range(2,21):
        p.append([2*alpha*x+2*beta*y-z for x,y,z in zip(p[-1],[0]+p[-1],p[-2])])
    def row(c):
        x=[sum(a*b for a,b in zip(c,d))/M for d in zip(*p)]
        return [sum(x[k]*F(comb(i,k),comb(20,k)) for k in range(i+1)) for i in range(21)]
    cuts=[row(c) for c in a[:n+1]]
    centers=[row(c) for c in a[n+1::11]]
    return list(zip(zip(*cuts),zip(*centers)))
def check():
    assert mid(B)==mid(C)
    for c,u in controls(A,12,-D,F('.060')):
        for b,r,y in [(-c[1],-c[2],-u[0]),(c[11],c[10],u[11])]:
            assert b>F('31.89') and r-F('.415')>F('23.65') and r+F('.415')<F('32.47')
            assert F('35.97')<y<F('44.74') and F('3.9')<y-b<F('4.6')
            assert F('7.3')+F('.415')<b-r<F('9.1')-F('.415')
            assert F('6.8')+F('.415')+F('4.57')<y-r<11-F('.415')+3
        assert c[11]>F('36.08') and c[10]-F('.415')>F('27.55')
        assert -c[1]<F('36.11') and -c[2]<F('28.02')
    for c,u in controls(A,12,F('-.12'),F('.060')):
        assert F('31.89')<-c[1]<F('32.13') and -c[2]<F('24.32') and c[9]<F('24.25')
        assert c[11]>F('40.18') and c[10]-F('.415')>F('31.37')
        assert max(map(abs,c[3:9]))<F('17.10')
    a=controls(A,12,F('-.021'),F('.021'))
    b=controls(B,13,F('-.021'),F('.021'))
    for (c,u),(k,w) in zip(a,b):
        assert max(abs(c[i]-k[i+1]) for i in range(1,11))<F('.00002')
        assert max(abs(u[i]-w[i+1]) for i in range(2,10))<F('.0001')
        for sign,T,J,L,Z,Y in [(-1,1,2,3,0,2),(1,12,11,10,12,10)]:
            assert F('40.34')<sign*k[T]<F('40.40')
            assert F('31.94')<sign*k[J]<32
            assert F('44.68')<sign*w[Z]<F('44.77')
            assert F('24.1')<sign*k[L]<F('24.25')
            assert F('3.73')<sign*(w[Y]-k[L])<F('3.78')
    for c,u in controls(B,13,F('-.00026'),F('.00026')):
        for sign,J,L in [(-1,2,3),(1,11,10)]:
            assert abs(sign*c[J]-F('31.9721'))<F('.00038')
            assert abs(sign*c[L]-F('24.16884124'))<F('.0004')
    z=mid(C)
    for s in [-1,1]:
        def start(i):
            cell=6+s*i
            return s*sum((-s)**k*t for k,t in enumerate(z[14+11*cell:25+11*cell]))
        assert start(4)<F('27.7964')
        assert F('44.5916')<start(6)<F('44.5918')
        assert abs(s*z[12 if s==1 else 1]-F('40.37166311'))<F('1e-8')
    a=[F(x.decode()) for x in read('phase/lift13.txt').split()]
    assert len(a)==13*11 and max(sum(map(abs,a[i:i+11])) for i in range(0,len(a),11))<F('1.10')
    print('All nominal phase, alignment, endpoint and lift tests passed in rational arithmetic.')
if __name__=='__main__': check()
