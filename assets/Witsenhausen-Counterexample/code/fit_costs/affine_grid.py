"""Theory companion for Sections 8-11. This module does not integrate a general table.
All sizes and error bounds use rational arithmetic. It accepts certified cost
intervals supplied by a separate evaluator. No global enumeration was run for
the five Figure 3 cases.
"""
import argparse
from fractions import Fraction as F
from itertools import combinations_with_replacement
from math import prod,comb
def root_hi(x,p,bits=64):
    """Rational upper bound for a pth root."""
    x=F(x)
    assert x>=0 and p>0
    scale=1<<bits
    lo,hi=0,scale
    y=x*scale**p
    while hi**p<y:hi*=2
    while hi-lo>1:
        m=(lo+hi)//2
        if m**p<y:lo=m
        else:hi=m
    assert hi**p>=y
    return F(hi,scale)
def moments(p):
    assert p%2==0
    return root_hi(prod(range(1,p,2)),p)
def bounds(k,sigma,n,M=None):
    """Upper bounds on epsilon and the two one-sided covering radii."""
    k,sigma=F(k),F(sigma)
    M=n if M is None else M
    assert k>0 and sigma>0 and isinstance(n,int) and isinstance(M,int) and min(n,M)>0
    K=k*k
    def sqrt(x):return root_hi(x,2,64+n.bit_length()+M.bit_length())
    def A(p):return (3+2*moments(2*p))**2+moments(p)
    def D(a,b):
        return 2*sqrt(3)*(12*a*a*sigma**2+2*sqrt(F(66,7))*a*b*sigma+b*b)
    eps=96*K*sigma**2/n**2 + sigma**2*((K+13)*A(2)**2 + (9*moments(4)+8)**2*sigma**2*A(4)**2)/M**2
    r1=sqrt(2*D(2,2*sigma)/n)+sigma*A(2)/M
    r2=sqrt(2*D(4,6*sigma+2)/n)+sigma*A(6)*((3*moments(6)+4)*sigma+moments(6))**2/M+sqrt(eps)
    return eps,r1,r2
def size_for_gap(k,sigma,tol):
    """M=n. With cost error <= tol/4, n suffices for gap <= tol for the minimum estimate."""
    a=2*bounds(k,sigma,1)[0]/F(tol)
    assert a>0
    u=root_hi(a,2)
    return max(1,-(-u.numerator//u.denominator))
def grid(sigma,n,M):
    """Yields pairs (common slope, increasing intercepts).
    The cut after cell i is sigma * sqrt(3) * inverse_Phi(i/n), i=1,...,n-1.
    """
    assert sigma>0 and n>=1 and M>=1
    pos=[F(sigma)*j/(M-j) for j in range(1,M)]
    for coeff in combinations_with_replacement([-x for x in pos[::-1]]+[F(0)]+pos,n):
        yield F(1,M),coeff
def screen(k,sigma,n,M,alpha,grid_intervals,proposals=()):
    """Inputs are certified [lower,upper] in exact grid order, then optional extras.
    Output is a lower/upper bracket on J*, indices retained and both covering radii.
    The caller is responsible for correctness and coverage of the supplied costs.
    """
    alpha=F(alpha)
    assert alpha>0
    eps,r1,r2=bounds(k,sigma,n,M)
    intervals=list(grid_intervals)
    assert len(intervals)==comb(n+2*M-2,n)
    intervals.extend(proposals)
    estimates=[]
    for l,h in intervals:
        l,h=F(l),F(h)
        assert 0<=h-l<=2*alpha
        estimates.append((l+h)/2)
    z=min(estimates)
    keep=[i for i,v in enumerate(estimates) if v<=z+eps+2*alpha]
    return (max(F(0),z-alpha-eps),z+alpha),keep,(r1,r2)
def self_test():
    for n in range(1,5):
        for m in range(1,5):
            a=list(grid(F(5),n,m))
            assert len(a)==len(set(a))==comb(n+2*m-2,n)
            assert all(sorted(row)==list(row) and len(row)==n for slope,row in a)
    # n=M=1 has only V=x. Its exact refitted cost is sigma^2/(sigma^2+1).
    bracket,indices,r=screen(F('0.2'),5,1,1,F('1e-8'),[(F(25,26),F(25,26))],[(1,1)])
    assert indices==[0,1] and bracket[0]==0 and bracket[1]<1
    for k,s in [('0.2',5),('0.5','0.05'),('0.4',5),(2,1)]:
        tol=F('1e-5')
        n=size_for_gap(k,s,tol)
        assert 2*bounds(k,s,n)[0]<=tol
        assert all(a>b for a,b in zip(bounds(k,s,n),bounds(k,s,2*n)))
if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--k',type=F,default=F(1,5))
    parser.add_argument('--sigma',type=F,default=F(5))
    parser.add_argument('--tolerance',type=F,default=F('1e-4'))
    args=parser.parse_args()
    self_test()
    n=size_for_gap(args.k,args.sigma,args.tolerance)
    print('n=M=',n,' with cost error at most',args.tolerance/4)
    print('number of mandatory tables = binomial(',3*n-2,',',n,')')
    print('epsilon, r1, r2 (rounded for display)',*[float(x) for x in bounds(args.k,args.sigma,n)])

