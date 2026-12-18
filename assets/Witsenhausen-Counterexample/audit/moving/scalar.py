"""Independent scalar companion to the C100 moving-cut calculation.

Adapted from C101 phase_audit.py. Run python3 scalar.py.
The large panel ratios still come from C100. Decimal inputs to inequalities
are exact, except for explicitly identified binary64 defining constants.
"""
from fractions import Fraction as F
from pathlib import Path
from functools import lru_cache
import sys
import zipfile
if not __debug__ or sys.float_info.mant_dig != 53 or sys.float_info.radix != 2:
    raise RuntimeError('binary64 and enabled assertions required')
from repeat import archive
C = zipfile.Path(archive)
P = C/'phase'
d = F('3.29462462351828166')
def sub(p,q): return [a-b for a,b in zip(p,q)]
def add(p,q): return [a+b for a,b in zip(p,q)]
def scale(p,a): return [a*x for x in p]
def norm(p): return sum(map(abs,p))
def small(p): return 2*p[0]-norm(p)
def der(p,scale):
    # Chebyshev coefficients, for scale * d/dz
    b = [F(0)]*(len(p)+1)
    for k in range(len(p)-1,0,-1): b[k-1]=b[k+1]+2*k*p[k]
    b[0]/=2
    return [x*scale for x in b[:-2]]
def read(path,n):
    aa=[[F(int(s),8*10**20) for s in l.split()] for l in path.read_text().splitlines()]
    assert len(aa)==21 and all(len(r)==12*n+1 for r in aa)
    return [list(r) for r in zip(*aa)]
@lru_cache(None)
def powers(n):
    # coefficients of T_j(1+z)
    a=[F(1)]+[F(0)]*20
    b=[F(1),F(1)]+[F(0)]*19
    rows=[a,b]
    for k in range(2,n):
        c=sub(scale(add(b,[0]+b),2),a)
        rows.append(c)
        a,b=b,c
    return list(zip(*rows))
def extra(p,r):
    return [sum(u*v for u,v in zip(p,c))*r**i for i,c in enumerate(powers(len(p)))]
def audit(data,key):
    n=13 if key.startswith('13') else 12
    ex=key=='12ext'
    du={'12':2/d,'12ext':2/d,'13wide':F('6.25'),'13local':F(250)}[key]
    phase=[0]*21
    if n==12: phase[:2]=[d/2]*2
    else: phase[1]=1/du
    radius=F('.061')*2/d
    def size(c): return norm(extra(c,radius)) if ex else norm(c)
    def low(c): return small(extra(c,radius)) if ex else small(c)
    def speed(c): return size(der(c,du))
    rows=[]
    for i in range(n):
        a,b=data[i:i+2]
        diff=sub(b,a)
        lo,hi=low(diff),size(diff)
        moved = n==13 or 1<=i<=10
        assert lo>(F('6.5') if moved else F('3.5'))
        assert hi<F('12.2')
        coeff=data[n+1+11*i:n+1+11*(i+1)]
        sh=[sub(coeff[0],phase)]+coeff[1:]
        sminusx=[sub(coeff[0],scale(add(a,b),F(1,2))),sub(coeff[1],scale(diff,F(1,2)))]+coeff[2:]
        sl=sum(F(2)**(k-1)*k*k*size(q) for k,q in enumerate(coeff) if k)*2/lo
        # On |t|<=1+2*.45/6.5, |T'_k(t)|<=k^2 2^{k-1}.
        assert not moved or sl<F('.036794')
        assert max(speed(a),speed(b))<F('1.34')
        assert sum(map(speed,sh))<F('.39')
        assert sum(map(size,sminusx))<8
        var=sum(map(size,sh[1:])) + (sl*F('.45') if moved else 0)
        assert var<F('.195403')
        ell=sum(F('7.2')**j*size(v) for j,v in enumerate(sh) if j)
        assert ell<F('1.628429')
        total=size(sh[0])+var+F('.29')
        assert total<F('45.229503')
        if i in (0,n-1):
            endpoint=low(scale(sh[0],1 if i else -1))-var-F('.29')
            assert endpoint>F('38.6')
        if ((2<=i<=10 and i!=6) if n==12 else (1<=i<=12 and i!=7)):
            assert size(a)<(33 if n==12 else 41)
        rows.append([lo,hi,sl if moved else F(0),var,ell,total])
    print(key,'width min/max, moved slope, real/ellipse variations, shifted size',
          [round(float((min if j==0 else max)(r[j] for r in rows)),8) for j in range(len(rows[0]))])

