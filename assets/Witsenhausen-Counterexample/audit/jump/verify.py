"""Run python3 -B verify.py [path_to_C100]. Uses exact rational and outward integer arithmetic."""
from fractions import Fraction as F
import sys
sys.dont_write_bytecode=True
from geometric import D,check
import suffix_integer as s
if not __debug__:raise RuntimeError("Keep assertions enabled")
check()
def r(x):return F(str(x))
def expn(x,upper):
    y=r(x)*s.S
    assert y.denominator==1
    return F(s.exp_bounds(int(y))[int(upper)],s.S)
def phi(x,upper=True):
    return r('.398942281' if upper else '.39894228')*expn(-r(x)**2/2,upper)
def f(x,upper=True):return phi(r(x)/5,upper)/5
def P(x):return phi(x)/r(x)
def Q(x):return P(r(x)/5)
def q(x):
    z=r(x)/5
    return phi(z,False)*(1-1/z**2)/z
def assert_below(x,t):
    assert x<r(t),(float(x),t)
def ratio(L,a,b,c):
    assert_below(L,r(a)*f(c,False)*r(b)**2)
K=r('.04')
def atan_part(n):
    return sum(F((-1)**j,(2*j+1)*n**(2*j+1)) for j in range(16))
p=16*atan_part(5)-4*atan_part(239)
assert F(20,33*5**33)<r('1e-18')
assert r('3.141592653589')<p-r('1e-18')<p+r('1e-18')<r('3.141592653590')
assert 2*r('3.141592653590')*r('.39894228')**2 < 1 < 2*r('3.141592653589')*r('.398942281')**2
# Original and second 12-cell comparisons.
assert D+r('.060')>r(3.348)
assert r('.04164')*r('10.06')<r('.42')
assert r('.042')*r('8.35')<r('.42')
assert r('7.3')-r('4.57')>r('32.47')+r('4.57')-r('34.5')
assert K*(r('9.1')-3)**2+r('.283')<2
assert r('.76')**2/2>r('.283')
assert r('6.78')-r('.42')+r('6.80')>r('12.5')
assert 2*r('44.74')<91
def debit12(b,p,z):
    A,T=r('6.8'),r('2.02')
    assert K*r(8.04)**2+r(11.76)**2*P(T)+91**2*P(A)<r(6.2)
    return 2*Q(z)+r(6.2)*Q(b)+A*A*P(A-T)*Q(p)+r(12.5)**2*P(r(12.5)-T)
L=debit12(31.89,23.65,31.22)+debit12(36.08,27.55,34.50)+r('6e-20')
print('12, first budget',float(L))
assert_below(L,'1.064e-9')
t=r('.12')*r('.953')
assert L<r('2e-7')*(t*t/2-t**4/24)
assert r('7.85')-r('.042')*(r('8.35')+25/r('31.46'))>r('7.35')
assert r('.08')*(r('8.37')+r('.042')*r('.43'))<r('.70')
l=r('31.46')
assert K*(44-l-r('1.9'))**2+r('.283')<5
L=r('.35')*r('.43')**2*f(l)+r('.00168')*2*(25/l)**2*Q(l)+5*Q(l+r('4.2'))+debit12(40.18,31.37,34.5)+r('6e-20')
print('12, second budget',float(L))
assert_below(L,'3.8e-11')
assert L<r('2.125e-11')
assert L<r('9e-8')*r('.021')**2
ratio(L,.017,.070,24.32)
ratio(L,.017,.004,17.1)
# Transfer to the wide thirteen-cell family.
assert r('31.94')-r('.30302')>r('31.59') and 32+r('.30302')<r('32.36')
assert r('3.78')-r('3.47')+r('.042')*25/20+r('.071')+r('.001')<r('.57')
assert r('3.77')-r('3.73')+r('.042')*r('8.35')+r('.071')+r('.001')<r('.57')
assert r('31.59')+r('3.819')-r('.42')>r('34.90')
assert r('32.36')+r('4.045')+r('.42')<r('36.93')
assert r('44.68')-r('36.93')>r('7.7') and r('44.77')-r('34.9')<r('10.24')
assert K*(r('40.40')-r('34.90'))**2+r('.283')<r('1.60')
g,t=r('7.7'),r('2.3')
assert K*r('4.72')**2+11**2*P(t)+92**2*P(g)<r('2.5')
L=2*(r('1.60')*Q(39.65)+r('2.5')*Q(40.34)+g*g*P(g-t)*Q(31.59)+14**2*P(14-t))+r('2e-19')
print('13, wide budget',float(L))
assert_below(L,'5.928e-15')
assert L<r('1e-7')*r('.00026')**2
ratio(L,.017,.0615,32)
ratio(L,.017,.00075,24.25)
V,W=r('6.14e-7'),r('9.6e-7')
assert L<r('.017')*V**2 and L<r('.007')*W**2
assert r('31.90')<r('31.9721')-r('.00038')-r('.0615')
assert r('32.04')>r('31.9721')+r('.00038')+r('.0615')
assert r('24.167')<r('24.16884124')-r('.0004')-r('.00075')
assert r('24.17')>r('24.16884124')+r('.0004')+r('.00075')
# Sixth switch. The two integrals were enclosed by suffix_integer on import.
assert (W+r('2.8')*V)**2<(q(24.17)-Q(31.9))*r('.0035')**2
mu=r('27.7964')+r('1.39')*r('.00026')+r('.045')*(r('.001')+25/r('24.167'))+r('.0035')+r('8.153')
assert mu<r('35.99986')
assert r('4.029')/r('.958')+r('5.75')<10
assert (r('.042')*25/r('31.9'))**2<r('.0012')
assert q(24.17)/Q(31.9)-1>7000
assert 1-r('.0102')/2>r('.9948')
assert r('.42')*r('.0012')/2/(1-r('.0012')/2)<r('.0004')
T=r('40.81')
for m,lb in [(r('32.04'),r('.742')),(T,r('.593'))]:
    a=5/m
    assert (1+a*a-2*a**4)*(1-a*a+3*a**4-15*a**6+105*a**8)<1
    assert 5*a*(1-2*a*a)>lb
