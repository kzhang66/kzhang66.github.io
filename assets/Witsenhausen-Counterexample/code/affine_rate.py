"""Conservative rational constants for the global affine approximation theorem.

These are existence and search bounds for any posterior of bounded input norm.
They are deliberately distinct from the sharp asymptotic coefficient of one
optimum and from the recorded costs of the fitted tables.
"""
from argparse import ArgumentParser
from fractions import Fraction as Q
from math import ceil,prod

def evenmoment(sigma,j):
    assert j>=0 and j%2==0
    return sigma**j * prod(range(1,j,2))

def allowance(k,sigma,M):
    k,sigma,M=map(Q,(k,sigma,M))
    assert min(k,sigma)>0 and M>=0
    K=k*k
    D=(2+M)*(1+1/k)
    a=2*(2+M)/k
    # For r>=1, a+2b <= B*r. Jensen on a disk of radius 2b gives
    # log(2 Mcal(a+2b))/log(2) <= N*r^2 by the estimates below.
    B=4+2*D+3*a+2
    # E(1+M+R+|Z|)^4 <= 32(1+M+R)^4. Use log 2>1/2.
    height=ceil(1+512/K).bit_length()
    N=2*(1+B**2/2+height+4*(1+M+B))
    # N*r^2 jumps + 4r+2D+4 cuts/cells + two constant tails
    # fit within m/2 if m >= m0, r=m^(1/4).
    m0=ceil((2*(N+2*D+10))**2)
    # Normal absolute moment upper bounds for orders zero through five.
    u=[1,1,1,2,3,8]
    t=3+M
    C2=(6*u[1]+6*(t*(u[2]+1)+2*(u[3]+u[1]))
        +sum(co*(u[j+3]+3*u[j+1]) for j,co in enumerate((t*t,4*t,4))))/(2*K)
    # For |j|>=L, (d_j-D)_+ >= |j|/2 and the fifth-root
    # Gaussian factor is at most exp(-|j|)<=2^(-|j|).
    L=ceil(2*(1+D)+160*sigma**2+1)
    # b_j <= factor*(2+|j|) times this Gaussian factor.
    factor5=K*C2**2/(64*sigma)
    W5=factor5*((2*L+1)*(L+2)+8)**5
    # n=floor(m/2)>=m/3. Bound each squared sum in the tail by twice
    # the sum of squares, and m^4 by |X|^16 on the discarded tails.
    tail=(18*K+72)*evenmoment(sigma,18)+(
        2*K*D*D+2*(3*D+2+M)**2)*evenmoment(sigma,16)
    small=(K*sigma**2+(2+M)**2)*m0**4
    large=81*W5+tail
    # C from the fixed-partition comparison, with sqrt(2pi)<3
    # and sqrt(3pi/2)<3.
    fixed=9*K*sigma*(12*sigma+2*D)
    return ceil(max(small,large)),ceil(fixed)

def pieces(C,error,power):
    assert C>0 and error>0
    l,r=0,1
    while r**power*error<C:r*=2
    while r-l>1:
        m=(r+l)//2
        if m**power*error>=C:r=m
        else:l=m
    assert (r-1)**power*error<C<=r**power*error
    return r

if __name__=="__main__":
    p=ArgumentParser(description=__doc__)
    p.add_argument('--k',type=Q,default=Q(1,5))
    p.add_argument('--sigma',type=Q,default=Q(5))
    p.add_argument('--error',type=Q,default=Q('1e-4'))
    a=p.parse_args()
    moving,fixed=allowance(a.k,a.sigma,2*a.sigma+1/a.k)
    for title,C,j in [('prescribed quantiles',fixed,2),('free cuts',moving,4)]:
        print(title,'constant',C,'power',j,'sufficient m',pieces(C,a.error,j))
    print('Approximation only. Add the global interval width and arithmetic tolerance.')

