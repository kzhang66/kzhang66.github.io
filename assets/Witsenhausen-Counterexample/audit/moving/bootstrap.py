"""Application of the local quadratic estimate, conditional on the C100
phase and fill inequalities and, in the last line, the C101 tail estimate.
Use audit.py and local_matrix.py first. All comparisons are rational.
"""
from fractions import Fraction as F
from audit import E,loexp,norm_lo,norm_hi,cheb,C,a

def upper_f(x):
    return norm_hi/5*E(-x*x/50)
def lower_f(x):
    return norm_lo/5*loexp(-x*x/50)

def fill(z,D):
    h=(F('49.4')-z)*z/25
    return F('.08')*D*upper_f(z)*(25/z)**2*(1-(1+h)*loexp(-h))

def budget():
    c=a.read(C/'ext'/'extarc.txt',13)
    radius=F('1.34')*F('.00026')
    for i in (1,12):
        x=abs(cheb(c[i],F(0)))
        assert F('40.371')<x-radius and x+radius<F('40.373')
    for i in (2,11):
        x=abs(cheb(c[i],F(0)))
        assert F('31.971')<x-radius and x+radius<F('31.974')
    f6=lower_f(F('40.373'))
    f5=lower_f(F('31.974'))
    # Mills on either ray, even if the endpoint is displaced inward.
    r6=F('40.371')-F('.00829')
    r5=F('31.971')-F('.000023')
    assert 25/r6*upper_f(r6)<F('.80')**2*f6
    assert 25/r5*upper_f(r5)<F('.90')**2*f5
    for z,D,phase,vin,term5,term6,profile5,profile6 in [
        ('47','13.6','1.745e-7','2.353e-10','.000023','.00829','4.58e-10','4.57e-10'),
        ('48.5','11.2','3.419e-8','4.610e-11','.0000045','.001624','8.98e-11','8.95e-11'),
        ('0','0','2.09e-8','2.82e-11','.0000028','.000992','5.48e-11','5.47e-11'),
        ('0','1','1.05e-9','1.42e-12','1.39e-7','.00005','2.76e-12','2.75e-12')]:
        z,D,phase,vin,term5,term6,profile5,profile6=map(F,(z,D,phase,vin,term5,term6,profile5,profile6))
        rem=F('4.324e-23')+F('3.10e-25')
        if z:
            rem+=2*fill(z,D)
        elif D:
            # Same quadratic terms as in the first three lines, stronger
            # residual inputs from the third line. A separate exterior
            # proof is needed before using this last line.
            H=F('5.6')**2/F('.012')+1/F('.005')
            err=H*F('1.34e-15')**2+(F('2.3')*H*F('5e-11')**2+F('1.5')*F('.18e-15'))**2/F('.008')
            rem=F('4.32113e-23')+err-2*F('2.15534e-23')
        assert rem<F('1e-7')*phase**2
        assert rem<F('.055')*vin**2
        assert rem<F('.055')*f5*term5**2
        assert rem<F('.080')*f6*term6**2
        # Weighted Cauchy inequality for W+q_i sqrt(m_i), using the
        # per-ray bounds in audit.py. These are actual-cell L² errors.
        assert rem*(1/F('.015')+(F('.90')*F('.38463'))**2/F('.055'))<profile5**2
        assert rem*(1/F('.015')+(F('.80')*F('.39273'))**2/F('.055'))<profile6**2
        print('fill at',float(z) if z else ('none + exterior' if D else 'none'),': budget',float(rem),
              '|s-d|, V, |v5|, |v6|, RMS5, RMS6 <', *map(float,[phase,vin,term5,term6,profile5,profile6]))

if __name__=='__main__': budget()