assert 25*f(T)/(q(32.04)-Q(T))<r('.001')
assert (25/r('31.90'))**2<r('.62') and (25/T)**2<r('.38')
assert K*r('4.81')**2+r('.0618')-r('.00168')*((r('8.91')-r('.739'))**2+r('.62'))>r('.8738')
assert r('.9347')**2<r('.8738') and (r('.9347')-5/T)**2>r('.659')
rho=Q(T)/(q(32.04)-Q(T))
assert r('.42')*(r('.0012')/2*(1+rho)+rho)/(1-r('.42')**2/2)<r('.0004')
assert (r('8.87')+r('.42'))**2*(P(8)+P(8.87))<r('1e-11')
assert r('8.87')+r('7.99')-r('.042')*(r('32.04')-r('24.167'))>r('16.4')
assert 2*f(1,False)-r('.167')/(K*49)>r('.01')
assert 160**2+4*160/r('6.5')+8/r('6.5')**2<220**2
assert r('16.4')**2*P(9.9)/q(T)+220**2*P(6.5)<r('.00004')
assert r('31.90')+r('3.819')+r('8.87')>T+25/T
assert K*((36+r('8.87')-T-r('.59'))**2+r('.38'))+r('.1584')<r('.656')
print('Sixth switch contradiction. Old cost > .659, trial cost < .656.')
# Remaining two applications to the local family.
assert 2*r('1.34')*r('.00026')<r('.0007')
assert 2*r('1.39')*r('.00026')<r('.001')
assert r('40.37166312')+r('1.34')*r('.00026')-r('39.93')<r('.45')
assert r('40.81')-r('40.37166310')+r('1.34')*r('.00026')<r('.45')
assert r('.042')*(r('40.81')-r('31.90'))<r('.42')
def charge(z,D):
    h=(r('49.4')-z)*z/25
    return r('.08')*D*f(z)*(25/z)**2*(1-(1+h)*expn(-h,False))
for z,d,u0,lim,phase,vm,vi,w,e,cl,pt in [
    (47,13.6,43.18,'3.06e-21','1.76e-7',.00965,.000042,'6.63e-10','8.7e-10',40.36,.10),
    (48.5,11.2,44.4,'1.18e-22','3.45e-8',.00189,.0000082,'1.30e-10','1.70e-10',40.369,.03)]:
    z,d,u0,lim,phase,vm,vi,w,e,cl,pt=map(r,(z,d,u0,lim,phase,vm,vi,w,e,cl,pt))
    Rmax=r('.22')+K*(z-u0)
    b=r('49.4')-u0
    assert d>b and (d-b)**2>b**2+Rmax/K
    L=2*charge(z,d)+r('4.394e-23')
    assert L<(r('3.044e-21') if z==47 else r('1.173e-22'))
    assert L<lim and L<r('1e-7')*phase**2 and L<r('.007')*w**2
    ratio(L,.060,vm,40.373)
    ratio(L,.017,vi,31.974)
    assert cl<r('40.37166310')-r('1.34')*phase-vm
    assert r('40.37166312')+r('1.34')*phase+vm<r('40.382')
    assert (r('1.10')*vm)**2*Q(cl)<(e-w)**2
    assert e*e<pt*pt*(q(40.382)-Q(40.88))
    lowu=r('44.5916')-r('1.39')*phase-r('.045')*vm-pt-r('.074')/2
    assert lowu>(r('44.45') if z==47 else r('44.49'))
    print('Local at',float(z),'budget',float(L),'lower trace',float(lowu))
assert r('44.5918')+r('1.39')*phase+r('.045')*(r('.5')+vm)+pt<r('44.66')
assert L<r('.017')*r('8.35e-11')**2
assert w+r('2.8')*r('8.35e-11')<r('3.65e-10')
print('All original transfer thresholds passed.')
# A direct improvement that keeps a lower bound on the full optimizer's cost
# omitted beyond B0. All quantities m1 and q0 below use units of 1e-23.
B0=r('49.4')
z=r('48.5')
gap=B0-z
cap=z-r('44.40')
m1,q0,k=r('4.09'),r('2.54'),r('1.407')
assert charge(z,1)/r('.08')<m1*r('1e-23')
assert q(B0)>q0*r('1e-23')
assert gap+25/B0<k
assert k+m1/q0<cap<k+2*m1/q0
peak=4*m1*cap-q0*(cap-k)**2
assert 4*m1*gap<peak
improved=(r('4.394')+2*K*peak)*r('1e-23')
assert improved<r('8.29e-23')
print('Retaining the omitted-cost lower bound gives',float(improved))
