"""A 400-level signal and Gaussian Bayes receiver, using only Python.
X~N(0,25), Z~N(0,1), Y=T(X)+Z. The controls are u1(X), u2(Y).
The cost check in the benchmark uses the exact posterior of the saved
signal table. This module evaluates the receiver in floating-point arithmetic.
"""
from math import erfc, exp, fsum, isfinite, log, sqrt
from bisect import bisect_right

import json
from pathlib import Path

_record = json.loads((Path(__file__).resolve().parent / "numerics/signal400.json").read_text())
CUTS = tuple(_record["cuts"])
LEVELS = tuple(_record["levels"])
assert CUTS[199] == 0 and CUTS == tuple(-x for x in CUTS[::-1])
assert LEVELS == tuple(-x for x in LEVELS[::-1])


def T(x):
    """Signal including the first control. At a cut use the right interval."""
    if not isfinite(x):
        raise ValueError("Expected a finite source.")
    return LEVELS[bisect_right(CUTS,x)]

def u1(x):
    return T(x)-x

def _prior():
    # Evaluate probabilities from the closer tail to avoid cancellation.
    tails = [0.5*erfc(t/(5*sqrt(2))) for t in CUTS[199:]] + [0.]
    pos = tuple(a-b for a,b in zip(tails,tails[1:]))
    p = pos[::-1]+pos
    assert len(p)==400 and min(p)>0 and abs(fsum(p)-1)<1e-13
    return tuple(log(w)-v*v/2 for v,w in zip(LEVELS,p))

_INTERCEPTS = _prior()

def u2(y):
    """Bayes action at the second controller's observation."""
    if not isfinite(y):
        raise ValueError("Expected a finite observation.")
    anchor = LEVELS[-1] if y>=0 else LEVELS[0]
    logw = [c+y*(v-anchor) for c,v in zip(_INTERCEPTS,LEVELS)]
    peak = max(logw)
    w = [exp(a-peak) for a in logw]
    return fsum(v*a for v,a in zip(LEVELS,w))/fsum(w)

if __name__=="__main__":
    print("T(4)",T(4))
    print("u1(4)",u1(4))
    print("u2(6.5)",u2(6.5))