def lifts():
    a=[[F(float(v)) for v in line.split()]for line in (P/'lift12.txt').read_text().splitlines()]
    assert len(a)==660 and all(len(r)==120 for r in a)
    b=[F(float(v)) for v in (P/'lift13.txt').read_text().split()]
    assert len(b)==143
    assert max(norm(r[j:j+10]) for r in a for j in range(0,120,10))<F('1.10')
    assert max(norm(b[j:j+11]) for j in range(0,143,11))<F('1.10')
    radius=list(map(F,'.415 .295 .215 .151'.split()))
    radius+=radius[::-1]
    vals=[]
    for pan in range(32):
        s0=F('3.355')*(2*pan+1)/64
        k=min(659,int(660*s0/d))
        assert k==min(659,int(660*((pan+.5)*3.355/32)/float(d)))
        for i in range(12):
            q=a[k][10*i+1:10*i+9]
            mag=sum(r*abs(v) for r,v in zip(radius,q))
            assert mag<F('.29' if i in (1,10) else '.22')
            vals.append(mag)
    r=list(map(F,'.45 .35 .16 .10 .08 .065 .08 .10 .16 .35 .45'.split()))
    val=max(sum(x*abs(y) for x,y in zip(r,b[j:j+11])) for j in range(0,143,11))
    assert max(vals)<F('.289958') and val<F('.278022')
    print('lift max 12/13',float(max(vals)),float(val))
def quadrature():
    den=10**82
    zz,ww=zip(*([int(s) for s in row.split()] for row in (P/'rule.txt').read_text().splitlines()))
    assert len(zz)==48
    pw=list(ww)
    div=den
    for k in range(96):
        assert abs((k+1)*sum(pw)-(0 if k%2 else 2*div))*10**76 < (k+1)*div
        pw=[p*z for p,z in zip(pw,zz)]
        div*=den
    assert min(ww)*1000>3*den
    assert max(abs(z) for z in zz)<den
    assert tuple(zz)==tuple(-x for x in reversed(zz))
    assert 0<den+zz[0]<den//800 and 0<den-zz[-1]<den//800
    assert all(0<(b-a)*13<den for a,b in zip(zz,zz[1:]))
    beta=max(abs(F(float(F(z,den)))-F(z,den))/F(den+z,den) for z in zz)+F('1e-15')
    assert beta<F('1e-13')
    print('affine coefficient relative error bound',float(beta))
    rho=F('5.6')
    M=(rho+1/rho)/2
    assert M+F('.9')*(1+M)/F('6.5')<F('3.5')
    assert (M-1)*F('6.55')<F('12.5')
    assert (rho-1/rho)/2*F('6.55')<F('17.8')
    err=F('8.01')*rho**(-96)/(1-1/rho)+4*F(10)**(-76)
    assert err<F('1.456e-71')
    print('48-point relative ellipse remainder',float(err))

def main():
    A=read(P/'arc.txt',12)
    audit(A,'12')
    audit(A,'12ext')
    audit(read(C/'extrapolate'/'wide13.txt',13),'13wide')
    audit(read(C/'ext'/'extarc.txt',13),'13local')
    lifts()
    quadrature()


