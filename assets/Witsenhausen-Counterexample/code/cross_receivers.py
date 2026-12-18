"""Strict lower bounds for receiver substitutions. Integer and rational arithmetic.
The compared controllers are the archived exact binary64 affine data.
No Gaussian integration package or rounded posterior is used.
"""
import json
from fractions import Fraction as Q
from pathlib import Path
from math import floor,ceil
from functools import lru_cache

root=Path(__file__).resolve().parent
U=1<<84
R=1<<12
Y=16
def up(a,b):
    return -((-a)//b)

@lru_cache(None)
def gaussian(r):
    # Enclose exp[-(r/R)^2 / 2] in integer units of 1/U.
    assert r>=0
    w = r*r*(U//(R*R*2*(1<<30)))
    assert 0<=w<U
    lo,hi=U-w,up(U*U,U+w)
    for _ in range(30):
        lo,hi=lo*lo//U,up(hi*hi,U)
    return lo,hi

def signal(path):
    data=json.loads(path.read_text())
    c=data.get("controller",data)
    assert c["type"]=="odd_piecewise_affine"
    ends=[Q(0),*map(Q,c["breakpoints"])]
    assert ends==sorted(set(ends))
    pieces=[]
    for j,(s,b) in enumerate(zip(c["slopes"],c["intercepts"],strict=True)):
        l=ends[j]
        if l>=30: break
        z=min(ends[j+1],30) if j+1<len(ends) else Q(30)
        n=ceil(16*(z-l))
        for i in range(n):
            a=l+(z-l)*i/n
            d=l+(z-l)*(i+1)/n
            v,w=sorted([Q(s)*x+Q(b) for x in [a,d]])
            vl,vu=floor(R*v),ceil(R*w)
            ml=floor(gaussian(ceil(d*R/5))[0]*(d-a))
            mu=ceil(gaussian(floor(a*R/5))[1]*(d-a))
            pieces.extend([(ml,mu,vl,vu),(ml,mu,-vu,-vl)])
    assert d==30 and len(c['slopes'])==len(ends)
    return pieces

def weight(ml,mu,v,w,y,z):
    return (ml*gaussian(max(abs(z-v),abs(w-y)))[0],
            mu*gaussian(max(0,v-z,y-w))[1])

def enclose(p):
    tail=2*gaussian(6*R)[1]*U # 2*(25/30)*exp(-18) < 2*exp(-18).
    nodes=[]
    mass=[]
    for i in range(9*Y+1):
        y=i*(R//Y)
        denlo,denhi=0,tail
        numlo,numhi=-10*R*tail,10*R*tail
        prob=0
        for ml,mu,v,w in p:
            l,h=weight(ml,mu,v,w,y,y)
            denlo+=l
            denhi+=h
            numlo+=v*(h if v<0 else l)
            numhi+=w*(l if w<0 else h)
            prob+=weight(ml,mu,v,w,y,y+R//Y)[0]
        assert denlo>0 and numhi>=0
        # Odd nondecreasing posterior is nonnegative at nonnegative inputs.
        nodes.append((max(0,numlo//denhi),up(numhi,denlo)))
        mass.append(prob)
    return [(nodes[i][0],nodes[i+1][1],mass[i]) for i in range(9*Y)]

def lower(a,b):
    # Reflect across zero. Use 1/(10*pi)>1/32.
    s=sum(m*max(0,l-v,u-h)**2 for (l,h,m),(u,v,_) in zip(a,b,strict=True))
    return Q(2*s,32*Y*U**2*R**2)

def common(a,b):
    # Harmonic weight, divided by 2 for max >= mean.
    s=sum((m*n//(m+n))*max(0,l-v,u-h)**2 for (l,h,m),(u,v,n) in zip(a,b,strict=True))
    return Q(s,32*Y*U**2*R**2)

displayed={
    (1,"other"):(8943,8257,464), (2,"other"):(6643,6075,585),
    (3,"other"):(5083,4981,604), (4,"other"):(3818,3844,560),
    (5,"other"):(2943,2889,496),}

def run(j):
    name=f"k0.{j}0_s5.json"
    base=root/"fit_costs/inputs/affine"
    sel=enclose(signal(base/name))
    cases={'other':base/f"{j}.json"}
    for kind,path in cases.items():
        other=enclose(signal(path))
        a,b,c=lower(sel,other),lower(other,sel),common(sel,other)
        assert all(1000*z>r for z,r in zip([a,b,c],displayed[j,kind],strict=True))
        print(j,kind,*[floor(u*10**6) for u in [a,b,c]],flush=True)

if __name__=="__main__":
    assert __debug__
    print("k*10, alternative, receiver substitution loss times 10^6, rounded down")
    print("column 1 uses selected signal, column 2 uses alternative signal, column 3 bounds the worst loss with one receiver")
    for j in range(1,6): run(j)
