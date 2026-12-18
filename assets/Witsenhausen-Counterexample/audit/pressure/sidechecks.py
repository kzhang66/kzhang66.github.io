"""Rational checks of the pressure error budget and phase readout.
Invoke with python3 sidechecks.py. Standard library only.
"""
from fractions import Fraction as F
from math import factorial
from pathlib import Path
import sys
if not __debug__: raise RuntimeError('Enable assertions')

def r(x):
    return F(str(x))

def ceil_(x):
    scale=1<<320
    return F(-((-x*scale)//1),scale)

def up(x):
    # e^x, evaluated at x/1024 before 10 successive directed squarings.
    # The order-22 Taylor remainder over [-1/2,1/2] is bounded by 2*|t|^23/23!.
    y=x/1024
    assert type(y)==F and abs(y)<=F(1,2)
    p=F(1)
    for k in range(22,0,-1): p=1+y*p/k
    p=ceil_(p+2*abs(y)**23/factorial(23))
    for _ in range(10):p=ceil_(p*p)
    return p

def lt(name,v,U):
    assert type(v)==F and v<r(U),name
    print(name, format(float(v),'.13g'), '<', U)

# arctan alternating bounds and Machin's identity.
def arc(n):
    a=sum(F((-1)**k,(2*k+1)*n**(2*k+1)) for k in range(24))
    return a,a+F(1,49*n**49)
p5,p5h=arc(5)
p239,p239h=arc(239)
piLo,piHi=16*p5-4*p239h,16*p5h-4*p239
assert piLo>r("3.14159")
assert r('.3989422804014325')**2*2*piHi<1<r('.3989422804014329')**2*2*piLo
L=2*sum(F(1,(2*i+1)*3**(2*i+1)) for i in range(20))
assert abs(L-r('.69314718055994530942'))<r('1e-18')
eps=F(1,2**52)
rel=F(8,7)**2*(50*eps+F(1,8)**17/factorial(17))
lt('Horner relative error',rel,'1.5e-14')
g=2048*rel+2047*eps
lt('Exp relative error',g/(1-g),'3.3e-11')
lt('Series remainder for second centered coefficient',up(F(6))*6**37/factorial(39),'1e-11')
lt('Simpson panel relative error',85*up(r(.00301))/10**12/2880,'3.1e-14')
lt('Gaussian tail at 75 relative to tail at 48',up(F(48**2-75**2,50))*(48+F(25,48))/75,'1e-28')
lt('Rectangle weight coefficient',up(r(.021))*F(1,200)**2/24,'3e-6')
t=F(7)
lt('Squared risk tail',(4*(t+1/t)+44+121/t)*r(.399)*up(-t*t/2),'1e-9')
t=r(13.46)
tot=(16**3/t+3*16**2*2+3*16*4*(t+1/t)+8*(t*t+2))
lt('Two omitted mesh tails',2*7100000/r(.08)*tot*r(.399)*up(-t*t/2),'1e-21')
lt('Two shifted quadrature edges',2*10**13*up(-20*piLo)/(1-up(-20*piLo)),'1e-12')
lt('Weight interpolation including log error',up(r(.050001))*(F(1,3200)+r(1e-9)),'.0004')
lt('Log series tail',2*F(1,3)**41/(41*F(8,9)),3e-21)
lt('Translation and arithmetic error',r(11.87)**3/600000+r(.00015),.003)
lt('Incoming source displacement bound',r(5.85)+r(.093)*25/r(8.4)+50/r(10.3)+r(2.45),14.6)
lt('Outer trace displacement (unconditional)',r(34.5)+r(1.08)*r(5.85),41)
lt('Positive-strip threshold',1+r(1.01)/r(2.8),1.451)
lt('Square trace debit',(r(.0102)/4+8*up(-r(4.2)*r(1.65)))**2/(2*r(.9949)**2),.000059)
lt('Two-sided posterior bound',r(2.98)*(1+r(.0408)*(up(r(.825))-1-r(.825)))/
    (1-r(2.48)/r(4.2)-(1+r(2.48)/r(4.2))*up(-r(8.4)*r(1.65))),8)
rate=r(37.3)/25
lt('Retained terminal packet variance',r(.074)**2*2/rate**2+up(-rate*r(2.5))*(
    2*r(.074)*r(.126)*(2/rate**2+r(2.5)/rate)+r(.126)**2*2/rate**2),.007)
lt('Terminal gap expansion including bin overlap',r(.010001)+r(.002001)+
    (r(.074)+r(.20)*up(-rate*r(2.5)))/rate+r(1e-6),.08999)
lt('Far cubic leading constant squared',2/r(.16)**2,r(8.84)**2)
lt('Far cubic second coefficient squared',144/r(3.14159),49)
lt('Far cubic last coefficient squared',4096/r(3.14159),1369)
# For nominal c in [0,34.5], Q(c)>=.3989*exp(-6.9^2/2)/(6.9+1/6.9)
lt('Reciprocal tail at c=34.5',(r(6.9)+1/r(6.9))*up(r(6.9)**2/2)/r(.3989),1e12)
lt('Dropped remote tails',r(8.84)*10**6*up(-r(30)**2/8)*(31**3+7*31**2+24*31+37),1e-23)
lt('Remote negative cutoff',r(25.01)*(22**2+3)*r(.399)*up(-r(22)**2/2)*10**12,1e-50)

P=Path(__file__).resolve().parent
src=P/'rank'/'arc.txt'
if (P/'phase'/'arc.txt').exists():assert src.read_bytes()==(P/'phase'/'arc.txt').read_bytes()
M=[[F(int(s),8*10**20) for s in row.split()] for row in src.read_text().splitlines() if row.strip()]
assert len(M)==21 and all(len(row)==145 for row in M)
d=r('3.29462462351828166')
assert [row[6] for row in M]==[d/2,d/2]+[0]*19
X=r('1.034')
lt('Argument for s <= 3.3486',2*r(3.3486)/d-1,X)
# Absolute Chebyshev and derivative bounds on |x|<=X for X>=1.
T=[F(1),X]; U=[F(1),2*X]
for _ in range(2,len(M)):
    T.append(2*X*T[-1]-T[-2])
    U.append(2*X*U[-1]-U[-2])
D=[F(0)]+[2*k*U[k-1]/d for k in range(1,len(M))]
def sup(i,w):return sum(abs(row[i])*v for row,v in zip(M,w))
def diff(i,w):return sum(abs(row[i+1]-row[i])*v for row,v in zip(M,w))
lt('Max cut derivative',max(sup(i,D) for i in range(13)),1.34)
lt('Max width derivative',max(diff(i,D) for i in range(12)),1.34)
lt('Max profile derivative',max(sum(sup(j,D) for j in range(13+11*i,24+11*i)) for i in range(12)),1.39)
lt('Readout cut padding',r(.000501)*r(1.34)+r(1e-7),.00068)
lt('Readout profile padding',r(.000501)*r(1.39)+11*r(1e-7),.00071)
for i in (1,10):
    dia=2*sum(sup(j,T) for j in range(14+11*i,24+11*i))
    H=M[0][i+1]-M[0][i]-diff(i,[0]+T[1:])
    assert H>6 and dia<r(.27)
    # Fixed z: f(x(z)) has logarithmic derivative -x x'/25.  The Jacobian cancels.
    L=max(sup(i,T),sup(i+1,T))*r(1.34)/25
    price=r(1.39)+dia*L
    lt(f'Cell {i} conditional mean derivative',price,2)
    lt(f'Cell {i} distance allowance',(price+r(1.34))*r(.000501)+11*r(1e-7),.0022)
    lt(f'Cell {i} mean allowance',price*r(.000501)+11*r(1e-7),.0015)
print('PASS: exact rational side checks')
