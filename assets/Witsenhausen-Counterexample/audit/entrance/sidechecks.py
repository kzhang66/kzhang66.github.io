"""Rational checks of the pressure error budget and phase readout.
Invoke with python3 sidechecks.py PATH_TO_P100. Standard library only.
"""
from fractions import Fraction as F
from math import factorial
from pathlib import Path
import sys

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

def majorant(u):
    def B(y):
        b=[F(1),y]
        for j in range(1,8):b.append(y*b[j]+j*b[j-1])
        return b
    b=B(u)
    a=B(u+F(1,2))
    E=up(u/2)
    def Z(j):
        return (b[j+2]/2+r(.084)*b[j+3]+r(.011)*b[j+4]+r(.0011)*b[j+5]
                +r(.00009)*E*a[j+6])
    z0,z1,z2=map(Z,range(3))
    h=2*u*b[2]
    return 1+h+r(.0223)*(z1*b[2]+z2*b[1]+h*z0+r(.011)*z1*z2)

# Group by max(|z|+tol_z, |t_middle|+tol_t). Each interval of length .02
# sees at most four grid points. Enlarge by 1.04 to cover the conversion
# to the midpoint density and its local movement.
lt('Sixth-order remainder multiplier',up(2*r(.00100001)*r(14.2))*r(1.00000001)/(16*720),'.00009')
lt('Combined density slack',up(r(14.2)*r(.001001)/2)*(1+r(1.02)*(r(.001001)*r(14.201)+r(1e-7))),1.04)
S=sum(r(.399)/2*up(-F((k-1)**2,10000))*majorant(F(k,50)) for k in range(1,711))
lt('Absolute operation majorant',S,400)
lt('Integrated allowance',S*r(1.04)*r(1e-8),5e-6)
lt('Weight interpolation',up(r(.05))/3200,.0004)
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

P=Path(sys.argv[1])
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
