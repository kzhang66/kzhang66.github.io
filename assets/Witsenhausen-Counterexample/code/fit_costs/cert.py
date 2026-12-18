"""Cost of a complete stored polynomial fit or of the production affine table."""
import json,sys
from fractions import Fraction as F
from math import floor, ceil, isqrt
from pathlib import Path
if not __debug__:raise RuntimeError("Enable assertions.")
ROOT=Path(__file__).resolve().parent/"inputs"
A=72; M=12*A; P=188; U=1<<P; D=1<<116
mult=2
QERR=F('1e-29');TERR=F('1e-24');RERR=F('1e-28')
TRAPERR=F('1e-26');MASSERR=F('1e-30')
assert F(8,7)*10**6*58*(F('1e-38')+F(5,8**48)) < QERR
assert 2*25000*(F(1,D)+F(18,2**150)) < RERR
assert F(24*A*A,1)/(F('2.71')**75-1) < TRAPERR and 8/(F('2.71')**75-1) < MASSERR
assert 16*50*12*F('.4')/F('2.71')**67 < TERR
assert F(58,5)**2/2>67
assert 16*58**2>F(1,4)*(72+58)**2+144**2
def file(name):
    return json.loads((ROOT/name).read_text(),parse_float=lambda t:F(float(t)),parse_int=F)
def standard_normal_constant():
    def pair(n):
        low=sum(F((-1)**j,(2*j+1)*n**(2*j+1)) for j in range(48))
        return low,low+F(1,97*n**97)
    a,b=pair(5)
    c,d=pair(239)
    pi_lower,pi_upper=16*a-4*d,16*b-4*c
    assert pi_lower>F(314,100)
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
    z=lower_exp(x*x/6400,48)
    for i in range(7):
        z=(z*z)//U
    return (z*C)//(5*U)

def quadrature():
    a=[(F(u,2**128),F(v,2**128)) for u,v in json.loads((ROOT/'rule.json').read_text())]
    assert len(a)==24 and all(-1<x<1 and w>0 for x,w in a)
    for i in range(48):
        diff=abs(sum(w*x**i for x,w in a)-F(1+(-1)**i,i+1))
        assert diff<F(1,10**38)
    return a

def chebyshev_to_power(coeff,center,radius):
    """Exact coefficients of sum c_n T_n(center+radius*t)."""
    def times_v(poly):
        return [center*a+radius*b for a,b in zip(poly+[0],[0]+poly)]
    base,first=[F(1)],[center,radius]
    out=[F(0)]*len(coeff)
    for a in coeff:
        for k,z in enumerate(base):
            out[k]+=a*z
        base,first=first,[2*b-c for b,c in zip(times_v(first),base+[0,0],strict=True)]
    return out

def polys(j,cen):
    name=f"k0.{j}0_s5_"+("centered" if cen else "shifted")+".fit.json"
    data=file("fits/"+name)
    cuts=data["cuts"]
    assert cuts[0]==0 and max(map(abs,cuts))<=60 and abs(data['tail'])<72
    for l,h,a in zip(cuts[:-1],cuts[1:],data["coef"],strict=True):
        assert l<h and len(a)<=18 and sum(map(abs,a))<72
        hi=min(h,F(58))
        if hi<=l:continue
        n=ceil(2*(hi-l))
        step=(hi-l)/n
        for i in range(n):
            mid=l+step/2+step*i
            coeff=chebyshev_to_power(a,(2*mid-l-h)/(h-l),step/(h-l))
            var=sum(abs(ak)*8**k for k,ak in enumerate(coeff) if k)
            assert var<=2 and abs(coeff[0])+var<=72,(j,cen,l,float(var))
            yield mid-step/2,mid+step/2,coeff
    if cuts[-1]<58:
        for i in range(int(cuts[-1]),58):yield F(i),F(i+1),[data["tail"]]
def panels(j,cen):
    for lo,hi,coeff in polys(j,cen):
        assert 0<=lo<hi<=58 and hi-lo<=1
        c=[F(floor(2**150*v),2**150) for v in coeff]
        def g(t,c=c):
            ret=F(0)
            for u in reversed(c):ret=ret*t+u
            return ret
        yield lo,hi,g
def discrete(j,cen):
    rule=quadrature()
    assert sum(w for t,w in rule)<3
    last=F(0);obs=[];effort=F(0)
    for lo,hi,g in panels(j,cen):
        assert lo==last
        last=hi
        mid=(hi+lo)/2;r=(hi-lo)/2
        for t,w in rule:
            x=mid+r*t
            p=floor(r*w*density_lower(x))
            v=g(t)
            assert 0<=x<=58 and abs(v)<=A and p>=0
            iv=floor(v*D)
            effort+=F(2*p,100*U)*j*j*(F(iv,D)-x)**2
            if p:obs.append((iv,p))
    assert last==58
    mass=F(2*sum(p for _,p in obs),U)
    missing=1+QERR-mass
    assert 0<=missing<F("1e-27"),float(missing)
    return obs,mass,effort,missing
def observation(obs,mass):
    """Reflect the positive source half and enclose the posterior cost."""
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
        p=a[j]+(a[-1-j] if mult==2 else 0)
        m=b[j]-(b[-1-j] if mult==2 else 0)
        if p:
            projected+=(m*m)//p
    deficit=mass+MASSERR-F(mult*sum(a),U)
    assert 0<=deficit<F(1,10**22)
    base=F(mult*second-projected,U*D*D)
    return base-F(len(a),U*D*D)-TRAPERR,base+4*A*A*deficit+TRAPERR

def verify(j,cen):
    obs,mass,effort,missing=discrete(j,cen)
    a,b=observation(obs,mass)
    low=effort+a-QERR-RERR
    high=effort+b+QERR+RERR+25000*missing+TERR
    low=floor(low*10**24);high=ceil(high*10**24)
    assert 0<low<=high and high-low<500
    return low,high
if __name__=="__main__":
    j=int(sys.argv[1])
    assert j in range(1,6) and sys.argv[2] in ("0","1")
    cen=int(sys.argv[2])
    print(j,cen,*verify(j,cen))
