"""Compute a finite upper bound for disjoint changes along the selected sequence.
Print exponents symbolically. This command does not enumerate policy tables.
"""
from argparse import ArgumentParser
from fractions import Fraction as F
from math import isqrt
from series import plans,pow2,tail

def upperroot(r,bits):
    assert r>=0
    base=1<<bits
    return F(1+isqrt((base*base*r.numerator)//r.denominator),base)

def prefix_radius(p):
    m,s,sigma=p.m,p.s,p.sigma
    px,mx=tail(F(m,8)/sigma,p.q+32)
    pz,mz=tail(F(m,2),p.q+32)
    outside=4*((2*m+4*s+2)**2*(px+pz)
                +64*sigma**2*(mx+pz)+16*(mz+px))
    sqrt_eta=pow2(-((p.q+3)//2))
    R=m*sqrt_eta*(2*m/sigma+1/(2*p.K))
    a=upperroot(4*R+outside,p.q+32)
    B=2*sigma+1/p.k
    return (4*sqrt_eta+8*p.xi+upperroot(outside,p.q+32)
            +((m+B)**2+(4*m+2*s+1+B)/2)*a)

def plan(b,k=F(1,5),sigma=F(5)):
    if b<1 or min(k,sigma)<=0: raise ValueError("invalid input")
    last=0
    for p in plans(k,sigma):
        assert p.m>=last
        last=p.m
        if p.q>=b and prefix_radius(p)<pow2(-b): return p

if __name__=="__main__":
    parser=ArgumentParser(description=__doc__)
    parser.add_argument("b",type=int)
    parser.add_argument("--k",type=F,default=F(1,5))
    parser.add_argument("--sigma",type=F,default=F(5))
    args=parser.parse_args()
    p=plan(args.b,args.k,args.sigma)
    print("Common prefix at stage",p.q,"suffices within",pow2(-args.b))
    print(f"At most {p.q-1} + (2^{p.width} - 1) disjoint changes larger than the tolerance.")
    print("The count does not determine the index of the last change.")
