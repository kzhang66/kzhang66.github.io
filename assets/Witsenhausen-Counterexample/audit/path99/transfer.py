"""Rational audit of the constants connecting the phase tests to prices.
All comparisons are exact. Read with review.md for the analytic inputs.
"""
from fractions import Fraction as F
from math import factorial

if not __debug__:
    raise RuntimeError("Run without -O")
def series(z,n): return sum(z**j / factorial(j) for j in range(n+1))
def E(z):
    # Lower exponential bound, arguments nonnegative.
    assert z>=0
    return series(F(z)/512,20)**512
def g(k): return F(1,10**k)
def acos_sum(q):
    return sum(F((-1)**j,(2*j+1)*q**(2*j+1)) for j in range(16))
l,h=F('3.14159265'),F('3.14159266')
pi=16*acos_sum(5)-4*acos_sum(239)
assert l<pi-g(18)<pi+g(18)<h and F(20,33*5**33)<g(18)
d=F('3.29462462351828166')
a=F('2.24e-7')
wl,wh=l/d,h/d

def cheb(n,r,half,scale):
    # aliasing estimate for error and phase derivative after interpolation
    m=n+1
    v=4*scale*r**(-m)/(1-1/r)
    return v,v*(m*m+2*m/(r-1)+(r+1)/(r-1)**2)/half

def lebesgue(n,b):
    assert E((b-1)*l/2)>n+1
    return b

def real_mesh():
    q=2*g(76)+6/F('3.5')**96
    assert 13*q < F('4.6e-51')
    for n,jac,sig,refit,minimum,depth in [
        (12,5000,87,F('2e-43'),F('4e-21'),112),
        (13,80,92,F('8e-47'),F('3e-25'),120)]:
        assert n*q*jac*F('2.1')*sig < refit
        assert 80*refit/minimum*10000*depth < 4*g(14)
        # L1 material refitting and endpoint weights bounded by 500 p_g.
        assert 12*4*10**5*2*500*10000*depth*refit < g(26)
        assert n*q*jac*10**10 < 3*g(37)
    assert F('.25')*(F('.15')+F('.002')) < F('.04')
    assert (series(F('4.25')/32,20)+2*F('.14')**21/factorial(21))**32 < 80
    for H,cost,tol in [(132,200000,2*g(25)),(168,200000,g(33)),(208,60000,2*g(43)),(208,2000000,5*g(42))]:
        assert cost/(E(2*l*H*F('.084'))-1)<tol
    assert 10/E((23-F(1,132)-g(15))**2/2-190)<g(30)
    assert 2/E((23-F(1,168)-g(15))**2/2-182)<g(35)
    # Fixed-z integer checks: source truncation and quadrature coefficients.
    assert 18*4*10**9*q < 3*g(41)
    assert 13*2*10**11*q < 2*g(39)
    assert 13*2*10**4*132*3*q < 4*g(44)
    A=F('14.1')
    assert 2*F('.399')/E(A*A/2)*((25*(A+1/A)+760+76**2/A)/25+152**2/A)<g(40)
    assert F(864*37*10**10*2*10**7,2**226)<g(45)
    assert F(864*37*10**10*131**2,2**226)<g(48)

def rounding():
    # n, position-induced relative error, normalized-mean, row and force budgets
    for n,delta,mean,G,C,force in [
      (12,F('4e-22'),F('2.3e-15'),F('1.3e-13'),F('3e-13'),F('1.3e-12')),
      (12,g(18),F('2.4e-15'),F('1.4e-13'),F('3.2e-13'),F('1.5e-12')),
      (13,g(18),F('2.5e-15'),F('1.5e-13'),F('3.5e-13'),F('2.1e-12'))]:
        u=F('5.5e-20')
        # For positive and signed sums charge all products at their absolute values.
        j=(257+8+48*n)*u+delta
        den=j/(1-j)
        dz=4*g(18)
        assert ((2*den*F('23.01')+dz)/(1-den)+2*g(18)) < mean
        m,t,b=F('1.01'),F('.81'),F('46.1')
        j=(257+128+48+20)*u+delta
        assert j/(1-j) < 3*g(17)
        # Account explicitly for changes of the factor z in z e^2 / 2.
        assert (mean+dz)*(m+b*t)+dz*m*b*b/2+3*g(17)*(b*m+b*b*t/2)+g(16)<G
        assert (mean+dz)*2*b*m+3*g(17)*b*b*m+g(16)<C
        assert 2*m*F('1.65')*G+2*(n-1)*F('.08')*F('1.34')*C+g(17)<force

