"""Finite recursion in Appendix D.5.

The caller supplies bounds for the integrated cost on a grid interval at a
fixed receiver. The output encloses the optimum ON THOSE GRIDS. Domain,
mesh and receiver-selection errors are separate. This file contains the
recursion, not an implementation of the full outer enumeration.
"""
from fractions import Fraction as Q
from itertools import product,combinations
from functools import lru_cache

def solve(cuts, values, pieces, bounds):
    """Return a lower bound, an upper bound and a witnessing list (a,b,u,v).
    A segment connects (a,u) to (b,v). Adjacent segments can jump.
    bounds(a,b,u,v) must return rational lower and upper endpoints.
    """
    cuts=tuple(map(Q,cuts))
    values=tuple(map(Q,values))
    n=len(cuts)-1
    if n<1 or sorted(set(cuts))!=list(cuts) or not values or pieces<1:
        raise ValueError("Invalid mesh or piece budget")
    @lru_cache(None)
    def cell(i,j):
        scores=[]
        for u,v in product(values,repeat=2):
            a,b=cuts[i],cuts[j]
            l,h=bounds(a,b,u,v)
            if not isinstance(l,(int,Q)) or not isinstance(h,(int,Q)) or h<l:
                raise ValueError("Use ordered integer or Fraction enclosures")
            scores.append((l,h,(a,b,u,v)))
        hi,chosen=min((h,L) for l,h,L in scores)
        return min(l for l,h,L in scores),hi,chosen
    # Work with at most s pieces, dropping zero-length cells.
    prev={0:(Q(0),Q(0),())}
    for _ in range(min(n,pieces)):
        nxt=prev.copy()
        for j in range(1,n+1):
            rows=[]
            for i in prev:
                if i>=j: continue
                l,h,lines=prev[i]
                p,t,L=cell(i,j)
                rows.append((l+p,h+t,lines+(L,)))
            upper,path=min((h,lines) for _,h,lines in rows)
            nxt[j]=(min(l for l,_,_ in rows),upper,path)
        prev=nxt
    return prev[n]

def test():
    # Exact independent test on an asymmetric finite state distribution.
    # The second test keeps the same costs inside deliberately loose intervals.
    xs=[Q(2*i+1,2) for i in range(-2,3)]
    masses=[Q(i,15) for i in (2,4,6,2,1)]
    knots=list(range(-2,4))
    levels=(-1,0,2)
    def cost(a,b,u,v):
        def row(x):
            w=(u*(b-x)+v*(x-a))/(b-a)
            # k=.4, hypothetical fixed receiver y/2, standard noise.
            return Q(4,25)*(w-x)**2+(w*w+1)/4
        return sum(p*row(x) for x,p in zip(xs,masses) if a<x<b)
    def oracle(a,b,u,v):
        x=cost(a,b,u,v)
        return x,x
    def interval(a,b,u,v):
        x=cost(a,b,u,v)
        return x-Q(1,1000),x+Q(1,1000)
    for m in (1,2,3):
        true=min(sum(min(cost(Q(a),Q(b),Q(u),Q(v)) for u,v in product(levels,repeat=2))
                     for a,b in zip(p,p[1:]))
                 for s in range(m) for c in combinations(knots[1:-1],s)
                 for p in [(knots[0],)+c+(knots[-1],)])
        for check in (oracle,interval):
            l,h,path=solve(knots,levels,m,check)
            assert l<=true<=sum(cost(*line) for line in path)<=h
            assert len(path)<=m and path[0][0]==knots[0] and path[-1][1]==knots[-1]
            assert all(u[1]==v[0] for u,v in zip(path,path[1:]))
            assert h-l<=Q(m,500)
            if check==oracle: assert l==h
    print('Affine cost recursion matches exhaustive partitions for three budgets.')
if __name__=='__main__':
    test()
