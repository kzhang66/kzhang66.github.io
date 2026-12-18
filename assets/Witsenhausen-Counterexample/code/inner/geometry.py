"""Geometry and pair positivity. The coefficient checks are based on bounds.py."""
from phase import *
F=Q
D=src
U=[]
A=[[int(x) for x in line.split()] for line in (D/'extarc.txt').read_text().splitlines()]
M=800*10**18; d=F(329462462351828166,10**17)
assert len(A)==21 and all(len(row)==157 for row in A)
def row(i):return [F(line[i],M) for line in A]
def der(a):
    b=[F(0)]*(len(a)+1)
    for k in range(len(a)-1,0,-1):
        b[k-1]=b[k+1]+2*k*a[k]
    b[0]/=2
    return [z*250 for z in b[:-2]]
def size(a):
    return sum(abs(t)*F('5')**k for k,t in enumerate(a))
def sub(a,b):return [x-y for x,y in zip(a,b)]
def add(a,b):return [x+y for x,y in zip(a,b)]
def val(a):return sum((-1)**j*t for j,t in enumerate(a))
assert row(0)==[-F('49.4')]+[0]*20 and row(13)==[F('49.4')]+[0]*20 and row(7)==[d,F('.004')]+[0]*19
def real(a):return sum(abs(t) for t in a)
for i in range(13):
    a,b=row(i),row(i+1)
    L=sub(b,a);V=[t/2 for t in add(a,b)]
    u=[row(14+11*i+k) for k in range(11)]
    h=[sub(u[0],[0,F(".004")]+[0]*19)]+u[1:]
    e=[sub(u[0],V),sub(u[1],[g/2 for g in L])]+u[2:]
    vals=[2*L[0]-real(L),real(L),sum(map(real,u)),sum(map(real,h)),sum(map(real,e)),2*sum(k*k*real(c) for k,c in enumerate(u))/(2*L[0]-real(L)),sum(F('7.2')**k*real(c) for k,c in enumerate(u) if k),max(size(der(a)),size(der(b))),size(der(L)),sum(size(der(c)) for c in h),sum(size(der(der(c))) for c in h),size(der(der(L)))]
    print(i,*('%.6f'%z for z in vals))
    if i==0 or i==12:print('outer range',float(abs(h[0][0])*2-sum(map(real,h))))
    low,high,uu,hh,ee,sl,ss,v,dL,du,d2u,d2L=vals
    assert low>F('6.58') and high<F('9.04')
    assert uu<F('44.99') and hh<45 and ee<F('4.55') and ss<F('1.7')
    assert v<F('1.34') and dL<F('1.34') and du<F('.39') and d2u<F('.02') and d2L<F('.02')
    assert max(size(der(der(a))),size(der(der(b))))<F('.02')
    if i in (0,12):
        assert abs(h[0][0])*2-sum(map(real,h))>44
        assert (-1 if i==0 else 1)*h[0][0]>0
    assert 2*(real(sub(u[1],[F('.0175')*c for c in L]))+sum(k*k*real(u[k]) for k in range(2,11)))<F('.025')*low
    assert sum(k*k*size(c) for k,c in enumerate(u))<F('.3')
    assert sum(F('7.2')**k*size(c) for k,c in enumerate(u) if k)<F('1.8')
    assert sum(F('7.2')**k*size(der(der0)) for k,der0 in enumerate(u))<F('2')
    assert sum(k*k*F('7.2')**(k-1)*size(c) for k,c in enumerate(u) if k)<F('.5')
    U.append(u[0][0]-u[0][2]+u[0][4])
    assert sum(map(real,u[1:]))<Q('.195')
    if i in (0,12):
        assert 2*abs(u[0][0])-sum(map(real,u))>F('44.01')
        assert U[i]*(-1 if i==0 else 1)>Q('44.72') and abs(U[i])<Q('44.73')
print('coefficient checks passed')
rows,cuts=geom(Q(0))
m=[Q(sum(r[2] for r in rows[50*i:50*i+50]),S) for i in range(13)]
assert min(m)>Q('3e-16')
padding=Q('1e-110')
def up(x):return Q(expa(x),S)+padding
def down(x):return Q(expa(x),S)-padding
a=Q('.66')
Z=list(map(Q,['1.4','1.6','1.8','1.95','2.05','2.15']))
limits=list(map(Q,['.044','.183','.976','3.416','7.808','17.812']))
for z,cap in zip(Z,limits):
    values=[]
    for i in range(13):
        v=Q(0)
        for j in range(13):
            if j==i:continue
            dist=min(Q(14),abs(U[i]-U[j])-Q('.900001'))
            assert dist>Q('5.5')
            v+=(dist+a)*(m[j]*Q('1.0048'))/(m[i]*Q('.9952'))*up(((z+a)**2-(dist-z)**2)/2)
        values.append(v)
    print('z',float(z),'M',float(max(values)))
    assert max(values)<cap
assert Q('5.5')-a-limits[0]>Q('4.6')
assert Q('5.5')-Q('1.4')-a-limits[0]>Q('3.3')
assert Q('5.5')-Q('1.8')-a-limits[2]>0
step=Q(1,5000);r=Q('.33');sep=Q('5.5')
fold=Q(0);far=-Q('1.02')*up(-Q('1.4')*Q('3.3'))/Q('4.6')
for k in range(10750):
    t=k*step;v=t+step
    cap=next(c for z,c in zip(Z,limits) if v<=z)
    p=t**4-(1+2*r*r)*v*v+r**4-3*r*r
    if p<0: fold+=step*p*up(-t*t/2)
    else: fold+=step*p*down(-v*v*(Q(1,2)+a*a/8))/(1+cap/(sep+a))
    l=t/sep
    P=t*t*(1-l)**2-1+(l*(1-l) if t>=Q('.8') else 0)
    if t<Q('1.4'):
        if P<0:far+=step*P*up(Q('3.3')*(v-Q('1.4')))
    elif t<Q('1.8'):
        assert P>0
        far+=step*P
print('same-cell and far half lower',float(fold),float(far))
assert fold>Q('.01') and far>Q('.12')
