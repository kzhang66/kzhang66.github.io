"""Independent checks of the notation and selected identities. No numerical optimization."""
import re, math
from fractions import Fraction as F
from pathlib import Path
from collections import Counter
from itertools import product
root=Path(__file__).resolve().parents[1]
src=(root/'main.tex' if (root/'main.tex').exists() else next(root.glob('Witsenhausen_A_Solution_v*.tex'))).read_text()
s=src.split(r'\begin{document}',1)[1]
assert not re.search(r'\\E(?![_a-zA-Z])|\\mathbb\s*\{?E\b|\\operatorname\{E\}',s)
for tok in (r'\E_X[\ph(y-s(X))]',r'\E_X[s(X)\ph(y-s(X))]',r'\E_Z[(v-h(v+Z))^2]',r'\E_X[G_{h_s}(X,s(X))]',r'\E_{X\mid X>r}[(V_r-c)E_{V_r}(z)]\le0',r'\E_{\pi_y}[(v_3-v_1)(v_3-v_2)]'):
    assert tok in s,tok
print('Indexed expectations',s.count(r'\E_'))
labels=Counter(re.findall(r'\\label\{([^{}]+)\}',s))
labels.update(re.findall(r"\\diagramcaption\{([^{}]+)\}",s))
assert max(labels.values())==1
refs=set(re.findall(r'\\(?:eqref|ref|pageref)\{([^{}]+)\}',s))
assert not refs-set(labels),refs-set(labels)
print('Distinct labels and referenced targets',len(labels),len(refs))
# Work with a discontinuous signal that induces an asymmetric three-point prior.
g=lambda x:math.exp(-x*x/2)/math.sqrt(2*math.pi)
def posterior(y):
    w=[(a,p*g(y-a)) for a,p in ((-3,.18),(.12,.59),(2.8,.23))]
    density=sum(p for _,p in w)
    h=sum(a*p for a,p in w)/density
    var,mu3=[sum(p*(a-h)**j for a,p in w)/density for j in (2,3)]
    test=y/3-.1
    assert abs(sum(p*((a-test)**2-(a-h)**2) for a,p in w)-density*(h-test)**2)<4e-14
    return math.log(density),h,var,mu3
for i in range(-95,96):
    y=i/10
    _,h,v,m3=posterior(y)
    t=.0001
    for j,want in enumerate([h-y,v,m3]):
        calc=sum(c*posterior(y+n*t)[j] for n,c in [(-2,1),(-1,-8),(1,8),(2,-1)])/(12*t)
        assert abs(calc-want)<3e-9,(i,j,calc,want)
print('Score, posterior derivatives and projection at 191 observations passed')
# Verify rational coefficients for the exchange, the envelope bound and the spline residual.
for x,y,v,w in product(range(-2,3),repeat=4):
    assert (x-w)**2+(y-v)**2-(x-v)**2-(y-w)**2==2*(x-y)*(v-w)
assert (F(1,80)-2*F(1,12)**2+F(1,12)**2)/4==F(1,720)
assert 2*F(1998,10000)**2+2-4*(1-F(49,100))>0
assert F(615,1000)*F(274,1000)>F(167754,10**6)
for q in range(1,51):
    eta=F(1,2**(q+3))
    assert 3*eta+eta/2+eta/2<=F(1,2**q)
for a in ((1-math.sqrt(.84))/2,(1+math.sqrt(.84))/2):
    assert abs(25*a*a/(1+25*a*a)-a)<1e-15
    assert abs(.04/(.04+(1-a)**2)-a)<1e-15
    assert abs((1-a)**2+a-.96)<1e-15
# The paired-label identity in Appendix E.18, checked as a polynomial on an exact rational grid.
# r=(log w)' and r'= -1-Var. Compare coefficients for arbitrary posterior means and variances.
for x,y,m,var in product([F(-3,2),F(-1,7),F(1,5),F(7,3)],repeat=4):
    # theta_i = y_observation - signal_i, m = y_observation - posterior mean
    a,b=x*y,x+y
    p=a*a+a-x*x-y*y
    r=m-b
    lhs=2*(1+x*(m-x))*(1+y*(m-y))-p-a*(var+(x-m)*(y-m))
    rhs=(2+2*a+b*b)+(2+a)*b*r+a*(r*r-1-var)
    assert lhs==rhs,(x,y,m,var,lhs,rhs)
print('Exchange, projection coefficient, jump comparison, search width, affine and kernel checks passed')
