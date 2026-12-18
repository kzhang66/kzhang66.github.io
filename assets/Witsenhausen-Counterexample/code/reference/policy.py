"""Evaluate the classical reference pair I and h_I for x and y (NumPy).
This is a floating point convenience evaluator. The cost proof uses reference.py.
Run python3 policy.py or python3 policy.py --x 4.0 --y 6.5
"""
from pathlib import Path
from functools import lru_cache
import json, math
import numpy as np

_record=json.loads(Path(__file__).with_name('I94.json').read_text())
_cuts=np.array(_record['cuts'])
_tail=_record['tail']

def signal(x):
    """Odd polynomial signal I including the constant tails."""
    x=np.asarray(x,dtype=float)
    u=np.abs(x)
    z=np.full_like(u,_tail)
    for k,c in enumerate(_record['coef']):
        a,b=_cuts[k:k+2]
        mask=(a<=u)&(u<b)
        z[mask]=np.polynomial.chebyshev.chebval((2*u[mask]-a-b)/(b-a),c)
    return z*np.sign(x)

def first(x):
    """First action, u1=I(x)-x."""
    return signal(x)-np.asarray(x)

@lru_cache(maxsize=8)
def _nodes(order):
    g,w=np.polynomial.legendre.leggauss(order)
    r=np.diff(_cuts)/2
    x=(_cuts[:-1]+r)[:,None]+r[:,None]*g
    pos=signal(x).ravel()
    wt=(r[:,None]*w*np.exp(-x*x/50)/(5*math.sqrt(2*math.pi))).ravel()
    pos=np.r_[pos,_tail]
    wt=np.r_[wt,math.erfc(_cuts[-1]/math.sqrt(50))/2]
    return np.r_[-pos,pos],np.log(np.r_[wt,wt])

def second(y,order=48):
    """Second action at observation y. The weights include both Gaussian tails."""
    a=np.asarray(y,dtype=float)
    out=np.empty(a.size)
    u,lw=_nodes(order)
    for left in range(0,a.size,512):
        v=a.ravel()[left:left+512,None]
        # Remove the quadratic term common to all signal values.
        h=lw+v*u-u*u/2
        h=np.exp(h-h.max(axis=1,keepdims=True))
        out[left:left+len(v)]=(h@u)/h.sum(axis=1)
    return out.reshape(a.shape)

if __name__=='__main__':
    import argparse
    args=argparse.ArgumentParser(description=__doc__)
    args.add_argument('--x',type=float,default=4.0)
    args.add_argument('--y',type=float,default=6.5)
    ab=args.parse_args()
    y=np.linspace(-100,100,1001)
    assert np.max(np.abs(signal(y)+signal(-y)))<1e-14
    h=second(y)
    assert np.max(np.abs(h+h[::-1]))<2e-11
    assert np.max(np.abs(h-second(y,80)))<2e-11
    assert np.min(np.diff(h))>-2e-12
    print('x, I(x), first action',ab.x,float(signal(ab.x)),float(first(ab.x)))
    print('y, second action',ab.y,float(second(ab.y)))
