"""Iterate the central energy and ray cost inequalities, using rationals only."""
import moments as m, ray
from fractions import Fraction as Q
from math import isqrt
from subprocess import run
from pathlib import Path
from tempfile import TemporaryDirectory
if not __debug__: raise RuntimeError('Assertions required')

def root(x):
    return Q(1+isqrt((x*10**80)//1),10**40)
def exp(x):
    return m.up(m.exp(m.it(x)))
def tail(x,j):
    u=5/x
    a=b=u
    for i in range(1,j+1):
        a*=-(2*i-1)*u**2
        b+=a
    c=m.exp(m.it(-x*x/50))
    return b*(m.lo(c)*Q('.3989422804014326779399460599') if j%2 else m.up(c)*Q('.3989422804014326779399460600'))

def envelope(b):
    # b measured in 10^-23 units, per side
    r=root((Q('4.32162')-2*b)*Q('1e-23')/Q('.019'))+Q('5.1e-13')
    f5,f6=Q('1.05e-10'),Q('5.55e-16')
    def eps(f,p):
        return r*root(Q('.4')**2/f+1/p)+Q('1.2e-7')
    e=eps(f6,Q('3.378e-16'))
    assert eps(f5,Q('8.05e-11'))<Q('.000007')
    rad=min(Q('.0021'),r*root(1/f6)+Q('5.1e-8'))
    a=m.data['cuts'][6]
    ml=10**16*(tail(a+rad,7)-tail(Q('49.4'),6))
    mu=10**16*(tail(a-rad,6)-tail(Q('49.4'),7))
    var=(Q('.01704')+e)**2
    l=10000*(Q('44.608578')-e)//1
    u=ray.ceil(10000*(Q('44.608731')+e))
    assert 446050<=l<u<=446120
    K=1+var*Q('6.62')**2*exp(Q('.123')*Q('6.62'))/2
    def H(y,nom,g,hess):
        z=Q(y)-Q('44.609')
        M=z+Q('.119')
        assert (2*M+Q('.591')*M*M)*exp(z*Q('.591')-Q('.591')**2/2)<hess
        num=Q(nom)+Q(g)*e+hess*e**2/2
        return 446090+ray.ceil(10000*num*exp(z*(Q('.000422')+e)+var/2))
    h,h2=H(47,'.00044','1.008',32),H(53,'.002551','1.098',7300)
    print('eps, rad, masses, K, envelope',*[float(t) for t in (e,rad,ml,mu,K)],l,u,h,h2,flush=True)
    assert 446090<h<h2<=450000
    return (ml*(1-var/2)*10**10//1) * Q(1,10**10),ray.ceil(mu*10**10)*Q(1,10**10),ray.ceil(K*10**10)*Q(1,10**10),l,u,h,h2
def runloop(exe):
    b=Q(0)
    for j in range(3):
        args=envelope(b)
        tables=''.join(' '.join(map(str,row))+'\n' for row in ray.inputs(*args))
        out=run([str(exe)],input=tables,text=True,capture_output=True)
        if out.returncode:raise Exception(out.stderr)
        print(out.stdout,flush=True)
        b=Q(int(out.stdout.split('Any split: ')[1].split()[0]),10**10)
        assert b>Q(['2.15032','2.15579','2.15590'][j])

def checks():
    normlo=Q('0.079788456080286535587989211986')
    normhi=Q('0.079788456080286535587989211988')
    assert normlo<ray.c_l/(5*Q(ray.D))<=ray.c_u/(5*Q(ray.D))<normhi
    eta=Q('1.34e-15')
    a=Q('13.3')*eta+Q('1.04')*Q('.18e-15')
    b=5*eta
    assert root(a*a+b*b)/Q('.038')<Q('5.1e-13')
    assert Q('4.32112013e-23')+Q('5e-18')**2/Q('4e-7')+(a*a+b*b)/Q('.076')<Q('4.32162e-23')
    cuts=[abs(m.data['cuts'][i])+Q('5.1e-8') for i in (6,5,4,3,2,1,2,3,4,5,6)]
    f=[Q('.07978845')*m.lo(m.density(m.it(x))) for x in cuts]
    assert f[0]>Q('5.55e-16') and f[1]>Q('1.05e-10')
    q=[Q(float(t)) for t in (ray.HERE/'lift13.txt').read_text().split()]
    assert len(q)==143
    for i,k in [(0,0),(1,1),(11,1),(12,0)]:
        assert sum(q[i*11+j]**2/f[j] for j in range(11))<=Q('.16')/[Q('5.55e-16'),Q('1.05e-10')][k]
    e=Q('7e-6')
    assert (Q('.02182')+e)**2<Q('.0006')
    assert (2*9+Q('.6')*81)*exp(Q('8.69')*Q('.6'))<13000
    assert (Q('.00489')+Q('1.20')*e+6500*e**2)/(1-Q('8.69')*Q('.00028')-Q('.0003'))<Q('.06')
    assert Q('.99987')*(1+Q('.022')**2/4)<1
    print('Budget and lift bounds passed.')
if __name__=='__main__':
    checks()
    m.verify()
    with TemporaryDirectory() as d:
        exe=Path(d)/'ray'
        run(['g++','-O3','-std=c++17',ray.HERE/'ray.cpp','-o',exe],check=True)
        runloop(exe)
