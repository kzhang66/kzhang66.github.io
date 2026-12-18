"""Generate the integer input to path.cpp, using Python integers and exact fractions.
The only input is the list of separation bounds gridrisk.txt checked separately.
"""
from fractions import Fraction as F
from pathlib import Path

here = Path(__file__).resolve().parent
U = 10**24                     # working scale
M, C = 10**11, 10**8           # units for path and table values
PHI = F(39894228040143, 10**14)
D_BINS = range(16, 35)
STEPS = range(88, 201)


def atan_inv(n, count):
    return sum(F((-1)**i, (2*i+1)*n**(2*i+1)) for i in range(count))


def exp_upper(a, b):
    """Upper bound in units 1/U for exp(a/b) on [0,32]."""
    assert b > 0 and 0 <= a <= 32*b
    # x=a/(64*b) <= 1/2. Double the term at degree 18 to cover the tail.
    b *= 64
    v = 2*U
    for j in range(18, 0, -1):
        v = U + (v*a+b*j-1)//(b*j)
    for _ in range(6):
        v = (v*v + U-1)//U
    return v


def source(i):
    # h*phi(i*h/5)/5 * (1-h^2/300), h=1/25
    return (M*PHI.numerator*187499*U)//(125*PHI.denominator*187500*exp_upper(i*i,31250))


def profile(r, j):
    x = F(j,25)
    c = F(35-r,100)/F(243,250)**2
    d = min(F(243,250), x/(1+25*c))
    return (C*(F(r,100)+c*d*d+(x-d)**2/25))//1


def weight(s, n, i):
    # 100 times a valid lower weight on the full cell, including both neighboring gaps.
    # Minimum distance at this endpoint is ((s-1)/25)*(i/n).
    for cutoff, w in [(280,100), (260,94), (240,75), (225,50), (200,25)]:
        if 4*(s-1)*i >= cutoff*n:
            return w
    return 10


def discount(s, n, i, mixed):
    # Maximum of t and 1-t across this observation cell is j/n.
    j = max(i+1,n-i)
    if mixed:
        e = exp_upper((2*s+1)*j*j, 1250*n*n)
        return min(U*(s-1)**3//s**3, U*U*(s+1)**3//(e*s**3))
    L = max(F(75,s-1), F((s+1)*j*j,25*n*n)-F(75,s+1))
    return (U*(1-L**2/5000))//1


def row_at(s, mixed):
    """Integers below C times the restricted binary integral or its mixed-risk charge."""
    n, D, m = (512,64,128) if mixed else (1400,256,256)
    e = [exp_upper(s*s*i*i,1250*n*n) for i in range(n+1)]
    A, B, factors = [], [], []
    for i in range(n):
        w = weight(s,n,i)
        A.append(((e[i]+e[i+1])*50+w-1)//w)
        B.append((e[i]+e[i+1]+1)//2 if mixed else A[-1])
        factors.append(discount(s,n,i,mixed))
    assert min(factors)>0
    # A,B are upper bounds and factors are lower bounds in units 1/U.
    entries = list(zip([U*x for x in factors], A, [D*D*b for b in reversed(B)]))
    pref = C*PHI.numerator*s**3
    denom = PHI.denominator*25**3*U*n
    ordinates = []
    for j in range(1,m+1):
        t = j*j
        # With q=t/D^2, floor each term U*factor/(A+B/q) downward.
        value = sum(f*t//(a*t+b) for f,a,b in entries)
        ordinates.append(pref*value)
    if not mixed:
        return [z//denom for z in ordinates]
    # C*max(0,max_q [I_{1,q} - q*(r+1)/100]), floor only after subtraction.
    h = 100*D*D
    return [max(0,max((z*h - denom*C*(r+1)*j*j)//(h*denom)
                      for j,z in enumerate(ordinates,1))) for r in D_BINS]


def generate():
    # Machin's identity and the alternating series for arctan.
    assert 2*(16*atan_inv(5,15)-4*atan_inv(239,6))*PHI**2 < 1
    risk = [int(x) for x in (here/'gridrisk.txt').read_text().split()]
    assert len(risk)==8200 and min(risk)>=0
    lines = []
    def row(seq):
        lines.append(' '.join(str(x) for x in seq))
    row([50,16,200,M,C])
    row(source(i) for i in range(501))
    row(r*10**6 for r in D_BINS)
    for r in D_BINS:
        row(profile(r,i) for i in range(201))
    for s in STEPS:
        row(row_at(s,False))
        row(row_at(s,True))
        row([0])
    for s in STEPS:
        row([min(risk[max(3550,40*(s-1))-1:40*(s+1)])])
    (here/'build').mkdir(exist_ok=True)
    (here/'build/grid.in').write_text('\n'.join(lines)+'\n')


if __name__ == '__main__':
    generate()
