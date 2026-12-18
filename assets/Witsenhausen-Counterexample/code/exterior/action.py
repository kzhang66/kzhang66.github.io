"""Outward inequalities for the physical controls using the final localization.
Run from any directory with assertions enabled. No simulation."""
from fractions import Fraction as Q
from contextlib import redirect_stdout
from io import StringIO
from bootstrap import tail, exp, root
from moments import density,it,up
with redirect_stdout(StringIO()):
    from transfer import a,at,slope,fmin,ref
if not __debug__:raise RuntimeError("Enable assertions.")
p=Q('1.02e-9')
b=Q('2.15590')
# Keep the phase displacement term and minimize over V, W.
eta,z=Q('1.34e-15'),Q('.18e-15')
loss=((Q('13.3')*eta+Q('1.04')*z)**2+(5*eta)**2)/Q('.076')
assert Q('1e-7')*p>Q('5e-18')
assert Q('1e-7')*p**2-Q('5e-18')*p-loss>(Q('4.32112013')-2*b)*Q('1e-23')
R=Q('5.1e-13')+root((Q('4.32162')-2*b)*Q('1e-23')/Q('.019'))
assert R<Q('2.79e-12')
def f(x):return up(density(it(x)))*Q('.079788457')
s=[0,0,0]
for i in range(1,7):
    for sign in (-1,1):
        k=(13-sign)//2+sign*i
        t=sign*at(k)
        w=abs(t-a[i])+p*slope(k)+R*root(1/fmin(t+slope(k)*p))
        assert w<Q('.00013')
        assert exp((a[i]+2*w)*w/25)<Q('1.001')
        print(i,sign,'width',float(w),'strip mass',float(w*f(a[i]-w)))
        for j in range(3):s[j]+=f(a[i]-w)*w**(j+1)
        A=abs(at(14+11*(k-1))-at(14+11*k))
        assert A+p*(slope(14+11*(k-1))+slope(14+11*k))<9
        if i==6:
            jj=14+11*(6+5*sign)
            assert sign*at(jj)-p*slope(jj)-Q('.45')>Q('35.54')
print('strip moments',list(map(float,s)))
for j,co in enumerate(ref['coef'][:7]):
    assert 2*sum(k*k*abs(t) for k,t in enumerate(co))<Q('.04')*(a[j+1]-a[j])
    assert sum(map(abs,co))<46
assert a[7]>Q('49.4')
base=R*4+Q('3e-13')+Q('1.42')*p+Q('7e-8')*root(2*tail(Q('40.36'),6))
print('aligned base',float(base))
assert base<Q('1.47e-9')
D=root(Q('2.001'))*base+Q('.04')*root(s[2])
print('aligned',float(D))
A=Q('49.4')
q=tail(A,6)
M=2*q
N=2*25*(A*f(A)+q)
assert M<Q('6e-23') and N<Q('1.6e-19')
assert 4*N+5000*M<Q('1e-18')
assert 2*Q('.04')*(N+76**2*M)+86**2*M<Q('6e-19')
P=4000*D**2+Q('.8')*s[1]+Q('6e-19')+Q('9.82e-26')
print('projection',float(root(P)))
e1=D+10*root(s[0])+Q('2e-9')
e2=root(P)+2400*D+13*root(s[0])+Q('3e-9')
print('executed actions',float(e1),float(e2))
assert s[0]<Q('2.3e-10') and s[1]<Q('3.5e-19') and s[2]<Q('2e-24')
assert D<Q('2.1e-9') and root(P)<Q('1.34e-7')
assert e1<Q('.00016') and e2<Q('.00021')
assert s[0]<Q('1.57e-10') and s[1]<Q('1.63e-19') and s[2]<Q('2.01e-27')
assert e1<Q('.00013') and e2<Q('.00017')
assert 4000*Q('2.1e-9')**2+Q('.8')*Q('1.63e-19')+Q('6e-19') < Q('1.34e-7')**2
assert Q('2.1e-9')+10*root(Q('1.57e-10'))+Q('2e-9') < Q('.00013')
assert Q('1.34e-7')+2400*Q('2.1e-9')+13*root(Q('1.57e-10'))+Q('3e-9')<Q('.00017')
print('Classical action estimates passed.')
widths=list(map(Q,['1.04e-9','1.08e-9','1.27e-9','4.56e-9','2.73e-7','1.19e-4']))
nom=[]
for i,co in enumerate(ref['coef'][:7]):
    r=sum(map(abs,co[1:]))
    nom.append((co[0]-r,co[0]+r))
for sign in (-1,1):
    for i in range(1,7):
        k=(13-sign)//2+sign*i
        t=sign*at(k)
        assert abs(t-a[i])+p*slope(k)+R*root(1/fmin(t+slope(k)*p)) < widths[i-1]
        for j in (i-1,i):
            y=14+11*(6+sign*j)
            r=Q('.45')+slope(y)*p
            l,h=(sign*at(y)-r,sign*at(y)+r) if j<6 else (Q('44.49'),Q('45.20'))
            x0,x1=nom[2*i-1-j]
            assert max(abs(l-x1),abs(h-x0))<10
print('All twelve cuts and both orders of the mismatched signals passed.')

# Section 6.3. Each displacement bound above holds on both sides.
# Reflection gives identical reference heights. For a one-sided trace
# use the common branch interval just outside the displaced switch.
locations = ['3.294624624','9.963610305','16.872317121','24.168841239','31.97209689','40.371663']
loc_errors = ['2e-9','2e-9','2e-9','5e-9','3e-7','.00012']
heights = ['6.3347','6.5099','6.8376','7.2878','7.833','8.45']
ht_errors = ['.0005']*4 + ['.006','.40']
lengths = ['.0001']*4 + ['.01','.2']
last = Q(0)
for i, (loc, dl, ht, dh, ell, w) in enumerate(zip(
        locations, loc_errors, heights, ht_errors, lengths, widths), 1):
    loc, dl, ht, dh, ell = map(Q, (loc, dl, ht, dh, ell))
    assert abs(a[i]-loc)+w < dl
    assert ell+w < Q('.5')
    assert a[i]-w-ell > a[i-1]+(widths[i-2] if i>1 else 0)
    assert a[i]+w+ell < (a[i+1]-widths[i] if i<6 else Q('49.4'))
    # t' < .042 on the interior and < .074 on the first exterior
    # half unit, by the branch estimates in the paper. |iota'| < .04.
    jref = sum((-1)**m*u for m,u in enumerate(ref['coef'][i]))-sum(ref['coef'][i-1])
    err = Q('1.47e-9')*root(1/(ell*fmin(a[i]+w+ell))) + Q('.12')*(w+ell)
    assert abs(jref-ht) + 2*err < dh
    assert last < ht-dh
    last = ht+dh
    print('Jump', i, 'reference height', float(jref), 'radius needed below', float(abs(jref-ht)+2*err))
print('Section 6.3: the six height intervals are disjoint and strictly ordered.')
