"""Supplement to path99/transfer.py. Rational bounds for the uniform allowances.
Run python3 budgets.py [path_to_path99/inputs.zip] with assertions enabled.
"""
from fractions import Fraction as F
from pathlib import Path
from math import factorial
from zipfile import ZipFile
import sys

if not __debug__: raise RuntimeError('Enable assertions')
def q(x):return F(str(x))
def e(k):return F(1,10**k)
def check(archive):
    for table,n,degree in [('p99/path/arc.txt',12,20),('p100/extrapolate/wide13.txt',13,8),
                           ('p100/ext/extarc.txt',13,4)]:
        raw=[tuple(map(int,l.split())) for l in archive.read(table).splitlines()]
        assert len(raw)==21 and all(len(r)==12*n+1 for r in raw)
        assert not any(a for row in raw[degree+1:] for a in row)
        mass=[F(sum(map(abs,c)),8*10**20) for c in zip(*raw)]
        assert max(mass)<50
        for j in range(n):
            a=mass[n+1+11*j:n+12+11*j]
            assert sum(t*2**k for k,t in enumerate(a))<50
    print('Raw coefficient sums checked.')
    def ex(x):
        # Relative enclosure of exp(x) via the series at x/256.
        assert abs(x)<256
        t=x/256
        v=sum(t**k/factorial(k) for k in range(50))
        return (v-3/F(factorial(50)))**256,(v+3/F(factorial(50)))**256
    for X,L,Z in [(q('44.2'),q('3.48'),q('17.1')),(q('49.5'),q('6.58'),q('15.5'))]:
        assert L*q('.398')**2/5*ex(190-X*X/50-Z*Z/2)[0]>1
    for B,R,T in [(F(56),q('41.52'),e(30)),(F(60),q('45'),e(33))]:
        r=B-R
        # Integrate the exponential of the tangent of log((1+y)^3 phi(y-R)).
        assert 2*10**9*(1+B)**3*q('.399')*ex(-r*r/2)[1]/(r-3/(1+B))<T
    for l,x,maxjac in [(q('12.2'),q('21.4'),5000),(q('9.28'),q('16.25'),80),(q('9.04'),q('15.83'),60)]:
        assert l*q('.399')/10*ex(x*x/50)[1]<maxjac
    for eta,zeta,d_c,eps in [(e(12),e(11),q('1.35'),6*e(20)),
                             (3*e(12),3*e(12),q('1.50'),6*e(20)),
                             (e(14),e(14),q('1.50'),7*e(25))]:
        assert 4920*eta**2+(11316*(5*e(11))**2+d_c*zeta)**2/q('.004')<eps
    print('Terminal density, analytic tails, Jacobians and residual charges checked.')
    pi=q('3.14159265')
    for n,b in [(24,3.1),(55,3.6),(70,4),(110,4.1),(120,4.1),(240,4.6)]:
        harmonic=sum(F(1,k) for k in range(1,n+1))
        assert (3+2*harmonic-F(1,n))/pi-pi/12-pi**3/1440*(1-F(1,2*n*n)) < q(b)
    print('Interpolation norm bounds checked.')
    # Unit roundoffs and direct changes of the explicit noise and signed sum.
    for n,H,p,g,c,budget in [
        (12,132,q('2.4e-15'),q('1.4e-13'),q('3.2e-13'),q('1.3e-12')),
        (13,132,q('2.5e-15'),q('1.5e-13'),q('3.5e-13'),q('2.1e-12')),
        (13,168,q('6e-23'),q('2e-20'),q('2e-20'),q('1e-18'))]:
        high=H==168
        u=e(34) if high else q('5.5e-20')
        delta=e(24) if high else e(18)
        dz=2*e(26) if high else 4*e(18)
        t=(257+8+48*n)*u+delta
        den=t/(1-t)
        assert ((2*den*q('23.01')+dz)/(1-den)+24*u)<p
        t=(257+128+((46*H+128)//128)+20)*u+delta
        arith=2*e(24) if high else 3*e(17)
        assert t/(1-t)<arith
        b=q('46.1')
        M,A=q('1.01'),q('.81')
        extra=e(23) if high else e(16)
        assert (p+dz)*(M+b*A)+dz*M*b*b/2+arith*(b*M+b*b*A/2)+extra<g
        assert (p+dz)*2*b*M+arith*b*b*M+extra<c
        assert 2*M*q('1.65')*g+2*(n-1)*q('.08')*q('1.34')*c+extra<budget
        if not high:
            assert g*q('1.01')+q('1.01e-13')<3*e(13)
            assert 2*c+q('1.01e-13')<q('1.1e-12')
    assert q('4.1')*(e(13)+3*e(13))**2+e(25)+e(30)<e(24)
    assert q('4.1')*(q('3.17e-12')+q('1.1e-12'))**2+e(25)+e(30)<e(22)
    assert 12*4*10**4*2*200**2*120*6*e(47)<e(33)
    assert q('6e-47')>13*60*q('2.1')*92*(2*e(76)+6/q('3.5')**96)
    print('Uniform row, force and norm budgets checked.')
if __name__=='__main__':
    if len(sys.argv)>1:path=Path(sys.argv[1])
    else:
        files=[Path(__file__).resolve().parent/p for p in ('inputs.zip','../path99/inputs.zip','../../v5work/path99/inputs.zip')]
        path=next(p for p in files if p.exists())
    with ZipFile(path) as archive:check(archive)
