"""Exact comparisons of archived interval endpoints. No floating subtraction."""
import csv, sys
from pathlib import Path
from decimal import Decimal as D, getcontext
from fractions import Fraction as F
getcontext().prec=65
base=Path(__file__).resolve().parent
def get(name,head,legacy=False):
    v=(base/'log'/f'{name}.txt').read_text().strip().splitlines()[-1].split()
    if legacy:
        assert v[0]==head and v[2:5]==['<=','J','<=']
        w=(D(v[1]),D(v[-1]))
    else:
        assert ' '.join(v[:-2])==head
        w=tuple(D(x)*D('1e-24') for x in v[-2:])
    assert 0<w[0]<=w[1]<1
    return w
def sub(x,y):return x[0]-y[1],x[1]-y[0]
def mean(x):return sum(x)/2
def disp(x):return f"{mean(x):.6e}"
star=D('.166922310095540647682618169'),D('.166922310095540647682618269')
B=[D(v) for v in '.052171616292540 .165773848003581 .302048087644412 .459664987267040 .617914879223012'.split()]
def scalar_tests():
    # Apply v9 S19.2 using logarithm upper bounds (finite exponential sums).
    from math import factorial
    for k,d,l,g,dr in [('.4','2.7e-6','15.03','7.54e-10','1e-10'),
                       ('.5','7.5e-7','16.31','5.79e-11','1e-11')]:
        k,d,l,g,dr=map(F,(k,d,l,g,dr))
        assert sum(l**j/factorial(j) for j in range(120))>9/d
        u=(g/(d*d)-k*k-23-2*l)/4
        assert u>0 and u*u>8*l
        assert (1-dr/k)*g/F('1.62')>dr/k*F('.81')+2*(k+dr)*dr
        assert F('.65')+g<F('.81')**2
def run():
    scalar_tests()
    rows=[]
    for j in range(1,6):
        def add(label,x):rows.append([j,label,*[format(v,'f') for v in x]])
        C,H=[get(f'fit-{j}-{c}',f'{j} {c}') for c in [1,0]]
        A=C if j<=3 else H
        S=get(f'S-{j}-360',f'{j} S 360')
        U=get(f'U-{j}-360',f'{j} U 360')
        p={n:get(f'P-{j}-{n}',f'{j} P {n}') for n in [90,180,360,720]}
        P=p[360]
        a=get(f'submitted-{j}',str(j),True)
        b=get(f'other-{j}',str(j),True)
        assert a[0]<=S[0]<=S[1]<=a[1] and S[1]<b[0]
        diff=sub(C,H)
        assert diff[1]<0 if j<=3 else diff[0]>0
        for name,val in [('fit_center',C),('fit_jump',H),('fit_center_minus_jump',diff),('table_selected',S),('table_other',b),('table_selected_minus_other',sub(S,b)),('table_before_rounding',U)]:add(name,val)
        stages=[sub(P,A),sub(U,P),sub(S,U)]
        assert all(v[0]>0 for v in stages)
        for name,val in zip(['P360_minus_fit','U360_minus_P360','S360_minus_U360','S360_minus_fit'],stages+[sub(S,A)],strict=True):add(name,val)
        print(j,disp(diff),disp(sub(S,b)),*map(disp,stages),'total',disp(sub(S,A)))
        last=None
        for n in p:
            e=sub(p[n],A)
            assert e[0]>0
            add(f'P{n}',p[n]);add(f'P{n}_minus_fit',e)
            if last is not None:
                q=last[0]/e[1],last[1]/e[0]
                add(f'ratio_{n//2}_{n}',(q[0].quantize(D('1e-10'),rounding='ROUND_FLOOR'),q[1].quantize(D('1e-10'),rounding='ROUND_CEILING')))
                print(f'{mean(q):.5f}',end=' ')
            last=e
        print()
        if j in [2,4]:
            E=get(f'extra-{j}',f'{j} extra')
            assert E[1]<S[0]
            add('extra',E);add('original_minus_extra',sub(S,E))
            print('extra',*E,'saving',*sub(S,E))
        if j==2:
            for k,x in [('fit',A),('original',S),('extra',E)]:
                e=sub(x,star)
                add(k+'_minus_optimum',e)
                print(k,'minus optimum',*e)
                assert e[0]>0
            assert (sub(S,E)[0]/sub(S,star)[1])>D('.58')
        else:
            for k,x in [('fit',A),('original',S)]:add(k+'_minus_optimum',(D(0),x[1]-B[j-1]))
    return rows
if __name__=='__main__':
    data=run()
    if len(sys.argv)>1:
        with open(sys.argv[1],'w',newline='') as f:
            out=csv.writer(f,lineterminator='\n')
            out.writerow(['k_times_10','quantity','lower','upper']);out.writerows(data)
