"""Exact supporting inequalities for the directed-radius movement kernel.
Run after scalar.py or as the first stage of audit.py; no external packages.
"""
from fractions import Fraction as F
from math import factorial
import scalar as a
from scalar import C,P,E,loexp

u=F(1,2**52)
omega=F(1,2**1074)
def gamma(k): return (k*u)/(1-k*u)

def nominal_error():
    # Error propagated through the constant terms alone. At the midpoint
    # the source offset and all prescribed movements are exactly zero.
    z=F(int((P/'rule.txt').read_text().splitlines()[24].split()[0]),10**82)
    assert abs(z)<F('.04')
    def basis(l,x,d,A):
        # bound |computed - exact T_i|. Exact |T_i| <= A^i.
        t=[F(0),d]
        for i in range(1,l-1):
            w=(2*(x+d)*t[i]+2*d*A**i+t[i-1]+
               gamma(3)*(2*(x+d)*(A**i+t[i])+A**(i-1)+t[i-1])+10*omega)
            t.append(F(-((-w*10**30)//1),10**30))
        return t
    # |zph| < 1.04, so |T_j| <= 1.33^j.
    R=F('1.33')
    assert R+1/R>2*F('1.04')
    assert F('3.355')*2/a.d-1<F('1.04')
    assert F(250)*F('1e-12')+gamma(8)*4<F('1e-9')
    phase=basis(21,F('1.04'),F('1e-9'),R)
    source=basis(11,F('.04'),u,F(1))
    def dot(b,B,d):
        # exact coefficient modulus and propagated coefficient error.
        n=len(b)
        m=sum(x*y for x,y in zip(b,B))
        err=sum(x*y for x,y in zip(b,d))
        return m,err+gamma(2*n+2)*(m+err)+100*omega
    best=F(0)
    for n,path in [(12,P/'arc.txt'),(13,C/'extrapolate'/'wide13.txt'),(13,C/'ext'/'extarc.txt')]:
        rows=a.read(path,n)
        for i in range(n):
            parts=[dot(list(map(abs,p)),[R**j for j in range(21)],phase) for p in rows[n+1+11*i:n+1+11*(i+1)]]
            # The inner source coordinate is unchanged in the constant term.
            b,db=zip(*parts)
            err=sum(x*(1+y)+v*y for x,y,v in zip(db,source,b))
            err+=gamma(30)*(sum(b)+err+4)+F('1e-12')+100*omega
            best=max(best,err)
    assert best<F('1e-6')
    print('Largest certified signal error of midpoint skip test <',float(best+F('1e-12')))

def machine():
    raw=[F(int(row.split()[0]),10**82) for row in (P/'rule.txt').read_text().splitlines()]
    aff=max((abs(F(float(x))-x)/(1+x)+u*(1+abs(F(float(x))-x)/(1+x))) for x in raw)
    assert aff<F('1e-13')
    assert min(1+x for x in raw)>F('.001')
    assert (F('1e-10')/F('.45'))>2*aff+gamma(8)
    assert F('1e-10')-gamma(10)*4>F('1e-12')
    for name in ('lift12.txt','lift13.txt'):
        assert all(x==0 or F('1e-100')<abs(x)<2 for x in map(float,(P/name).read_text().split()))
    assert gamma(7)<F('2e-15') and gamma(9)+F('1e-13')<F('9e-13')
    assert 105*(F('1e50')+32)*omega<F('1e-270')
    assert gamma(4)*(50+50**2/2)<F('2e-12')
    # Horner through degree 16 then 11 squarings, directed model.
    x=F('.235')
    assert F(480,2048)<x
    red=(gamma(49)+x**17/factorial(17))*E(2*x)+200*omega
    tol=E(2048*red+2047*u)-1
    assert tol<F('4e-11')
    assert 11*F('.341')*F('3e-10')<F('1e-8')
    assert 11*F('.341')*F('1e-10')<F('9e-10')
    assert F('2e-12')+F('1e-10')<F('9.9e-10')
    assert gamma(10)+F('1e-13')<F('9e-13')
    assert E(F('.018'))/F('.005')<500
    assert gamma(100)<F('1e-12')
    print('Affine scalar error < 1e-13, directed exponential relative error < 4e-11')

def analytic():
    # Support, derivative strip, test column and product constants.
    x=F('1.81')
    assert 1+(F('45.4')*2+x)*(F('57.45')+F('45.4')+x)<10000
    assert F('13.1')*F('.08')/2*E(F('17.8')**2/50)<10**4
    assert F('2.2')*(1+256*98)+2*500*256<F('320000')
    assert F(320000)*E(F('.196'))/(F('.23')*F('1.7e-8'))<F('2e14')
    assert F('.04')*F('1.10')/F('1.7e-8')<F('3e6')
    assert F('3e6')+F('2e14')*300*E(x*x/2+F('.004'))*F('2.01')<F('1e19')
    # Integral (1+|t|) exp(.001 t²) phi(t), Gaussian second term by direct integration.
    assert F('1.002')**2*F('.998')>1
    assert F('1.002')+F('.8')/F('.998')<F('2.01')
    assert F('1.18')/F('.82')*(F('2.01')*E(F('.004'))+4*F('.82')/125)<6
    # p error sum over near cells (relative to their own mass), far cells
    # (absolute), and skipped cells handled separately.
    assert 2*E(235-F(26**2,2))<F('1e-43')
    assert F('8.07e-28')+F('1.1e-76')+F('1e-43')<F('1e-26')
    assert 13*F('3e-71')*10**4*F('1e19')**2<F('1e-25')
    assert F('6e-8')+2*F('1e-8')+F('1e-18')<F('5.9e-7')
    print('Complex source tests and observation error budget passed')

if __name__=='__main__':
    nominal_error()
    machine()
    analytic()
