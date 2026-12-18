"""Supplementary checks for the central switch lemma. Integer arithmetic only."""
from fractions import Fraction as F
from math import factorial
# For pi < 355/113, these rational floors hold.
ph = F(398942,10**6)
assert ph**2*2*F(355,113) < 1
# A 5-wide source collar has minimum mass when centered at +/-4.
# The odd-degree Taylor polynomial underestimates exp(-x) for x >= 0.
prob = ph/5*sum((-1)**j*(F(13,2)**(2*j+1)-F(3,2)**(2*j+1))/(50**j*factorial(j)*(2*j+1)) for j in range(14))
print('source collar mass lower',float(prob))
assert prob>F(285,1000)
# Upper bound exp(x) by (1-x/2^20)^(-2^20), with upward rounding.
# Denominator of x is B = 2(100 T)^2.
P,T,M=10**16,256,2**20
B=2*(100*T)**2
def exp_up(a):
    y=-((-P*M*B)//(M*B-a))
    for _ in range(20): y=-((-y*y)//P)
    return y
# For g in [j/100,(j+1)/100] and t in [(s-1)/T,s/T],
# 1 / (exp(g^2 t^2/2)/2.5 + exp(g^2(1-t)^2/2)) >= m/P.
def test(j):
    u=[exp_up(((j+1)*i)**2) for i in range(1,T+1)]
    m=sum(5*P*P//(2*a+5*b) for a,b in zip(u,u[::-1]))
    return ph*F(j,100)**3*F(m,P*T)-F(2,5)
worst=min(test(j) for j in range(320,403))
print('restricted binary risk per side lower',float(worst))
assert worst>F(41,100)
assert 2*F(41,100)>F(16,100)+F(1,25)*F(7222,2000)**2
# Source lengths, first with .036, then .03832 after curvature refinement.
for s,p in [(2500,3600),(2700,3832)]:
    s=F(s,1000)
    assert F(16,100)+s*s/25 < F(p,100000)*(F(6193,1000)-s)**2
assert F(16,100)+(F(7222,1000)-4)**2/25 < F(36,1000)*16
print("all switch inequalities hold")
