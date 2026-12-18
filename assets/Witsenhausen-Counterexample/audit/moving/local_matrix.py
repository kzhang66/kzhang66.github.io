"""Rational local Schur-complement check, using the exported C100 rows."""
from fractions import Fraction as F
from audit import records, check_family, E, rat

def matrix():
    data=(records/'local_0.txt').read_text().splitlines()[24:35]
    a=[[rat(x) for x in row.split()] for row in data]
    def entry(i,j):
        u,r,l=a[i][1+3*j:4+3*j]
        v,s,m=a[j][1+3*i:4+3*i]
        z=(u+v)/2
        if i!=j: z=-abs(z)
        return z-(r+s)/2-max(l,m)/F('.020')-F('1e-8')
    B=[[F('.995')*entry(i,j) for j in range(11)] for i in range(11)]
    for j in range(11):
        B[j][j]-=F('.085' if j in (0,10) else '.060')
    assert B==[list(r) for r in zip(*B)]
    # Exact Schur complements of a rational symmetric matrix.
    pivots=[]
    while B:
        pivot=B[0][0]
        assert pivot>0
        pivots.append(pivot)
        B=[[B[i][j]-B[i][0]*B[0][j]/pivot for j in range(1,len(B))]
            for i in range(1,len(B))]
    print('local LDL pivots, rounded down to 6 decimals', [float(x*10**6//1)/10**6 for x in pivots])
    x=F('1.34')*F('.002')
    assert E((41+x)*x/25)*(1+F('1e-8'))<1/F('.995')
    assert (E(F('.738'))-1)/F('.738')<F('1.50')
    assert 41*F('.45')/25==F('.738')
    print('gives .060 V_in^2 + .085 V_out^2 + .020 W^2 before linear residuals')

def small_box():
    # beta from C100 extrapolate, eta and zeta from C100 ext.
    beta=F('5e-11')
    for eta,zeta,cv,cw,cy,limit in [
        ('1e-14','1e-14','.003','.005','.002','3.10e-25'),
        ('1.34e-15','.18e-15','.037','.001','.004','2.19e-27'),
        ('1.34e-15','.18e-15','.055','.020','.005','3.52e-28')]:
        eta,zeta,cv,cw,cy,limit=map(F,(eta,zeta,cv,cw,cy,limit))
        # Use only the original 2.8V bound for the total lift.
        L=F('5.6')**2/(4*cv)+1/cw
        debit=L*eta**2+(F('2.3')*L*beta**2+F('1.50')*zeta)**2/(4*cy)
        assert debit<limit
        print('debit =',float(debit),'remaining V_in², V_out², W²',*(float(v) for v in (F('.060')-cv-cy,F('.085')-cv-cy,F('.020')-cw)))
    # Here the upper comparison has no fill. All source cells through
    # 49.4 must already be on their intended branches.
    rhs=F('4.324e-23')+F('3.10e-25')
    fmin=F('.07978845')/E(F('40.373')**2/50)
    assert fmin>F('5.54e-16')
    assert rhs<F('1e-7')*F('2.09e-8')**2
    assert rhs<F('.080')*fmin*F('.000992')**2
    assert rhs<F('.055')*F('2.82e-11')**2
    assert rhs<F('.015')*F('5.40e-11')**2
    assert F('4.32113e-23')+F('2.19e-27')<F('4.32135e-23')
    assert F('4.32113e-23')+F('3.52e-28')<F('4.321166e-23')
    assert F('4.321166e-23')-2*F('2.15534e-23')<F('1.04861e-25')
    print('conditional no-fill bounds |s-d|<2.09e-8, |v6|<.000992, V<2.82e-11, W<5.40e-11')
if __name__=='__main__':
    check_family('local',1)
    matrix()
    small_box()
