"""Enclose the continuous-model cost of each fitted encoder, full Gaussian posterior.
Float only used for reading binary64 policy coefficients.
"""
from fractions import Fraction as F
from math import ceil,floor,isqrt
from evaluation.gaussian import _normal
import json
from pathlib import Path
def out(x,digits=19,up=False):
    z=10**digits
    n=ceil(x*z) if up else floor(x*z)
    return ("-" if n<0 else "")+str(abs(n)//z)+"."+str(abs(n)%z).zfill(digits)

def calculate(row, b=104, k=F(1,5), sigma=F(5),quality=1):
    assert isinstance(k,F) and isinstance(sigma,F) and k>0 and sigma>0 and b>=32
    assert isinstance(quality,int) and quality>=1 and __debug__
    b=max(b,104*quality)
    v=list(map(F,row['levels']));t=list(map(F,row['cuts']))
    assert len(v)==1+len(t) and all(y>=x for x,y in zip(t,t[1:]))
    A=max(1,ceil(max(map(abs,v))))
    # Strip a=1/A, step 1/T, 2 pi a T = 20 pi, exp(20 pi)>10^26.
    T=10*A*quality
    assert F(27,10)**62 > 10**26
    radius=12*quality
    grid=(A+radius)*T
    from math import lcm
    L=lcm(*(x.denominator for x in v))
    assert all(L%x.denominator==0 for x in v)
    centers=[int(L*x) for x in v]
    W=1<<b
    def atan(a):
        v=sum(F((-1)**j,(2*j+1)*a**(2*j+1)) for j in range(48*quality))
        return v,v+F(1,(96*quality+1)*a**(96*quality+1))
    piup=16*atan(5)[1]-4*atan(239)[0]
    c=isqrt(floor(F(W*W,2)/piup))
    # e^(-x), 0<=x<=1, odd Taylor lower bound.
    def lower(x):
        assert 0<=x<=1
        a=x.numerator;d=x.denominator
        l=h=W;res=0
        for i in range(16*quality):
            res+=l if i%2==0 else -h
            q=d*(i+1)
            l=l*a//q;h=(h*a+q-1)//q
        return res
    ratio=lower(F(1,T*T))
    mass=[0]*(2*grid+1);mean=mass.copy();grid_second=0
    crossL=crossU=second=sp=0
    for val,iv,(p,lo,hi) in zip(v,centers,_normal(b)(x/sigma for x in t),strict=True):
        sp+=p;second+=p*iv*iv
        crossL+=min(iv*lo,iv*hi);crossU+=max(iv*lo,iv*hi)
        # Sum lower joint mass contributions at j/T, j increasing or decreasing.
        for dir,start in [(1,ceil(val*T)),(-1,ceil(val*T)-1)]:
            z=dir*(F(start,T)-val)
            a=lower(z*z/2)*c*p//(T*W*W)
            slope=lower(z/T+F(1,2*T*T))
            idx=grid+start
            for pos in range(radius*T):
                if a<=0:break
                mass[idx]+=a;mean[idx]+=iv*a
                grid_second+=iv*iv*a
                idx+=dir
                a=(a*slope)>>b
                slope=(slope*ratio)>>b

    # All positive masses were rounded down. The loss increases by at
    # most 4 A^2 per unit of missing mass, even after refitting.
    err=F(1,10**(24*quality))
    Sm=F(sum(mass),W)
    missed=1+err-Sm
    assert 0<=sp<=W and 0<=missed
    s=F(second,L*L*W)
    splus=s+A*A*F(W-sp,W)
    effortlo=k*k*(sigma**2+s-2*sigma*F(crossU,L*W))
    efforthi=k*k*(sigma**2+splus-2*sigma*F(crossL,L*W))
    J=sum(y*y//x for x,y in zip(mass,mean) if x>0)
    reduced=F(grid_second-J,W*L*L)
    risklo=reduced-F(len(mass),W*L*L)
    riskhi=reduced+4*A*A*missed
    traperr=F(A*A,10**(23*quality))
    lo=effortlo+risklo-traperr
    hi=efforthi+riskhi+traperr
    assert lo<=hi
    return lo,hi,missed,A


if __name__=="__main__":
    from argparse import ArgumentParser
    if not __debug__:
        raise RuntimeError("Run without optimization to keep the checks enabled.")
    parser=ArgumentParser(description=__doc__)
    parser.add_argument("--both",action="store_true",help="Also check the 16,000-level table.")
    args=parser.parse_args()
    checks=[(400,28,".16692289996435691",".16692289996435692"),
            (16000,65,".16692231046570862",".16692231046570863")]
    results=[]
    for n,ceiling,left,right in checks[:2 if args.both else 1]:
        row=json.loads((Path(__file__).resolve().parent/f"numerics/signal{n}.json").read_text())
        print("Checking",n,"levels",flush=True)
        lo,hi,delta,A=calculate(row,b=184)
        assert len(row["levels"])==n and A==ceiling
        assert F(left)<lo<=hi<F(right)
        results.append((lo,hi))
        print("Maximum rounded up",A,"missing mass at most",out(delta,28,True))
        print(out(lo,23),"<=", "cost", "<=",out(hi,23,True),flush=True)
    if args.both:
        excess=results[0][0]-results[1][1]
        assert excess>F("0.000000589498")
        print("Lower bound on J(S400) minus the global minimum:",out(excess,19))
