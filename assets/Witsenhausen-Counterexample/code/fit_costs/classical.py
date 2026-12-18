"""Compare the true Figure 3 collocation polynomial with v9's separate I.
All polynomial and mass bounds use fractions. v9 Theorem 6.2 enters at the end.
"""
from cert import ROOT,file,chebyshev_to_power, F, floor, json
from math import comb,isqrt
from bisect import bisect_right
ref=json.loads((ROOT/'I94.json').read_text(),parse_float=F,parse_int=F)
fit=file('fits/k0.20_s5_centered.fit.json')
def ceiling(x,u=10**42):
    return F(-floor(-u*x),u)
def exp_hi(t):
    d=1<<150
    u=-floor(-d/(1+t/(1<<24)))
    for _ in range(24):
        u=(u*u+d-1)//d
    return F(u,d)
def sqrthi(t):
    return F(isqrt(floor(t*10**60))+1,10**30)
def build(a):
    edges=a['cuts']
    assert edges==sorted(set(edges)) and edges[0]==0 and len(a['coef'])+1==len(edges)
    assert all(sum(map(abs,p))<78 for p in a['coef']) and abs(a['tail'])<78
    return edges,[chebyshev_to_power(p,0,1) for p in a['coef']]
def on(data,l,r):
    e,polys=data
    j=bisect_right(e,(l+r)/2)-1
    if j==len(polys):return [F(data_tail[id(data)])]
    a,b=e[j:j+2]
    assert a<=l<r<=b
    c=polys[j]
    u=(l+r-a-b)/(b-a);v=(r-l)/(b-a)
    return [v**i*sum(c[n]*comb(n,i)*u**(n-i) for n in range(i,len(c))) for i in range(len(c))]
A=build(ref);B=build(fit)
data_tail={id(A):ref["tail"],id(B):fit["tail"]}
end=F(60)
edges=sorted({u for u in A[0]+B[0]+[F(x) for x in range(0,61)] if u<=end})
d2=F(0);peak=F(0);bad=F(0)
for l,r in zip(edges,edges[1:]):
    a=on(A,l,r);b=on(B,l,r)
    n=max(len(a),len(b))
    diff=sum(abs(u-v) for u,v in zip(a+[0]*(n-len(a)),b+[0]*(n-len(b))))
    bound=min(F(156),ceiling(diff))
    mass=ceiling(2*(r-l)*F(4,50)*exp_hi(l*l/50))
    d2+=mass*bound**2
    if bound>1:bad+=mass
    peak=max(peak,bound)
d2+=2*F('.4')*exp_hi(F(72))/12*156**2
d=sqrthi(d2)
# Conditional fourth moment estimate with cutoff 10
u=F(10)
tail4=2*F('.4')*exp_hi(F(50))*(u**3+3*u+3/u)
b4=sqrthi(u**4*d2+156**2*tail4)
delta=(1+sqrthi(F(3)))*d+sqrthi(sqrthi(F(3))*b4*d)+b4
print('Upper first RMS vs I',float(d))
print('Upper second RMS vs I',float(delta))
print('Upper vs all optima (v9 Thm 6.2)',float(d+F('.00013')),float(delta+F('.00017')))

assert d<F('1.258e-7') and delta<F('1.458e-5')
assert d+F('1.3e-4')<F('1.302e-4') and delta+F('1.7e-4')<F('1.846e-4')
