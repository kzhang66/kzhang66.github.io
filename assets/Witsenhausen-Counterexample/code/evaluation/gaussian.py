"""Gaussian interval subroutines from the accompanying finite-grid program."""
from fractions import Fraction as F
from functools import lru_cache
from math import isqrt


def _ceil(a, b):
    return -((-a)//b)


def _normal(bits):
    """Enclose CDF and density, endpoints in integer units of 2**(-bits)."""
    S = 1 << bits

    def atan_inv(k):
        n = 2*(bits+1)
        part = sum(F((-1)**j, (2*j+1)*k**(2*j+1)) for j in range(n))
        return part, part+F(1,(2*n+1)*k**(2*n+1))

    a,b = atan_inv(5)
    c,d = atan_inv(239)
    pi0,pi1 = 16*a-4*d, 16*b-4*c
    C0,C1 = isqrt(S*S//(2*pi1)), 1+isqrt(S*S//(2*pi0))
    degree = 8*(bits+2)

    @lru_cache(None)
    def positive(x):
        z = x*x/2
        if z >= bits+1:
            # Q(x) <= phi(x)/x < 1/S, phi(x) < 1/S.
            return S-1,S,0,1
        a,b = z.numerator,z.denominator
        lo = hi = S
        elo = ehi = ilo = ihi = 0
        # Taylor polynomials of odd and even degree bracket exp(-z).
        # Divide each term by 2j+1 for the integral on the unit interval.
        for j in range(degree+2):
            k = 2*j+1
            if j%2:
                elo -= hi
                ilo -= _ceil(hi,k)
                if j != degree+1:
                    ehi -= lo
                    ihi -= lo//k
            else:
                elo += lo
                ehi += hi
                ilo += lo//k
                ihi += _ceil(hi,k)
            lo = lo*a//(b*(j+1))
            hi = _ceil(hi*a,b*(j+1))
        u,v = x.numerator,x.denominator
        return (S//2 + max(0,ilo)*u*C0//(v*S),
                min(S,S//2 + _ceil(ihi*u*C1,v*S)),
                max(0,elo)*C0//S, min(S,_ceil(ehi*C1,S)))

    def bins(cuts):
        a,b,c,d = 0,0,0,0
        for x in cuts:
            r,s,t,w = positive(abs(x))
            if x < 0:
                r,s = S-s,S-r
            # lower mass and lower, upper signed first moment, standard normal
            yield max(0,r-b), c-w, d-t
            a,b,c,d = r,s,t,w
        yield S-b,c,d
    return bins


