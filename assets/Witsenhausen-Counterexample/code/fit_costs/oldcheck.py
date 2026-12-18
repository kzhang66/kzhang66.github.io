"""Enclose the cost of a tabulated signal at k=j/10, sigma=5 and unit noise.
Run python3 oldcheck.py family j for j in {1,2,3,4,5} with Python 3.10+ and assertions on.
See affine-costs.md for the proof of the error bounds.
"""
import json
from fractions import Fraction as F
from math import floor, ceil, isqrt
from pathlib import Path
import sys

if not __debug__:
    raise RuntimeError("Run without -O")
ROOT = Path(__file__).resolve().parent / "inputs"
A = 56
M = 10*A
P = 160
U = 1 << P
D = 1 << 100
QERR = F(1,10**24)
TERR = F(2,10**18)
RERR = F(1,10**20)
TRAPERR = F(1,10**19)
MASSERR = F(1,10**24)
assert F(27,10)**62 > 10**26 and F(271,100)**50 > 4*10**21
assert F(6,5)*10**5*100*(F(1,10**32)+F(3,6**48)) < QERR
assert 2*16000*F(1,D) < RERR
assert F(24*A*A,10**26-1) < TRAPERR and F(8,10**26-1) < MASSERR
assert F(16*50*101,10**23) < TERR

FAMILY="submitted"
def read(name):
    n=f"k0.{name}0_s5" if FAMILY=='submitted' else name
    z=json.loads((ROOT/"affine"/(n+".json")).read_text(),parse_float=lambda t:F(float(t)),parse_int=F)
    return z["controller"] if FAMILY=='submitted' else z

def standard_normal_constant():
    def pair(n):
        low=sum(F((-1)**j,(2*j+1)*n**(2*j+1)) for j in range(48))
        return low,low+F(1,97*n**97)
    a,b=pair(5)
    c,d=pair(239)
    pi_lower,pi_upper=16*a-4*d,16*b-4*c
    assert pi_lower>F(25,8)
    return isqrt(floor(F(U*U,2)/pi_upper))

C=standard_normal_constant()

def lower_exp(z,terms=16):
    """Lower bound on U exp(-z) from alternating Taylor terms rounded out."""
    assert isinstance(z,F) and 0<=z<=1 and terms%2==0
    a,b=z.numerator,z.denominator
    low=high=U
    s=0
    for i in range(terms):
        s+=low if i%2==0 else -high
        q=b*(i+1)
        low=(low*a)//q
        high=(high*a+q-1)//q
    assert 0<s<=U
    return s

def density_lower(x):
    """Lower bound on U times the N(0,25) density."""
    z=lower_exp(x*x/3200,48)
    for i in range(6):
        z=(z*z)//U
    return (z*C)//(5*U)

def quadrature():
    a=[(F(u,2**128),F(v,2**128)) for u,v in json.loads((ROOT/'rule.json').read_text())]
    assert len(a)==24 and all(-1<x<1 and w>0 for x,w in a)
    for i in range(48):
        diff=abs(sum(w*x**i for x,w in a)-F(1+(-1)**i,i+1))
        assert diff<F(1,10**32)
    return a

def pieces(name):
    """Truncate the positive half of the odd piecewise-affine signal at 50."""
    data=read(name)
    assert data['type']=='odd_piecewise_affine'
    cuts=[F(0)]+data['breakpoints']+[F(50)]
    assert len(cuts)>=2
    for l,h,u,v in zip(cuts[:-1],cuts[1:],data['intercepts'],data['slopes'],strict=True):
        assert l<h and abs(u)+53*abs(v)<=A and 2*abs(v)<=1
        yield l,h,lambda x,u=u,v=v:u+v*x

def discrete(name):
    rule=quadrature()
    length=F(0)
    obs=[]
    effort=F(0)
    for lo,hi,signal in pieces(name):
        assert length==lo
        length=hi
        n=ceil(hi-lo)
        r=(hi-lo)/(2*n)
        assert 0<r<=F(1,2)
        for j in range(n):
            mid=lo+(2*j+1)*r
            for t,w in rule:
                x=mid+r*t
                p=floor(r*w*density_lower(x))
                v=signal(x)
                assert 0<=x<=50 and abs(v)<=A and p>=0
                iv=floor(v*D)
                effort+=F(2*p,100*U)*int(name)**2*(F(iv,D)-x)**2
                if p:
                    obs.append((iv,p))
    assert length==50
    mass=F(2*sum(p for _,p in obs),U)
    missing=1+QERR-mass
    assert 0<=missing<F(1,10**21)
    return obs,mass,effort,missing

def observation(obs,mass):
    """Sum positive-state contributions and add their reflections."""
    radius=12*M
    size=(A+12)*M
    a=[0]*(2*size+1)
    b=a.copy()
    second=0
    multiplier=lower_exp(F(1,M*M))
    for iv,p in obs:
        v=F(iv,D)
        for sign,start in [(1,ceil(v*M)),(-1,ceil(v*M)-1)]:
            z=sign*(F(start,M)-v)
            assert 0<=z<=F(1,M)
            joint=lower_exp(z*z/2)*C*p//(M*U*U)
            ratio=lower_exp(z/M+F(1,2*M*M))
            j=size+start
            assert 0<=j<len(a) and 0<=j+sign*(radius-1)<len(a)
            total=0
            for _ in range(radius):
                if not joint:
                    break
                a[j]+=joint
                b[j]+=iv*joint
                total+=joint
                joint=(joint*ratio)>>P
                ratio=(ratio*multiplier)>>P
                j+=sign
            second+=total*iv*iv
    projected=0
    for j in range(len(a)):
        p=a[j]+a[-1-j]
        m=b[j]-b[-1-j]
        if p:
            projected+=(m*m)//p
    deficit=mass+MASSERR-F(2*sum(a),U)
    assert 0<=deficit<F(1,10**22)
    base=F(2*second-projected,U*D*D)
    return base-F(len(a),U*D*D)-TRAPERR,base+4*A*A*deficit+TRAPERR

def show(x,up=False):
    n=(ceil if up else floor)(x*10**19)
    return str(n//10**19)+'.'+str(n%10**19).zfill(19)

def verify(name):
    assert name in ("1","2","3","4","5")
    obs,mass,effort,missing=discrete(name)
    print(name,2*len(obs),'source nodes, first cost on the discrete measure',show(effort),flush=True)
    a,b=observation(obs,mass)
    low=effort+a-QERR-RERR
    high=effort+b+QERR+RERR+16000*missing+TERR
    assert low<=high
    print(name,show(low),'<= J <=',show(high,True),flush=True)
    return low,high

if __name__=='__main__':
    assert sys.float_info.mant_dig==53 and sys.float_info.radix==2
    assert len(sys.argv)==3 and sys.argv[1] in ("submitted","other") and int(sys.argv[2]) in range(1,6)
    FAMILY=sys.argv[1]
    verify(sys.argv[2])
