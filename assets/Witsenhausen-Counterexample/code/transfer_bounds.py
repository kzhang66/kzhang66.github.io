"""Rational checks for the substitution bounds and the mass on the central branch.
Inputs for comparison with every optimum are the manuscript's benchmark bounds.
"""
from fractions import Fraction as F
from math import isqrt,factorial
from pathlib import Path
import json
from decimal import Decimal

def sqrtup(x):
    m=10**32
    return F(isqrt((x*m*m).numerator//(x*m*m).denominator)+1,m)
def omega(d,r):
    # phi(0)<.399 and exp(-z)<(1+z/m)^(-m).
    m=4096
    phi=F(".399")/(1+F(r*r,2*m))**m
    t2=4*phi/(r**3)
    return (1+r)*d+sqrtup(t2)+sqrtup(d*d+t2)
def run():
    assert __debug__
    d=F('1.258e-7')
    err=F('1.34e-7')
    c=44+2*sqrtup(F(78**2,2)+F(7,4))
    assert err**2+F('9.82e-26')<F('1.8e-14')
    assert (omega(d,8)+err+c*d)**2+F('1.5831e-23')<F('4.34e-10')
    assert omega(F('2.8e-4'),6)**2+F('4.06390e-16')<F('5.07e-6')
    path=Path(__file__).resolve().parent/'reference'/'I94.json'
    I=json.loads(path.read_text(),parse_float=Decimal)
    assert F(I['cuts'][1])>F('3.29') and sum(abs(F(t)) for t in I['coef'][0])<F('.117')
    assert max([abs(F(I['tail']))]+[sum(abs(F(t)) for t in v) for v in I['coef']])<78
    mass=2*F('.3989')*sum((-1)**j*F('.658')**(2*j+1)/((2*j+1)*2**j*factorial(j)) for j in range(4))
    assert mass-(F('1.3e-4')/F('.383'))**2>F('.489')
    assert F('2.36388')>F('.58')*F('4.06390')
    for public,table,gap in [
            ('7.54e-10','8.99e-14','7.539e-10'),
            ('5.79e-11','8.59e-14','5.781e-11')]:
        assert F(public)-F(table)>F(gap)
    print("Classical reference, computed fit, affine table, reallocation and mass bounds verified.")
if __name__=='__main__':
    run()
