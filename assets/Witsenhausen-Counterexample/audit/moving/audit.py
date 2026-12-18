"""Rational checks of the scalar, cut and matrix bounds used in the movement proof.

Run 'python3 repeat.py' once to generate records, then 'python3 audit.py'.
C100 may point to a local copy of Witsenhausen_Continuation100.zip.
This script checks the scalar inequalities and the exported matrix tests.\nSee proof.tex for the continuum argument and the arithmetic assumptions.
"""
from pathlib import Path
from fractions import Fraction as F
from hashlib import sha256
from math import isqrt
import scalar as a
from scalar import E, loexp, C, P, d
from repeat import archive, cases, rat, ratios

root=Path(__file__).resolve().parent
records=root/'records'
tiny=F('1e-18')
norm_lo=F('.3989422804')
norm_hi=F('.3989422805')

def ceilx(x):
    return -((-x)//tiny)*tiny

def cheb(q,z):
    t,u=1,z
    result=q[0]
    for k in range(1,len(q)):
        result+=q[k]*u
        t,u=u,2*z*u-t
    return result

def angles():
    def atan(x,n):
        return sum((-1)**i*x**(2*i+1)/(2*i+1) for i in range(n))
    x=F(1,5)
    y=F(1,239)
    pi_lo=16*atan(x,20)-4*atan(y,21)
    pi_hi=16*atan(x,21)-4*atan(y,20)
    assert 2*pi_hi*norm_lo**2<1<2*pi_lo*norm_hi**2
    # The actual Gaussian constant is used for the common factor.
    q=F(float('.398942280401432678'))
    assert 2*pi_hi*q*q<1+F('1e-15') and 2*pi_lo*q*q>1-F('1e-15')

def extra_floors():
    # Explicit omitted cell allowances. A retained mesh has real p>exp(-235).
    fp=2*E(235-26**2//2)
    assert fp<F('1e-43') and 92*fp<F('1e-40')
    # 26 subtracts movement and midpoint excursions. It also covers the endpoint.
    assert F('27.59999')-F('.431')-F('.29')-F('.39')*F('.0525')-2*F('.23')>26
    # The omitted mass can be charged to the relative density and mean budgets.
    assert F('8.07e-28')+F('1.1e-76')+fp<F('1e-26')
    # Jacobian, terminal density and extension limits.
    assert 2*F('49.4')*F('.009')/50<F('.018')
    assert 2*F('45.4')<91
    assert 1+256*F('.083')<256
    assert F('45.4')/F('.23')+F('45.4')<256
    # The omitted part of H includes omitted D and both endpoint sides.
    # On a real mesh, |u-h|<91, |Y-u|<104, and at most 13 cells.
    dv=F('1e-40')
    dp=F('1e-43')
    dh=(F('2.2')*(10000*dp+104*dv)+2*91*dp+1000*E(F('.216'))*(dv+91*dp))/F('1.7e-8')
    assert dh<F('1e-27')
    # Test factors for omitted and kept cells on the finite real mesh.
    H=F('2e14')
    skip=140*2*(1+91*104)*F('.4')*E(-26**2//2)*H
    keep=140*2*(10000*dh+104*dv*H)
    assert skip+keep<F('1e-18')
    # Endpoint-gradient formula G=K(u-x)+integral e(1+ez/2)phi(z).
    assert 6*(1+91)*F('1e-23')<F('1e-19')
    assert F('5e-8')+F('1e-8')+F('1e-8')+F('1e-18')<F('4e-7')
    # Avoid treating a Chebyshev overshoot as a bound only on the real line.
    assert (F('7.2')-F('3.5'))**2>=1+F('3.5')**2
    assert (2-(1+F('.9')/F('6.5')))**2 >= (1+F('.9')/F('6.5'))**2-1

def verify_weights():
    coeff=a.read(C/'ext'/'extarc.txt',13)
    q=[rat(v) for v in (P/'lift13.txt').read_text().split()]
    free=[1,2,3,4,5,6,8,9,10,11,12]
    c=[abs(cheb(row,F(0))) for row in coeff[:14]]
    for radius,cut6,cut5 in [('.002','.39422','.38578'),('.00026','.39273','.38463'),
                             ('3.45e-8','.39251','.38446')]:
        r=F(radius)*F('1.34')
        vals=[]
        for i in range(13):
            k=i+int(i<6)
            assert c[k]>r
            terms=[x*x*E(ceilx(((c[j]+r)**2-(c[k]-r)**2)/50))
                   for x,j in zip(q[i*11:i*11+11],free)]
            if radius=='3.45e-8' and i in (0,1,11,12):
                b_in,b_out=('.000299','.39251') if i in (0,12) else ('.38443','.004635')
                assert sum(terms[1:-1])<F(b_in)**2 and terms[0]+terms[-1]<F(b_out)**2
            vals.append(sum(terms))
        assert max(vals[0],vals[12])<F(cut6)**2
        assert max(vals[1],vals[11])<F(cut5)**2
        assert max(vals)<F('.688')**2
        print('weighted per-ray q bounds for |s-d| <=',radius,': Q6 <',cut6,'Q5 <',cut5)

def check_family(name,panels):
    n,b,idx,arc={
       'twelve':(12,8,[2,3,4,5,7,8,9,10],P/'arc.txt'),
       'thirteen':(13,11,[1,2,3,4,5,6,8,9,10,11,12],C/'extrapolate'/'wide13.txt'),
       'local':(13,11,[1,2,3,4,5,6,8,9,10,11,12],C/'ext'/'extarc.txt')
    }[name]
    coeff=a.read(arc,n)
    bound=F(44) if n==12 else F('49.4')
    assert coeff[0]==[-bound]+[0]*20 and coeff[n]==[bound]+[0]*20
    assert coeff[6 if n==12 else 7]==([d/2,d/2] if n==12 else
            [d,F('.004') if name=='local' else F('.16')])+[0]*19
    if name=='local':
        wide=a.read(C/'extrapolate'/'wide13.txt',13)
        assert all(cheb(l,F(0))==cheb(w,F(0)) for l,w in zip(coeff,wide))
    if n==12: lift=[[rat(v) for v in line.split()] for line in (P/'lift12.txt').read_text().splitlines()]
    else: lift=[rat(v) for v in (P/'lift13.txt').read_text().split()]
    y=[]
    for k in range(panels):
        out=(records/(name+'_'+str(k)+'.txt')).read_text()
        raw=[[rat(v) for v in line.split()] for line in out.splitlines()]
        theta,inn,ext,g,q2=ratios(out,b)
        if n==12:
            s=F('3.355')*(2*k+1)/64
            phase=2*s/d-1
            row=lift[min(659,int(660*s/d))]
            rows=[row[i*10+1:i*10+9] for i in range(n)]
        else:
            s=F(0) if name=='local' else F('.03')*(2*k-3)
            phase=s*250 if name=='local' else s*F('6.25')
            rows=[lift[i*11:i*11+11] for i in range(n)]
        assert rows==raw[b:b+n]
        assert abs(s-theta)<F('1e-12')
        for j,(center,lam) in zip(idx,raw[:b]):
            x=cheb(coeff[j],phase)
            assert abs(x-center)<F('1e-11')
            lo=norm_lo/5/E(ceilx(x*x/50))
            hi=norm_hi/5*E(ceilx(-x*x/50))
            # nominal center used both as scaling and in endpoint bounds
            assert (1-F('1e-9'))*hi<lam*lam<(1+F('1e-9'))*lo
            assert lam>F('8e-6' if n==12 else '1.7e-8')
        y.append((inn,ext,g,q2))
    r1,r2,g,q2=[(min if i<2 else max)(u[i] for u in y) for i in range(4)]
    z1,z2={'twelve':('.0236','.0728'),'thirteen':('.0408','.0796'),'local':('.0431','.0911')}[name]
    assert r1>F(z1) and r2>F(z2)
    down=lambda v: str(v*10**9//1).zfill(10)
    def fmt(v):
        s=down(v)
        return s[:-9]+'.'+s[-9:]
    print(name,panels,'rational ratios >',fmt(r1),fmt(r2),'G <',fmt(g+F('1.01e-7')),'q^2 <',fmt(q2+F('1.001e-6')))

def debits():
    # Scaling and the original movement estimates.
    assert F('.023')*F('.90')-(F('.002')+F('.001'))>=F('.017')
    assert F('.071')*F('.90')-(F('.002')+F('.001'))>=F('.060')
    assert F('.04')-F('.032')-F('.001')==F('.007')
    assert F('5.6')**2/F('.008')+1/F('.001')==4920
    # Denser certificate at the local thirteen-cell panel.
    t=F('1.34')*F('.002')
    ratio=E(t*(41+t)/25)*(1+F('1e-8'))
    assert 1/ratio>F('.995')
    assert F('.995')*F('.0431')>F('.042')
    assert F('.995')*F('.0911')>F('.090')
    beta=F('5e-11')
    for eta,zeta,cv,cw,cy,cap in [
        ('1e-14','1e-14','.016','.004','.006','9.43e-26'),
        ('1.34e-15','.18e-15','.04','.007','.002','6.286e-28')]:
        eta,zeta,cv,cw,cy,cap=map(F,(eta,zeta,cv,cw,cy,cap))
        C0=F('5.6')**2/(4*cv)+1/cw
        debit=C0*eta**2+(C0*F('2.3')*beta**2+F('2.2')*zeta)**2/(4*cy)
        assert debit<cap
        print('debit =',float(debit),'remaining V_in²,V_out²,W² coefficients',*(float(v) for v in (F('.042')-cv-cy,F('.090')-cv-cy,F('.008')-cw)))
    assert F('4.32113e-23')+F('6.286e-28')<F('4.321193e-23')
    assert F('4.321193e-23')-2*F('2.15534e-23')<F('1.05131e-25')

def main():
    print('input archive sha256',sha256(archive.read_bytes()).hexdigest())
    for line in (root/'INPUTS.sha256').read_text().splitlines():
        digest, filename=line.split()
        if filename.startswith('proof/'): continue
        assert sha256((C/filename).read_bytes()).hexdigest()==digest
    import finite
    finite.nominal_error()
    finite.machine()
    finite.analytic()
    a.main()
    a.floors()
    a.mesh()
    a.arithmetic()
    angles()
    extra_floors()
    verify_weights()
    for name,_,panels,_,_ in cases:
        check_family(name,panels)
    debits()
    print('rational checks passed')
if __name__=='__main__': main()
