"""Rational strengthening of the local lift bound, conditional only on the
geometry and source rule checks in scalar.py. No external numerical library.
"""
from math import isqrt
from fractions import Fraction as F
from audit import cheb, norm_lo, norm_hi, ceilx
import scalar as a
from scalar import E, loexp, C, P
from repeat import rat

def round_up(x,q=10**45): return F(-((-x*q)//1),q)
def sqrt_down(x,q=10**45): return F(isqrt(x*q*q//1),q)

def certify(r_s,r_v):
    local=a.read(C/'ext'/'extarc.txt',13)
    c=[cheb(row,F(0)) for row in local[:14]]
    q=[abs(rat(v)) for v in (P/'lift13.txt').read_text().split()]
    Q=[q[11*i:11*(i+1)] for i in range(13)]
    free=[1,2,3,4,5,6,8,9,10,11,12]
    d=F('1.34')*F(r_s)
    full=list(map(F,'.45 .35 .16 .10 .08 .065 .08 .10 .16 .35 .45'.split()))
    movement=[d]*14
    for k,h in zip(free,full): movement[k]+=min(F(r_v),h)
    movement[0]=movement[-1]=F(0)
    lower=[sqrt_down(norm_lo/5/E(ceilx((abs(c[k])+d)**2/50))) for k in free]
    rule=[[F(int(s),10**82) for s in l.split()] for l in (P/'rule.txt').read_text().splitlines()]
    masses=[]
    for i in range(13):
        L,R=c[i]-movement[i],c[i+1]+movement[i+1]
        assert R-L<11
        M=F(0)
        for z,w in rule:
            x=(L+R+z*(R-L))/2
            M+=w*(R-L)/2*norm_hi/5*round_up(E(ceilx(-x*x/50)))
        # On the 5.6-ellipse, |Im x| < 15 for width <11.
        # Therefore |J f(x)| < 5.5 * .08 * exp(15² / 50)<40.
        assert F('5.5')*(F('5.6')-1/F('5.6'))/2<15
        assert F('5.5')*F('.08')*E(F(225,50))<40
        masses.append(round_up(M+F('1.2e-69')))
    A=[[round_up(sum(p*r[j]*r[k] for p,r in zip(masses,Q))/(lower[j]*lower[k]),10**23)
        for k in range(11)] for j in range(11)]
    assert all(x>0 for row in A for x in row)
    assert A==[list(row) for row in zip(*A)]
    def mv(w): return [sum(a*b for a,b in zip(row,w)) for row in A]
    w=[F(1)]*11
    for _ in range(35):
        x=mv(w)
        w=[round_up(v/max(x),10**20) for v in x]
    ratio=max(x/u for x,u in zip(mv(w),w))
    print('certified squared operator bound |s-d| <=',r_s,'|v| <=',r_v, 'is below', float(round_up(ratio,10**8)))
    return ratio

if __name__=='__main__':
    a.main()
    assert certify('.002','.45')<F('1.963')**2
    assert certify('3.45e-8','.00189')<F('1.946')**2
