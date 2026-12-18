"""Rational transfer between the small thirteen-cell arc and the C94 reference."""
from fractions import Fraction as F
from pathlib import Path
from math import isqrt
import json

D=Path(__file__).resolve().parent
A=[[F(int(k),8*10**20) for k in row.split()] for row in (D/'extarc.txt').read_text().splitlines()]
ref=json.loads((D/'I94.json').read_text(),parse_float=F)
a=ref['cuts']
assert len(A)==21 and len(A[0])==157 and all(not any(row) for row in A[5:])
def col(i): return [r[i] for r in A[:5]]
def at(i): return A[0][i]-A[2][i]+A[4][i]
def slope(i): return 250*sum(j*j*abs(v) for j,v in enumerate(col(i)))
def rebase(c,alpha,beta):
    # Chebyshev coefficients of sum c[k] T_k(alpha + beta*z)
    n=len(c)
    prev=[F(0)]*n
    point=[F(1)]+[F(0)]*(n-1)
    ans=[F(0)]*n
    for k,b in enumerate(c):
        ans=[x+b*y for x,y in zip(ans,point)]
        if k+1==n:break
        nxt=[2*alpha*u-v for u,v in zip(point,prev)]
        for j in range(k+1):
            nxt[j+1]+=beta*point[j]
            nxt[abs(j-1)]+=beta*point[j]
        if k==0:nxt=[u/2 for u in nxt]
        prev,point=point,nxt
    return ans

def fmin(x):
    # Sum through degree 120, round 1 more term to a geometric tail.
    r=x*x/50
    assert 0<r<34
    s=b=F(1)
    for i in range(1,121):
        b=b*r/i
        s+=b
    return F('.07978845')/(s+b)
def sqrt_up(x):
    return F(isqrt(x.numerator*10**42//x.denominator)+1,10**21)
phase=F('3.45e-8')
inside=F('8.35e-11')**2
outside=F('1.18e-22')/F('.060')
caps=[None]+list(map(F,['3.49e-8','3.62e-8','4.22e-8','1.42e-7','8.18e-6','.001881']))
pad=F('.0021')
print('outward sign, number, C94 cut, arc cut, discrepancy at d, total cut error')
for sign in (-1,1):
    for i in range(1,7):
        k=(13-sign)//2+sign*i
        cut=sign*at(k)
        diff=abs(cut-a[i])
        assert diff < (F('3e-9') if i==6 else F('1e-12'))
        assert slope(k)<F('1.34')
        dc=slope(k)*phase
        free=sqrt_up((outside if i==6 else inside)/fmin(cut+dc))
        err=diff+dc+free
        print('%+d %d %.15f %.15f %.12g %.12g'%(sign,i,a[i],cut,diff,err))
        assert err<caps[i] and diff+dc+F('.002')<pad

print('outward sign, number, fixed-phase discrepancy, phase speed, full discrepancy')
Z=F('1.001')
assert 2*Z<F('1.05')+1/F('1.05')
for sign in (-1,1):
    for i in range(7):
        k=6+sign*i
        l,h=at(k),at(k+1)
        p=[14+11*k+j for j in range(11)]
        r=ref['coef'][i]
        # Cover extensions of both ends of each half-cell by .002,
        # with room for the motion of the nominal cuts near d.
        L=min(a[i],sign*(l if sign==1 else h) if i else F(0))-pad
        U=max(a[i+1],sign*(h if sign==1 else l))+pad if i<6 else F('49.4021')
        c=rebase([sign*at(j) for j in p],(sign*(L+U)-l-h)/(h-l),sign*(U-L)/(h-l))
        q=rebase(r,(L+U-a[i]-a[i+1])/(a[i+1]-a[i]),(U-L)/(a[i+1]-a[i]))
        assert len(c)<=len(q)
        e=sum(abs(v-(c[j] if j<len(c) else 0)) for j,v in enumerate(q))
        dot=max(slope(k),slope(k+1))
        length=h-l-2*phase*dot
        assert length>F('6.58')
        assert max(abs(2*sign*x-h-l) for x in (L,U))+2*phase*dot < Z*length
        t=F('1.05')
        uz=sum(j*j*t**max(j-1,0)*sum(map(abs,col(b))) for j,b in enumerate(p))
        us=sum(t**j*slope(b) for j,b in enumerate(p))
        speed=us+uz*2*dot*Z/length
        err=e+speed*phase
        print('%+d %d %.12g %.8g %.12g'%(sign,i+1,e,speed,err))
        assert speed<F('1.42') and e<(F('7e-8') if i==6 else F('3e-13'))
        assert err<F('1.2e-7')
for i,sign in [(1,-1),(11,1),(0,-1),(12,1)]:
    idx=14+11*i
    val=sign*at(idx)
    delta=slope(idx)*phase
    print(i, float(val), float(delta))
    if i in (1,11):
        assert F('36.005')<val-delta and val+delta<F('36.007')
    else:
        assert F('44.70')<val-delta and val+delta<F('44.75')
