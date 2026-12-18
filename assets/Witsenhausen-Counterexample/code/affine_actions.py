"""Exact comparisons for both actions of the 719-piece classical table.
Only the standard library is needed. Run from the top level with
python3 code/affine_actions.py
"""
from fractions import Fraction as F
from math import comb, isqrt
from bisect import bisect_right
import json

if not __debug__:
    raise RuntimeError("Enable Python assertions")
from pathlib import Path

root = Path(__file__).resolve().parent
signal = json.loads((root/'reference/I94.json').read_text(), parse_float=F)
table = json.loads((root/'fit_costs/inputs/affine/k0.20_s5.json').read_text(),
                   parse_float=lambda x: F(float(x)))['controller']
cuts, coef = signal['cuts'], signal['coef']
knots, aa, bb = (table[k] for k in ['breakpoints','intercepts','slopes'])
assert len(coef) == len(cuts)-1 and cuts[0]==0 and cuts[-1]>40
assert len(knots)+1 == len(aa) == len(bb) == 360 and aa[0]==0
assert knots == sorted(set(knots)) and cuts == sorted(set(cuts))
assert all(abs(c[0])+sum(map(abs,c[1:])) < 70 for c in coef)
assert abs(signal['tail']) < 78 and knots[-1] < 40
assert abs(aa[-1]) <= 35 and abs(bb[-1]) <= F(1,25)
assert 113+F(40,25) < 3*40

def power(c):
    """Chebyshev expansion to ordinary powers in its own coordinate."""
    a, b = [1], [0,1]
    ans = [0]*len(c)
    for v in c:
        for j,x in enumerate(a):
            ans[j] += v*x
        out = [0] + [2*x for x in b]
        for j,x in enumerate(a):
            out[j] -= x
        a,b = b,out
    return ans

def upper_exp(t):
    """Round (1 + t / 2^20)^(-2^20) upward in dyadic arithmetic."""
    d = 1 << 120
    z = -(-d // (1 + t / (1<<20)))
    for _ in range(20):
        z = (z*z + d-1)//d
    return F(z,d)

def square_root_up(x):
    return F(isqrt(int(x*10**40))+1,10**20)

powers = list(map(power, coef))
points = sorted(set(x for x in cuts+knots+[F(i,10) for i in range(210,401)] if 0 <= x <= 40))
tail_density = F(399,1000)*upper_exp(F(32))
prob = 2*tail_density/8
d2 = 9*50*(8+F(1,8))*tail_density
good4 = F(0)
mismatch = 0
for left,right in zip(points,points[1:]):
    mid,rad = (left+right)/2,(right-left)/2
    i,j = bisect_right(cuts,mid)-1,bisect_right(knots,mid)
    a,b = cuts[i:i+2]
    u,v = (2*mid-a-b)/(b-a),2*rad/(b-a)
    c = powers[i]
    # Coefficients of I(mid + rad*t) - S(mid + rad*t), -1 <= t <= 1.
    poly = [v**r * sum(c[n]*comb(n,r)*u**(n-r) for n in range(r,len(c)))
            for r in range(len(c))]
    poly[0] -= aa[j] + bb[j]*mid
    poly[1] -= bb[j]*rad
    e = sum(map(abs,poly))
    # Round up before accumulating to keep the denominator small.
    e = F(-(-e*10**20//1),10**20)
    mass = 2*(right-left)*F(399,5000)*upper_exp(left*left/50)
    mass = F(-(-mass*10**35//1),10**35)
    d2 += mass*e**2
    if e>1:
        assert {left,right} == {cuts[mismatch+1], [x for r,x in enumerate(knots) if abs(aa[r+1]-aa[r]+x*(bb[r+1]-bb[r]))>1][mismatch]}
        prob += mass
        mismatch += 1
    else:
        good4 += mass*e**4
print("Exceptional positive cells",mismatch)
print("Exceptional probability, RMS, fourth norm on good cells")
for x in [prob, square_root_up(d2), square_root_up(square_root_up(good4))]:
    print("upper bound", float(x))

# Combine the printed ceilings with the analytic estimates and Theorem 6.1.
assert mismatch==5
p, d, g = F('5.53e-10'), F('1.5e-4'), F('1e-6')
assert prob < p and d2 < d*d and good4 < g**4
assert F(106) < F('3.3')**4 and 2 < F('1.5')**2 and 3 < F('1.8')**2
e8 = square_root_up(4*tail_density/8**3)
second = d + 7*g + 16*square_root_up(2*p) + 4*e8
assert d + F('1.3e-4') <= F('2.8e-4')
assert second + F('1.7e-4') < F('8.6e-4')
print("Using the benchmark localization estimates, RMS < 2.8e-4 and < 8.6e-4.")

# The fixed-table integration and the benchmark bounds are separate inputs.
record = (root/'fit_costs/log/submitted-2.txt').read_text().splitlines()[-1].split()
assert record[0]=='2' and record[2:-1]==['<=','J','<=']
low, high = map(F, (record[1],record[-1]))
opt_lower = F('0.166922310095540647682618169')
opt_upper = F('0.166922310095540647682618269')
assert F('4.062e-16') < low-opt_upper <= high-opt_lower < F('4.089e-16')
print("Using only the coarse integration, 4.062e-16 < gap < 4.089e-16. For the sharper bound in Table 1 see the S-2-360 enclosure in Appendix E.21.")
