"""Evaluate either action of the five stored affine policies at a scalar input.

No third-party dependencies. Closed Gaussian formulas are evaluated in
floating point. These are example outputs, separate from the cost enclosures.
"""
from argparse import ArgumentParser
from bisect import bisect_right
from fractions import Fraction
import json
from math import erfc, exp, fsum, inf, isfinite, pi, sqrt
from pathlib import Path

DATA = Path(__file__).parent/'fit_costs'/'inputs'/'affine'


def phi(t):
    return exp(-t*t/2)/sqrt(2*pi)


def mass(l,r):
    if l >= 0:
        return (erfc(l/sqrt(2))-erfc(r/sqrt(2)))/2
    return (erfc(-r/sqrt(2))-erfc(-l/sqrt(2)))/2


class Policy:
    def __init__(self,k,alternative=False):
        j = 10*Fraction(str(k))
        if j not in range(1,6):
            raise ValueError('Use k = 0.1, 0.2, 0.3, 0.4 or 0.5.')
        path=DATA/(f'{int(j)}.json' if alternative else f'k0.{int(j)}0_s5.json')
        raw=json.loads(path.read_text())
        table=raw.get('controller',raw)
        assert table['type']=='odd_piecewise_affine'
        self.knots = table['breakpoints']
        self.pieces = list(zip(table['intercepts'],table['slopes']))
        assert len(self.pieces) == 1+len(self.knots)

    def signal(self,x):
        if not isfinite(x):
            raise ValueError('The state must be finite.')
        if x == 0:
            return 0.
        a,b = self.pieces[bisect_right(self.knots,abs(x))]
        return (a+b*abs(x)) * (1 if x>0 else -1)

    def first(self,x):
        return self.signal(x)-x

    def second(self,y):
        if not isfinite(y) or abs(y)>40:
            raise ValueError('The floating-point example supports |y| <= 40.')
        if y == 0:
            return 0.
        # Condition on the observation for one unrestricted affine formula.
        # Multiply its likelihood by the conditional cell probability and
        # integrate the first moment before normalizing across all cells.
        num,den = [],[]
        for (a,b),lo,hi in zip(self.pieces,[0]+self.knots,self.knots+[inf]):
            s = sqrt(1+25*b*b)
            sd = 5/s
            for sign in (1,-1):
                yy = sign*y
                mu = (yy-a)*25*b/(s*s)
                l,r = (lo-mu)/sd,(hi-mu)/sd
                p = mass(l,r)
                likelihood = phi((yy-a)/s)/s
                den.append(likelihood*p)
                num.append(sign*likelihood*((a+b*mu)*p+b*sd*(phi(l)-phi(r))))
        return fsum(num)/fsum(den)


if __name__=='__main__':
    p = ArgumentParser(description=__doc__)
    p.add_argument('--k',default='0.2')
    p.add_argument('--alternative',action='store_true')
    p.add_argument('--x',type=float,help='Input to the first controller')
    p.add_argument('--y',type=float,help='Input to the second controller')
    a = p.parse_args()
    if a.x is None and a.y is None:
        p.error('Give --x, --y or both.')
    ctrl = Policy(a.k,a.alternative)
    if a.x is not None:
        print('Signal',ctrl.signal(a.x),'first action',ctrl.first(a.x))
    if a.y is not None:
        print('Second action',ctrl.second(a.y))