def expbound(x,up=True):
    x=F(x)
    if x<0: return 1/expbound(-x,not up)
    assert 0<=x<=512
    # 0 <= x/512 <= 1, omitted positive terms bounded by twice the first.
    a=t=F(1)
    for k in range(1,33):
        t*=x/(512*k)
        a+=t
    if up: a+=2*t*x/(512*33)
    D=10**30
    for k in range(9):
        a=F((a*D)//1+int(up),D)**2
    return a
def loexp(x): return expbound(x,False)
def E(x): return expbound(x,True)
def floors():
    # Single node for |Y|<=40. A cell width is under 13.1 and the
    # source distance from the nearest node is <13.1/52.
    assert F('13.1')/52+8+F('1.06')*F('.45')+F('.29')<F('9.4')
    assert F('.003')*F('.079')*F('.398')*loexp(106-50-F('9.4')**2/2)>1
    assert F('3.5')*F('.079')*F('.398')*loexp(235-50-F('18.85')**2/2)>1
    assert F('13.1')/1600<F('.009') and F('.060')*F('.009')<F('.002')
    assert E(F('.018'))/F('.003')<500
    assert F('27.6')-F('.431')-F('.29')-F('.39')*F('.0525')-2*F('.23')>26
    assert E(235-26**2//2)<F('1e-43')
    # A near cell's multiplier and the error from distant cells.
    r=F('6.55')/F('.08')*E(25+F('17.8')**2/50+F('2.04')*29+F('.23')**2/2+F('1.81')**2/2)
    assert r<loexp(100)
    near=F('3e-71')*E(100)
    far=52*E(235-F('28.77')**2/2)
    assert near<F('8.07e-28') and far<F('1.1e-76')
    assert near+far<F('1e-26')
    assert (50*near+46*far+46*F('1e-26'))*F('1.001')<F('1e-23')
    assert 10000*(near+far+F('1e-26'))+104*F('1e-23')<F('1e-20')
    dH=(F('2.2')*13*F('1e-20')+1000*E(F('.216'))*(F('1e-23')+91*F('1e-26')))/F('1.7e-8')
    assert dH<F('1.77e-11')
    assert 6*(92*dH+F('1e-23')*F('1e14'))<F('5e-8')
    print('near/far density errors, scaled H error',float(near),float(far),float(dH))

def mesh():
    rho=F('.070')
    deriv=F('.341')*(F('.5')+4*E(F('-5.99'))/(1-E(F('-11.98'))))/(1-rho*rho/2)**2
    assert deriv<F('.18') and rho*(1+deriv)<F('.083')
    x=16*F('.083')
    coslow=1-x*x/2+x**4/24-x**6/720
    assert coslow-(1+coslow)*2*E(-128+106)>F('.23')
    assert F('45.4')/F('.23')<210
    for cells,h,lam,B in [(12,125,F('8e-6'),F('3e15')),(13,140,F('1.7e-8'),F('3e17'))]:
        a=F('2.2')*(1+256*96)+2*500*256
        b=F('2.2')*256
        assert b/a<F('.002')
        H=a*E(F('.192'))/(F('.23')*lam)
        assert H<F('1e14')
        integ=F('1.18')/F('.82')*E(F('.008'))*256*H*F('2.01')
        assert integ<B
        trap=2*B/(loexp(2*F('3.14159')*rho*h)-1)
        assert trap<F('1e-8')
        c=F('11.1')
        assert 57-F('.431')-F('45.4')>c
        assert c-F('.004')-1/(1+c)>11
        tail=2*F('1.18')*256*H*F('.4')*(1+c)*E(F('.004')*(1+c)-c*c/2)/11
        assert tail<F('1e-8')
        limits=(('1.53e14','7.98e-9','1.01e-13') if cells==12 else ('7.18e16','1.09e-9','4.72e-11'))
        assert all(a<F(y) for a,y in zip([integ,trap,tail],limits))
        print(cells,'H coefficient, strip integral, trapezoid and tail bounds',*(float(x) for x in [H,integ,trap,tail]))
    # Outer source rule on products of analytic scaled derivatives.
    assert 13*F('3e-71')*10**4*(10**19)**2<F('1e-25')

def arithmetic():
    # Local scalar exponential and positive matrix multipliers.
    from math import factorial
    u=F(1,2**52)
    x=F('.235')
    e0=((1+3*x)*u/(1-49*u)+x**17/factorial(17))*E(2*x)
    assert E(2048*e0+2047*u)-1<F('4e-11')
    assert 11*16*F('1e-8')<F('1e-5')
    for h,c in [(F('.05243'),33),(F('.031'),41)]:
        t=F('1.34')*h
        r=E(t*(c+t)/25)*(1+F('1e-8'))
        assert r<F('1.12') and 1/r>F('.90')
    assert 33*F('.415')/25<F('.548')
    assert (E(F('.548'))-1)/F('.548')<F('1.35')
    assert E(41*F('.45')/25)<F('2.2')
    assert F('2.64')**2*F('1.12')<F('2.8')**2
    for eta,zeta,D,lim in [('1e-12','1e-11','1.35','5.049e-20'),('3e-12','3e-12','2.2','5.518e-20'),('1e-14','1e-14','2.2','6.134e-25')]:
        error=4920*F(eta)**2+(11316*F('5e-11')**2+F(D)*F(zeta))**2/F('.004')
        assert error<F(lim)
        print('debit formula',float(error))
if __name__=='__main__':
    main()
    floors()
    mesh()
    arithmetic()
    print('scalar checks passed')
