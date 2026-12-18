"""Rational checks for the jump result. Only the printed summaries are rounded."""
from math import comb
from fractions import Fraction as F
from functools import lru_cache

from math import isqrt

S = 10**40  # scale for all integer interval endpoints


def ceil(a, b):
    return -((-a) // b)


def normalizer():
    """Bracket 1/sqrt(2*pi) using Machin's identity and alternating series."""
    def atan_inv(k):
        # Forty terms end with a negative term.
        a = sum(F((-1)**j, (2*j+1)*k**(2*j+1)) for j in range(40))
        return a, a+F(1, 81*k**81)

    a, b = atan_inv(5)
    c, d = atan_inv(239)
    lo, hi = 16*a-4*d, 16*b-4*c
    return isqrt(S*S//(2*hi)), 1+isqrt(S*S//(2*lo))


C0, C1 = normalizer()


@lru_cache(None)
def positive(x):
    """(CDF_lo,CDF_hi,density_lo,density_hi) at rational x >= 0, scaled by S."""
    if x >= 9:
        # Mills upper bound Q(x) <= phi(x)/x. Both Q and phi are below
        # 1e-17 here since exp(40.5) > (27/10)**40 > 1e17.
        return S-S//10**17, S, 0, S//10**17
    z = x*x/2
    a, b = z.numerator, z.denominator
    lo = hi = S
    elo = ehi = ilo = ihi = 0
    # Enclose exp(-z) and integral_0^1 exp(-z*t*t) dt by partial
    # sums through degree 200 and 201, using Taylor's signed remainder.
    for j in range(202):
        k = 2*j+1
        if j % 2:
            elo -= hi
            ilo -= ceil(hi,k)
            if j != 201:
                ehi -= lo
                ihi -= lo//k
        else:
            elo += lo
            ehi += hi
            ilo += lo//k
            ihi += ceil(hi,k)
        lo = lo*a//(b*(j+1))
        hi = ceil(hi*a,b*(j+1))
    p, q = x.numerator, x.denominator
    return (S//2 + max(0,ilo)*p*C0//(q*S),
            min(S, S//2+ceil(ihi*p*C1,q*S)),
            max(0,elo)*C0//S, ceil(ehi*C1,S))


def normal(x):
    a, b, c, d = positive(abs(x))
    return (a,b,c,d) if x >= 0 else (S-b,S-a,c,d)


def masses(cuts):
    bins = [(0,0,0,0)] + [normal(t) for t in cuts] + [(S,S,0,0)]
    for (a,b,c,d), (u,v,w,z) in zip(bins,bins[1:]):
        # Mass and signed first moment of a standard normal on each bin.
        # The moment is phi(left) - phi(right).
        yield max(0,u-b), v-a, c-z, d-w


def encoder():
    # Seven broad cells split into five subcells each. Outermost bins
    # include both unbounded tails on their respective sides.
    edges = [F(s) for s in ('3.3','9.96','16.87','24.16')]
    centers = [F(s) for s in ('0','6.56','13.315','20.4')]
    edges = [-z for z in reversed(edges)]+edges
    centers = [-z for z in centers[:0:-1]]+centers
    cuts, levels = [], []
    for l,r,c in zip(edges,edges[1:],centers):
        for i in range(5):
            cuts.append(l+(r-l)*i/5)
            levels.append(c+F(7,200)*(r-l)*(i-2)/5)
    return cuts[1:],levels


def require(ok, msg):
    if not ok:
        raise ArithmeticError(msg)

def add(*args):
    out = [F(0)] * max(map(len,args))
    for p in args:
        for i,c in enumerate(p):
            out[i] += c
    return out

def mul(*args):
    v = [F(1)]
    for a in args:
        b = a if isinstance(a,list) else [a]
        w = [F(0)]*(len(v)+len(b)-1)
        for i,x in enumerate(v):
            for j,y in enumerate(b):
                w[i+j] += x*y
        v = w
    return v

def transform(p,lo,hi):
    # Coefficients of (1+t)^n p((lo+hi*t)/(1+t)).
    n = len(p)-1
    return add(*(mul(c,[comb(i,j)*lo**(i-j)*hi**j for j in range(i+1)],
                     [comb(n-i,j) for j in range(n-i+1)]) for i,c in enumerate(p)))

def separation(t, cap, knots, certificates):
    d = [F(0),F(1)]
    v = [-t,F(1)]
    r = add([cap],mul(-F(".00998"),v,v))
    R = add(r,mul(F(".040081")/6,d,d))
    g = add(mul(d,d),mul(-4,r))
    require(g[2]>0 and g[1]**2<4*g[0]*g[2], "d > 2 sqrt(r)")
    knots = list(map(F,knots))
    for x in (knots[0],knots[-1]):
        require(cap-F(".00998")*(x-t)**2<0,"endpoints")
    for a,b in certificates:
        B = add(mul(a,d,d),mul(4*a,r),mul(-1,R,d,d),mul(-b,d))
        P = add(mul(B,B),mul(-16*a*a,d,d,r))
        require(len(B)==5 and len(P)==9,"degree")
        for lo,hi in zip(knots,knots[1:]):
            u = min(transform(B,lo,hi))
            w = min(transform(P,lo,hi))
            require(min(u,w)>0,"positive polynomial coefficients")
C=F(81,10000)
K0=F(1998,10000)**2
K1=F(2002,10000)**2

PREC=10**12
N=100
m=6*N

@lru_cache(None)
def density(j):
    # .3989 < 1/sqrt(2 pi) from pi < 355/113.
    t=F(j*j,50*N*N)
    z=term=F(1)
    for k in range(1,42):
        term *= -t/k
        z += term
    return max(0,int(PREC*F(3989,50000)*z))

def mass():
    # If no exceptional cut lies in (-6,6), pair x and x+6 there.
    simple=2*C*36*sum(min(density(max(abs(i),abs(i+1))),
                          density(max(abs(i+m),abs(i+m+1))))
                        for i in range(-m,0))/(N*PREC)
    # An exceptional cut in [j/N,(j+1)/N]. Reflection permits j>=0.
    def sides(j):
        tot=0
        for sign in [-1,1]:
            if sign==1:
                f=[density(j+i+2) for i in range(2*m)]
            else:
                f=[density(abs(j-i)+1) for i in range(2*m)]
            # Pair distance six first. Then pair the remaining inner weights
            # by s -> 6-s, retaining the minimum distance on each small bin.
            w=[min(f[i],f[i+m]) for i in range(m)]
            left=[f[i]-w[i] for i in range(m)]
            tot+=m*m*sum(w)+sum(min(left[i],left[m-1-i])*(m-2*i-2)**2
                                      for i in range(m//2))
        return 2*C*tot/(N**3*PREC)
    with_one=min((sides(j),j) for j in range(m))
    if min(simple,with_one[0])<=F(168,1000):
        raise ArithmeticError("source pairing")
    return simple,with_one


def trial():
    cuts, levels = encoder()
    sigma=F("5.002")
    effort=sigma**2
    columns=[[0,F(0),F(0)] for _ in range(354)]
    for v,(_,P,l,r) in zip(levels,masses([x/sigma for x in cuts])):
        effort+=(v*v*P-2*v*sigma*(l if v>=0 else r))/S
        for col,(_,Q,_,_) in zip(columns,masses([F(i,8)-v for i in range(-176,177)])):
            col[0]+=P*Q
            col[1]+=P*Q*v
            col[2]+=P*Q*v*v
    # Upper masses overestimate the risk of every receiver.
    risk=sum(c-b*b/a for a,b,c in columns if a)/(S*S)
    effort*=K1
    require(effort<F(".13535024") and risk<F(".03226958"),"component costs")
    print("trial effort, risk",float(effort),float(risk))
    return (effort+risk)*sigma/F("4.998")


def checks():
    s0,s1 = F("4.998"),F("5.002")
    require(K0/4>F(".00998") and K1<F(".040081"),"weights")
    t = F("5.4")
    smallpaired = 4*(normal(t/s0)[0]-normal(t/(2*s0))[1])*s0/(S*s1)
    require(smallpaired > F(".615") and F(".615")*F(".274") > F(".167754"),"jump mass")
    print("paired mass at 5.4 lower",float(smallpaired))
    separation(t, F(".274"), [".15",".30",".40","9.2","10.7"], [(F(".825"),F(0))])
    # Lower sum for E[.4/(.4+Z^2)] using e^(-x) >= 1-x+x^2/2-x^3/6.
    lower = F(0)
    for j in range(1,151):
        z = F(j,100)
        v = 1-z*z/2+z**4/8-z**6/48
        require(v>0,"normal kernel bound")
        lower += 2*F(1,100)*F(".3989")*v*F(".4")/(z*z+F(".4"))
    require(lower>F(".49") and 2*K0+2-4*(1-lower)>0,"curvature")
    print("Gaussian expectation lower",float(lower))

    lower=4*(normal(6/s0)[0]-normal(3/s0)[1])*s0/(S*s1)
    require(lower>F(".63") and F(normal(6/s0)[2],S)/s1>F(".038"),"pairing at 6")
    separation(F(6),F(".27"),[".75","1.1","10.1","11.25"],[(F(1),F(".45"))])
    require(F(".038")*F(".45")>F(".017"),"gain")
    separation(F(6), F(".2916"),[".40","1.25","8","10","11","12"],[(F(".95625"),F(0))])
    c=C/(1-C/F(".00998"))
    def sqrt_up(v):
        return F(isqrt(int(v*S*S))+1,S)
    require(2*sqrt_up(c)+F(5,4)*sqrt_up((c+F(".040081")/6)/F(".95625"))<F(".70"),"small d")
    require(F(".00998")*F("1.25")>6*(F(".00998")-C),"maximizing t")
    upper = trial()
    require(upper<(F(".13535024")+F(".03226958"))*s1/s0<F(".167754"),"trial")
    print("uniform trial upper",float(upper))
    _,(one_jump,j) = mass()
    ratio = (5/s1)*(1-162*(1/s0**2-F(1,25)))
    require(ratio>F(".994") and one_jump>F(".16895064"),"mass")
    require(F(".994")*F(".16895064")>F(".167754"),"second comparison")
    print("conditional lower",float(F(".994")*one_jump),"minimum in bin",j)
    d=F(".0402")
    D=F("1.001")*d
    require(F("4.99")**(-2)<d,"tail parameters")
    require((d+D**2)/2<F(".521")*d,"tail lower")
    require(1/(2*((1+D)**2+2*d))>F(".430"),"tail upper")
    require(F(".21")*D/(1-D)<F(".22")*d,"score")
    z=F(".542")
    require((1+D)/(2*(1-D))<z,"endpoints")
    require(F(".430")-F(".521")*z*z>(F(".11")+F("1.125")/4)*(1-z*z),"gap sum")
    require(F("1.125")*(1-D)>F("1.075"),"height")
    print("All rational checks passed.")


if __name__ == "__main__":
    checks()
