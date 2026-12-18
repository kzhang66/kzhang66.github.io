"""Finite lattice pairs and numerical checks for Section 4.3 and Appendix C.3.

This script evaluates analytic formulas in floating point. The proofs in the paper
do not use any output from this script. Use D = log(1/k), sigma = std(X).
Requires Python 3.10+, NumPy and SciPy.
"""
import argparse
import json
import math as m
import numpy as np
from scipy.integrate import quad
from scipy.special import log_ndtr, ndtr

PI = m.pi
ROOT2PI = m.sqrt(2*PI)


def phi(x):
    return m.exp(-0.5*x*x)/ROOT2PI


def cell_sum(sigma, w, shift=0.):
    """Sum cell integrals, including cells with centers out to 14 standard deviations."""
    r = sigma/w
    n = int(m.ceil(14*r)) + 2
    out = []
    for j in range(-n, n+1):
        u = (j+shift)/r
        l, h = u-.5/r, u+.5/r
        prob = ndtr(-l)-ndtr(-h) if l >= 0 else ndtr(h)-ndtr(l)
        out.append((1+u*u)*prob + (l-2*u)*phi(l) - (h-2*u)*phi(h))
    return sigma**2*m.fsum(out)


def fourier(sigma, w, shift=0.):
    r = sigma/w
    n = max(1, int(m.ceil(2/r)))
    return w**2*(1/12 + m.fsum((-1)**j*m.cos(2*PI*j*shift)*m.exp(-2*(PI*j*r)**2) /
                                (PI*j)**2 for j in range(1, n+1)))


def lattice_mse(sigma, w):
    """M_sigma(w), using the stable formula on each side of the transition."""
    return cell_sum(sigma, w) if sigma < .25*w else fourier(sigma, w)


def log_masses(j, n, w, sigma):
    """Grid masses for nearest rounding, including the two clipped tails."""
    a = np.abs(np.asarray(j, dtype=float))
    l = (a-.5)*w/sigma
    h = (a+.5)*w/sigma
    p = log_ndtr(-l)
    q = log_ndtr(-h)
    with np.errstate(divide='ignore'):
        v = p + np.log(-np.expm1(q-p))
    return np.where(a == n, p, v)


class FinitePair:
    def __init__(self, D, sigma, design='uniform'):
        if not (16 <= D <= 10000 and 1.e-10 <= sigma <= 1.e24):
            raise ValueError('Numerical demo range is 16 <= D <= 10000, 1e-10 <= sigma <= 1e24.')
        self.sigma, self.D, self.design = sigma, D, design
        self.tau = m.log(D)/D
        if design not in ['uniform','refined']:
            raise ValueError(design)
        if design == 'refined':
            self.w = m.sqrt(16*D + 4*m.log(D) + 8*m.log(3*ROOT2PI))
        else:
            self.w = 4*m.sqrt(D+m.log(D))
        self.n = 0 if sigma <= 1 else m.ceil(2*sigma/self.w*m.sqrt(m.log(4*sigma**2/self.tau)))

    def signal(self, x):
        return self.w*min(self.n,max(-self.n,m.floor(x/self.w+.5)))

    def first(self, x):
        return self.signal(x)-x

    def second(self, y):
        if not self.n or self.design == 'uniform':
            return self.signal(y)
        if self.n > 250000:
            raise ValueError('This vectorized posterior demo materializes all cells. Use a smaller sigma.')
        j = np.arange(-self.n,self.n+1)
        logp = log_masses(j,self.n,self.w,self.sigma)-.5*(y-j*self.w)**2
        p = np.exp(logp-logp.max())
        return float(np.dot(j,p)/p.sum())*self.w

    def summary(self):
        D, w, sig, tau = self.D, self.w, self.sigma, self.tau
        M = lattice_mse(sig,4*m.sqrt(D))
        d = 4*m.sqrt(D)*(1-1.5*tau)
        lower = lattice_mse(sig,d)/(1+16*m.exp(-2*D))
        if self.n == 0:
            movement, risk = sig*sig, 0.
        else:
            t = self.n*w/sig
            movement = lattice_mse(sig,w)+2*sig**2*(t*phi(t)+ndtr(-t))
            if self.design == 'uniform':
                z = w/2
                risk = 8*(z+1/z)/ROOT2PI/D**2
            else:
                # pi w phi(w/2)/k^2, times an upper bound on the sum of the aliases.
                risk = PI*w/ROOT2PI/(m.sqrt(D)*3*ROOT2PI)/(1-m.exp(-w*w/8))**2
        return {'D': D,'sigma': sig,'design':self.design,'levels':2*self.n+1,
                'spacing':w,'M_4a':M,'lower_Jstar_over_K':lower,
                'upper_pair_cost_over_K':float(movement+risk),
                'uniform_lower_over_K':(1-4*tau)*M,
                'uniform_finite_upper_over_K':(1+3*tau)*M}


