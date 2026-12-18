"""Outward integer enclosures for two terminal polynomials on moving cells."""
import json
from fractions import Fraction as Q
from pathlib import Path
from math import isqrt
if not __debug__: raise RuntimeError('Assertions are required')
data=json.loads((Path(__file__).parent/'I94.json').read_bytes(),parse_float=Q,parse_int=Q)
D=10**30
def it(x):
    a=Q(x)*D
    return a//1,-(-a//1)
def add(x,y):
    return (x[0]+y[0],x[1]+y[1])
def neg(x):
    return (-x[1],-x[0])
def mul(x,y):
    a,b=x;c,d=y
    if 0<=a and 0<=c:return (a*c//D,-(-b*d//D))
    v=(a*c,a*d,b*c,b*d)
    return min(v)//D,-(-max(v)//D)
def square(x):
    a,b=x
    return 0 if a<=0<=b else min(a*a,b*b)//D,-(-max(a*a,b*b)//D)
def divpos(x,y):
    assert y[0]>0
    return mul(x,(D**2//y[1],-(-D**2//y[0])))
def up(x):
    return Q(x[1],D)
def lo(x):
    return Q(x[0],D)
def show(x):
    return tuple(round(v/D,12) for v in x)
one=(D,D)
def exp(x):
    assert -64*D<=x[0]<=x[1]<=64*D
    a,b=x
    l=h=D
    for j in range(28,0,-1):
        c,d=min(a*l,a*h,b*l,b*h),max(a*l,a*h,b*l,b*h)
        l,h=D+c//(D*128*j),D-(-d//(D*128*j))
    l-=1;h+=1
    assert 0<l<=h
    for _ in range(7):l,h=l*l//D,-(-h*h//D)
    return l,h
def poly(k):
    a,b=data['cuts'][k:k+2];t=it(2/(b-a));u=it(-(a+b)/(b-a))
    co=list(map(it,data['coef'][k]))
    def val(x):
        z=add(mul(x,t),u)
        h=add(z,z)
        p0,p1=one,z
        v=add(co[0],mul(z,co[1]))
        for c in co[2:]:
            p0,p1=p1,add(mul(h,p1),neg(p0))
            v=add(v,mul(c,p1))
        return v
    return val
def density(x):
    return exp(mul(square(x),it('-.02')))
def moments(k,step=5):
    if k==6:
        L,A,B,R=403696,403738,485000,494000
        c,levels='44.609',[47,53]
        support=it('44.49')[0],it('45.2')[1]
        factor=10**16
    if k==5:
        L,A,B,R=319720,319722,403696,403738
        c,levels='35.90',[Q('44.59')]
        support=it('30')[0],it('36.15')[1]
        factor=10**11
    p=poly(k)
    base=it(c)
    zero=(0,0)
    ys=[add(it(y),neg(base)) for y in levels]
    acc=[zero]*(3+2*len(ys))
    norm=it('0.079788456080286535587989211986')[0],it('0.079788456080286535587989211988')[1]
    for a,b,uncertain in [(L,A,True),(A,B,False),(B,R,True)]:
        for l in range(a,b,step):
            r=min(l+step,b)
            x=l*(D//10000),r*(D//10000)
            fx=mul(density(x),norm)
            mass=mul((0 if uncertain else fx[0],fx[1]),it((r-l)*factor//10000))
            v=p(x)
            assert support[0]<=v[0]<=v[1]<=support[1]
            w=add(v,neg(base)); w2=square(w)
            entries=[one,w,w2]
            for y in ys:
                e=exp(add(mul(y,w),mul(it('-.5'),w2)))
                deriv=mul(add(one,mul(w,add(y,neg(w)))),e)
                entries.extend([mul(w,e),square(deriv)])
            acc=[add(t,mul(mass,v)) for t,v in zip(acc,entries)]
    ans=[acc[0]]+[divpos(t,acc[0]) for t in acc[1:]]
    print(k,'mass E[w] E[w²], then E[N], E[derivative²]',list(map(show,ans)))
    return ans
if __name__=='__main__':
    for k in (6,5):moments(k)

def verify():
    from math import factorial
    assert 2*D<2**29*factorial(29)
    a=moments(6)
    b=moments(5)
    assert lo(a[0])>=Q('3.378') and up(a[0])<=Q('3.406')
    assert lo(a[1])>=Q('-.000422') and up(a[1])<=Q('-.000269')
    assert up(a[2])<=Q('.01704')**2
    assert up(a[3])<=Q('.00044') and up(a[4])<=Q('1.008')**2
    assert up(a[5])<=Q('.002551') and up(a[6])<=Q('1.098')**2
    assert lo(b[0])>Q('8.05') and up(b[0])<Q('8.07')
    assert lo(b[1])>=Q('-.000265') and up(b[1])<=Q('-.000229')
    assert up(b[2])<Q('.000476')
    assert up(b[3])<=Q('.00489') and up(b[4])<=Q('1.20')**2
    for k,x,y,z in [(4,'31.90','31.91','28.043'),(5,'32','32.01','35.89')]:
        assert up(poly(k)((it(x)[0],it(y)[1])))<=Q(z)
        assert Q('.07978845')*lo(density(it(y)))>Q('9e-11')
    print('All directed moment comparisons passed.')