def interpolation():
    e=F('1e-30')
    scale=10**15
    L=lebesgue(110,F('4.1'))
    Lw=lebesgue(240,F('4.6'))
    Ll=lebesgue(70,F(4))
    h0=F('.625')*d/28
    e0,ep=cheb(110,F('2.4'),F('.04375'),scale)
    assert e0<g(25) and ep<g(20)
    assert g(9)+L*F('1.3e-12')+e0+e<F('1.1e-9')
    assert 3*g(9)+L*F('1.3e-12')*110/(F('.6')*h0)+ep+e<F('1.7e-8')
    assert g(9)+L*F('1.5e-12')*110/(F('.6')*F('.04375'))+ep+e<F('2.8e-8')
    assert L*(g(13)+F('2.4e-13'))**2+e0+e<g(24)
    assert F('3.17e-12')**2>g(23)
    assert L*(F('3.17e-12')+g(12))**2+e0+e<g(22)
    assert F('2.24e-13')**2>5*g(26)
    assert L*max(g(12)+3*g(13),F('2.24e-13')+F('1.1e-12'))**2+e0+e < 9*g(24)
    ew,epw=cheb(128,F('1.9'),F('.10'),scale)
    assert ew<g(18) and epw<g(13)
    assert 1/(1-(128*h/480)**2/2)<F('1.55')
    assert F('2.7e-9')+F('1.55')*(F('2.1e-12')+ew+g(18))*128/F('.08')+epw+e<9*g(9)
    e240,_=cheb(240,F('1.9'),F('.1'),scale)
    assert Lw*(2*g(15)+F('1.1e-12'))**2+e240+e<9*g(24)
    el,epl=cheb(70,F(5),F('.004'),scale)
    assert el<2*g(34) and epl<2*g(27)
    assert g(10)+Ll*g(18)*250*70**2+g(16)+epl+g(33)<2*g(10)
    for node,cap,center,goal in [
        (3*g(30),F('1.21e-29'),F('1.766e-30'),F('1.34e-15')),
        (F('1.5e-31'),F('6.2e-31'),F('2.56e-32'),F('.18e-15'))]:
        assert Ll*(node+3*g(33))<cap and cap+el+g(33)<g(28)
        assert center+3*g(33)+F('.00000625')*71*cap+2*el+g(33)<goal**2
    for n,r,lambda_s,peak in [(55,F('2.4'),F('3.6'),F('2.1e-12')),
                            (120,F('1.9'),F('4.1'),F('1.2e-12')),
                            (70,F(5),F(4),F('1.2e-12'))]:
        ls=lebesgue(n,lambda_s)
        lz=lebesgue(24,F('3.1'))
        ds,_=cheb(n,r,F(1),10**5)
        dz,_=cheb(24,F('5.8'),F(1),10**5)
        assert ls*lz*(peak+3*g(13))+ds+ls*dz+e < 5*g(11)

def price():
    E0=F('1.7e-8')
    E1=F('2.8e-8')
    margin=(a-E0*d/2)/wh-2*g(7)
    delta=F('2.602e-16')
    assert margin>5*g(9)
    assert F('1.171273758e-16')-(delta*d)**2/(8*margin)>F('1.17127e-16')
    assert (a*wl-2*g(7)*wh**2)*(1-(wh*F('.070'))**2/2)>E1
    assert g(7)*wl**2*(1-(wh*F('.12'))**2/12)>9*g(8)
    assert (a-E0*d/2)*wl*F('1.5e-9')*F('.9999')>delta
    assert (a-E0*d/2)*wl*F('.0001')*F('.9999')-delta>F('1.8e-11')
    assert F('2.60144631e-16')/(a*wh+E0)>F('1.128e-9')
    assert F('2.60144632e-16')/(a*wl*F('.99999999')-E0)<F('1.324e-9')
    slack=(F('2.1275e-7')-9*g(9))/2-g(7)
    assert slack==F('1.875e-9')
    assert F('4.3211201171397175e-23')+g(48)/(4*slack)<F('4.321120117139718e-23')
    print('j12(s) - J(I) >= 1.17127e-16 + 2e-7 (1 + cos(pi*s/d))')
    print('j13(s) - J(I) >= -4.321120117139718e-23 + 1e-7 (s-d)^2')

if __name__=='__main__':
    for test in (real_mesh,rounding,interpolation,price):
        test()
        print(test.__name__,'OK')