def tests():
    """Stress tests for constants, grid comparisons, stage geometry and the new policies."""
    rng = np.random.default_rng(20261215)
    for r in [.05,.09,.15,.24,.3,.55,.8,1.,3.,8.]:
        for shift in [0.,.01,.12,.28,.5]:
            q = cell_sum(r,1.,shift)
            assert abs(q-fourier(r,1.,shift)) < 2.e-11
            assert q >= lattice_mse(r,1.) - 1.e-12
    print('50 shifted lattice checks against Gaussian cell integrals passed')
    for D in np.geomspace(16,10000,51):
        a = m.sqrt(D)
        tau = m.log(D)/D
        d = 4*a*(1-1.5*tau)
        assert d>2 and log_ndtr(-.5*d) > -2*D+2*m.log(d)
        assert 8*D**(-1.5) < .9*tau
        assert 2*(2*a*phi(2*a)+ndtr(-2*a)) < min(tau,.1)
        for sig in [1.e-8,.1,1.,1.01,.25*a,a,2*a,5*a,25*a,100*a,1.e6,1.e18]:
            pair = FinitePair(D,sig)
            result = pair.summary()
            assert result['uniform_lower_over_K'] <= result['lower_Jstar_over_K']
            assert result['lower_Jstar_over_K'] <= result['upper_pair_cost_over_K']
            assert result['upper_pair_cost_over_K'] <= result['uniform_finite_upper_over_K']
            refined = FinitePair(D,sig,'refined')
            assert refined.summary()['upper_pair_cost_over_K'] >= result['lower_Jstar_over_K']
            if 0 < refined.n < 5000:
                j = np.arange(-refined.n,refined.n+1)
                pr = np.exp(log_masses(j,refined.n,refined.w,sig))
                assert abs(pr.sum()-1)<1.e-13
                assert abs(refined.second(.4*refined.w)+refined.second(-.4*refined.w))<1.e-9
    print('612 parameter pairs checked for the finite bounds and the two controller recipes')
    # Check the integrated gain inequality by numerically moving the points.
    for trial in range(100):
        sig = 10**rng.uniform(-.5,1.3)
        centers = np.cumsum(rng.uniform(1.,1.9,22)); centers -= centers[11]+rng.uniform(-.4,.4)
        def cap(t):
            return quad(lambda x:(.25-x*x)*phi((x+t)/sig)/sig,-.5,.5,epsabs=1.e-13)[0]
        val = .25-m.fsum(cap(x) for x in centers)
        assert val>=lattice_mse(sig,1.)-1.e-11
    print('100 separated point sets checked against the centered lattice')
    for D in (16.,100.,1000.,10000.):
        s2 = 16*D+4*m.log(D)+8*m.log(3*ROOT2PI)
        b = m.sqrt(s2+16)
        for c in (0.,2.,6.,8.,10.,12.,16.):
            d = b-c/b
            q = min(50.,d*d/2)
            integral = 2*quad(lambda t:m.exp(-t*t/(2*d*d))/(2*m.cosh(t/2)),0,q)[0]
            L_over_K = d/ROOT2PI*m.exp(2*D-d*d/8)*integral
            asymptotic = (2/3)*m.exp(c/4-2)
            assert abs(L_over_K/asymptotic-1) < 4*m.log(D)/D
            assert c/6-asymptotic <= 2/3+1.e-15
    print('28 directional risk integral and stationary spacing checks passed')
    # Recreate the finite sequence of translations. No placement of points on a lattice at input.
    def gain(x, b, sig):
        lo, hi = (x-.5*b)/sig,(x+.5*b)/sig
        mass = ndtr(-lo)-ndtr(-hi) if lo>=0 else ndtr(hi)-ndtr(lo)
        return ((b*b/4-x*x-sig*sig)*mass + sig*sig*(hi*phi(hi)-lo*phi(lo))
                + 2*x*sig*(phi(lo)-phi(hi)))
    for repeat in range(90):
        b = 1. + repeat / 85.
        sig = b*(1+repeat%11)
        sizes = rng.uniform(.65,1.24,31)*b
        v = np.r_[0., np.cumsum(sizes)]
        v -= v[14]+rng.uniform(0., sizes[14])
        before = v.copy()
        total = 0.
        for i in [*range(14), *range(30,14,-1), 14]:
            amount = b - sizes[i]
            if amount <= 0:
                continue
            group = slice(i+1,None) if i>=14 else slice(None,i+1)
            assert np.all(np.diff(v[group]) >= b-1.e-12)
            assert abs(v[i]-before[i])<1.e-12 and abs(v[i+1]-before[i+1])<1.e-12
            base = m.fsum(gain(y,b,sig) for y in v[group])
            v[group] += amount*(1 if i>=14 else -1)
            change = base - m.fsum(gain(y,b,sig) for y in v[group])
            assert change > -1.e-10
            if abs(before[i+1]) > 2*sig:
                outer = amount*b*b*phi((abs(before[i+1])-2*b)/sig)/(4*sig)
                assert change <= outer + 1.e-10
            total += change
        assert np.all(np.diff(v) >= b-1.e-12)
        initial = m.fsum(gain(y,b,sig) for y in before)
        after = m.fsum(gain(y,b,sig) for y in v)
        assert abs(initial-after-total)<1.e-9
        assert after <= b*b/4-lattice_mse(sig,b)+1.e-10
    print('90 translation tests passed, including both half-lines and the crossing spacing')
    # The empirical curvature calculation uses direct integration of a two-point receiver.
    for level in (.8,2.5,6.):
        for v in (-1.3,0.,.9):
            def risk(u):
                return quad(lambda z:(u-level*m.tanh(level*(u+z)))**2*phi(z),-11,11,epsabs=1.e-12)[0]
            def second(z):
                e = v-level*m.tanh(level*(v+z))
                return (2+4*z*e+(z*z-1)*e*e)*phi(z)
            h = .002
            numeric = (-risk(v+2*h)+16*risk(v+h)-30*risk(v)+16*risk(v-h)-risk(v-2*h))/(12*h*h)
            assert abs(numeric-quad(second,-11,11,epsabs=1.e-12)[0])<1.e-6
    print('9 curvature identities checked against finite differences')
    print('These are numerical consistency checks. The bounds are proved in Appendix C.3.')


if __name__=='__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--D', type=float, default=32.)
    parser.add_argument('--sigma',type=float,default=60.)
    parser.add_argument('--design', choices=['uniform','refined'], default='uniform')
    parser.add_argument('--x',type=float)
    parser.add_argument('--y',type=float)
    parser.add_argument('--test',action='store_true')
    args = parser.parse_args()
    if args.test:
        tests()
    else:
        law = FinitePair(args.D,args.sigma,args.design)
        result = law.summary()
        if args.x is not None:
            result.update(signal=law.signal(args.x),first_action=law.first(args.x))
        if args.y is not None:
            result['second_action']=law.second(args.y)
        print(json.dumps(result,indent=2))
