"""Verify the scalar transfer from the final profile of Appendix E.15 to Appendices E.16 and E.17."""
from pathlib import Path
from fractions import Fraction as Q
from contextlib import redirect_stdout
from io import StringIO
import sys
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here.parent.parent/'code/exterior'))
from moments import it,poly,lo,up,data,D,density
from bootstrap import tail,root,exp
with redirect_stdout(StringIO()):from transfer import at,slope,phase
if not __debug__:raise RuntimeError('Assertions required')
# Interior branches. Measurements refer to the actual assignments.
def span(a,b):return it(a)[0],it(b)[1]
E=Q('3.65e-10')
for i in range(6):
    a=data['cuts'][i]
    L,R=a+Q('.01'),a+Q('.03')
    assert Q('.07978845')*lo(density(it(R)))>Q('9e-11')
    assert E**2<Q('.001')**2*Q('.02')*Q('9e-11')
    for s in (-1,1):
        idx=14+11*(6+s*i)
        A=s*at(idx)
        d=slope(idx)*phase+Q('1.2e-7')
        x=poly(i)(span(L,R))
        left=lo(x)-A-d-Q('.001')
        right=up(x)-A+d+Q('.001')
        assert left-Q('.042')*(Q('.04') if i else Q('3.33'))>-Q('.45')
        assert right+Q('.042')*(Q('8.41') if i else Q('3.30'))<Q('.45')
        print(i,s,float(left),float(right))
assert Q('.042')*Q('8.41')<Q('.42')
assert Q('28.043')+Q('.001')+Q('.042')*Q('.073')<Q('28.05')
assert Q('35.89')+Q('.001')+Q('.042')*Q('8.38')<Q('36.5')
assert E**2<Q('.0009')**2*Q('.01')*Q('9e-11')
assert E+Q('1.2e-7')*root(Q('8.07e-11'))<Q('6e-10')
# Bounds for the alternative moment proof. The suffix on this packet ends
# at the proposed exit and is still in the original signal band.
eps6=root(Q('1.70e-10')**2+Q('.71')**2*tail(Q('48.5'),6))/Q(1)
eps6=eps6*root(1/Q('3.378e-16'))+Q('1.2e-7')
assert Q('44.608578')-eps6>Q('44.598') and Q('44.608731')+eps6<Q('44.621')
assert (Q('.01704')+eps6)**2<Q('.0008')
eps5=Q('.00007')
assert eps5**2*Q('8.05e-11')>Q('6e-10')**2
assert Q('35.899735')-eps5>Q('35.89845') and Q('35.899771')+eps5<Q('35.90105')
assert (Q('.02182')+eps5)**2<Q('.00055')
assert (Q('.02182')+Q('.00105'))**2<Q('.00055')
assert Q('35.899771')-Q('35.90105')<Q('-.0012')
assert eps5*root(Q(28))+8*exp(Q('9.6'))*eps5**2<Q('.001')
assert Q(1)+Q('.00055')*(exp(Q(8))-9)/Q('.25')**2<28
print('Terminal RMS bound',float(eps6))
print('Transfer passed.')
