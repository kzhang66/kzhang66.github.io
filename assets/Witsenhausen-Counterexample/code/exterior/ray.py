"""Certify the two exterior groups on one ray, given the core envelopes.
Run python3 bootstrap.py. Requires Python >=3.9 and g++ with 128-bit integers.
All table entries are directed integer bounds. No floating-point operations.
"""
from fractions import Fraction as Q
from functools import lru_cache
from math import isqrt
from pathlib import Path
from subprocess import run
from tempfile import TemporaryDirectory

if not __debug__:
    raise RuntimeError("Assertions must be enabled")

HERE = Path(__file__).resolve().parent
D, F, S, U = 10**60, 10**13, 10**10, 10**8
MASS = 10**23

def ceil(x):
    return -((-x) // 1)

# The alternating Machin series brackets pi through rational arithmetic.
def atan(a, n):
    return sum(Q((-1)**j, (2*j+1)*a**(2*j+1)) for j in range(n))

pi_l = 16*atan(5, 48) - 4*atan(239, 49)
pi_u = 16*atan(5, 49) - 4*atan(239, 48)
c_l = isqrt((D**2/(2*pi_u)) // 1)
c_u = isqrt((D**2/(2*pi_l)) // 1) + 1
assert c_l < c_u <= c_l + 2

@lru_cache(None)
def phi(k):
    """Rational brackets for phi(k/10000), k >= 0."""
    assert 0 <= k <= 120000
    a, b = k*k, 2*10**8*256
    # p/d = sum_{j=0}^40 (-a/b)^j/j!; subtract a^40/d for degree 39.
    p = d = 1
    for j in range(40, 0, -1):
        d *= b*j
        p = d - a*p
    lo, hi = (p-a**40)*D//d, -((-p*D)//d)
    for _ in range(8):
        lo, hi = lo*lo//D, -((-hi*hi)//D)
    assert 0 < lo <= hi < D + 1
    return Q(lo*c_l, D**2), Q(hi*c_u, D**2)

def lam(x, alpha):
    """Upper mass ratio; x in .001 units, alpha in .0001 units."""
    w = Q(5000, x)
    mills = w * (1 - w**2 + 3*w**4 - 15*w**6 + 105*w**8)
    return ceil(S * MASS * phi(2*x)[1] * mills * 10000 / alpha)

def inputs(a,m,beta,l,u,h,h2):
    yield (h2*10000,)
    # Masses and core densities are expressed in units of 10^(-23).
    yield (lam(49400, 4),)
    yield tuple(lam(49400+i, 9996) for i in range(1001))
    # Convexity of f on the positive ray gives a lower midpoint mass.
    yield tuple(S*MASS*phi(2*(49400+i)+1)[0]//5000 for i in range(6000))
    # Every observation midpoint and every tested signal is in .001 units.
    yield tuple(F*phi(10*i)[0]//1 for i in range(12001))
    a *= 10**7
    for j in range(7500):
        # z is the right endpoint in .0001 units.
        z = 380000 + 20*(j+1)
        P = 8040000000000*Q(9997, 10000)*phi(z-358980)[0] if z <= 470000 else 0
        L = P + a*phi(max(abs(z-l), abs(z-20-u)))[0]
        H = Q(h if z <= 470000 else h2, 10000)
        if z < 445900:
            T = beta*m*10**7*phi(l-z)[1]
            H -= Q(h-359600,10000)*P/(P+T)
        yield (F*L//1, ceil(U*H))
    yield tuple(F*a*phi(470000+100*j+50-l)[0]//1 for j in range(600))

