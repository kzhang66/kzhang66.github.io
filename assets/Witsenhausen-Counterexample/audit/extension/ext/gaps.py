"""Sufficient conditions for convexity at the moved cuts. Includes the terminal jump and curvature bounds."""
from fractions import Fraction as F
from pathlib import Path
import numpy as np
D=Path(__file__).resolve().parent
A=[[F(int(x),8*10**20) for x in r.split()] for r in (D.parent/'phase/arc.txt').read_text().splitlines()]
cols=list(zip(*A))
rho=F('1.35')
d=F('3.29462462351828166')
assert 2*F('3.356')/d-1 < (rho+1/rho)/2
def sz(a):return sum(abs(b)*rho**j for j,b in enumerate(a))
def atreal(a):return sum(abs(b)*(rho**j+rho**(-j))/2 for j,b in enumerate(a))
def derivative(a):
    b=[F(0)]*(len(a)+1)
    for j in range(len(a)-1,0,-1):
        b[j-1]=b[j+1]+2*j*a[j]
    b[0]/=2
    return [2*x/d for x in b[:-2]]
assert max(sz(derivative(row)) for row in cols[:13])<F('1.34')
def radial(i):
    t=[F(1),F('1.145')]
    for k in range(2,11):t.append(2*t[1]*t[-1]-t[-2])
    if i in (0,11):t=[F(1)]*11
    U=cols[13+i*11:24+i*11]
    v=derivative(U[0]);v[0]-=1
    assert sz(v)<F('.39')
    return sum(t[j]*atreal(U[j]) for j in range(1,11))
assert radial(0)<F('.196') and max(radial(i) for i in range(1,12))<F('.155')
print('profile radius',np.array([float(radial(i)) for i in range(12)]))

def exp0(x):
    assert np.max(abs(x))<215
    v=x/2048
    r=1.
    for j in range(16,0,-1):r=1+v*r/j
    for j in range(11):r*=r
    return r
def phi(x):return .398942280402*exp0(-.5*x*x)
N=500000
ss=10000
temp=np.r_[np.cumsum(exp0(-((np.arange(N)+.5)/ss)**2/50)[::-1])[::-1],0.]
def mass(l,h):
    assert np.max(abs(l))<=N and np.max(abs(h))<=N and min((h-l).ravel())>3*ss
    return np.where(l>=0,temp[abs(l)]-temp[abs(h)],np.where(h<=0,temp[abs(h)]-temp[abs(l)],2*temp[0]-temp[abs(l)]-temp[abs(h)]))
def boxes(x,r):
    a=np.floor((x-r)*ss).astype(int)
    b=np.ceil((x+r)*ss).astype(int)
    return mass(b[...,:-1],a[...,1:])*(1-1e-6),mass(a[...,:-1],b[...,1:])*(1+1e-6)
def folded(g,lo,hi,diam,case=None):
    # Polynomials P0, the paired tests via conditional likelihood sums.
    x=np.c_[np.zeros(len(g)),np.cumsum(g,axis=1)]
    h=np.abs(x[:,:,None]-x[:,None,:])
    mask=np.eye(g.shape[1]+1,dtype=bool)[None,:,:]
    if case==1:h[:,0,1]=h[:,-1,-2]=7.8
    u=np.where(mask,18,np.minimum(h,18))
    ratio=hi[:,None,:]/lo[:,:,None]
    if case==2:
        ratio[:,0,1]=np.minimum(ratio[:,0,1],280100)
        ratio[:,-1,-2]=np.minimum(ratio[:,-1,-2],280100)
    print('min gap',g.min(axis=0))
    assert np.min(g)>5.39
    ends=np.array([1.4,1.65,1.70,1.75,1.80,1.85,1.90,1.95,2.,2.10,2.20,2.3])
    cum=[]
    for z in ends:
        W=diam[:,None]
        v=np.where(mask,0.,ratio*exp0(.5*((z+W)**2-(u-z)**2)))
        hv=(diam+((u+W)*v).sum(axis=2)).max()
        print(z,'height',hv,'posterior odds',v.sum(axis=2).max())
        if z==1.4:assert hv<.84
        if z==1.65:assert hv<3.10
        cum.append(v.sum(axis=2).max(axis=0)*(1+1e-6))
    left=np.arange(11500)*.0002
    right=(np.arange(11500)+1)*.0002
    O=np.array(cum)[np.searchsorted(np.rint(ends*5000).astype(int),np.arange(11500)+1)]
    l=left[:,None];r=right[:,None]
    a=diam**2/4
    p=l**4-(1+2*a)*r**2+a*a-3*a
    paired=.0002*np.sum(np.minimum(0,p)*exp0(-.5*l*l)+np.maximum(0,p)*exp0(-r*r*(.5+diam**2/8))/(1+O),axis=0)
    print('paired',paired)
    assert np.min(paired)>.10
    l=left;r=right
    p=l**2*(1-l/5.39)**2-1+(l/5.39)*(1-l/5.39)*(np.arange(len(l))>=4000)
    assert min(p[7000:])>0
    far=.0002*(np.sum(np.minimum(0,p[:7000])*exp0(3.10*(r[:7000]-1.4)))+np.sum(p[7000:8250]))-1.02*exp0(-3.10*1.4)/4
    print('distant',far)
    assert far>.01
def twelve():
    k=512
    mid=3.356*(np.arange(k)+.5)/k
    v=np.polynomial.chebyshev.chebval(2*mid/float(d)-1,np.array(A,dtype=float)).T
    c=v[:,:13];u=v[:,13::11]
    assert np.min(np.diff(c[:,1:-1],axis=1))>6.1
    assert 2*.43/6.09<.145
    r=.0045+np.array([0,0,.43,.31,.23,.16,0,.16,.23,.31,.43,0,0])
    lo,hi=boxes(c,r)
    gaps=np.diff(u,axis=1)-.0027-1.14
    for j,b,i in [(0,2,0),(10,10,11)]:
        cc=abs(c[:,b])
        rm=cc-r[b];rp=cc+r[b]
        assert min(rm)>23.5 and max(rp)<34.5
        gaps[:,j]=np.minimum(np.minimum(abs(u[:,i])-.0046-rp-4.15-.42,7.35),np.diff(u,axis=1)[:,j]-.0027-.96)
        gaps[:,b-1]=np.minimum(6.78,np.diff(u,axis=1)[:,b-1]-.0027-.96)
        w=abs(u[:,(1 if b==2 else 10)])-cc
        print('outer U−c range',min(w)-.0091,max(w)+.0091)
        assert min(w)-.0091>3.738 and max(w)+.0091<4.046
    folded(gaps,lo,hi,np.full(12,.42))
if __name__=='__main__':
    twelve()


def pos(x):return np.maximum(x,0.)
def trace_bounds():
    z=np.arange(1,500)[None,:]*.01
    for b,G in [(40000,7.4),(280000,7.80)]:
        g=np.arange(420,round(G*100))[:,None]*.01
        h=g+.43
        v=b*np.minimum(g*exp0(g*z-g*g/2),h*exp0(h*z-h*h/2))
        A=g*v/(g+v)
        B=pos(A-pos(1-z*A)**2/(.734*z))
        m=.01*np.sum(phi(z+.01)*B*B,axis=1)
        print('trace',b,G,m.min())
        assert m.min()>.221
    assert 25*phi(32.47/5)/5*32.47/(32.47**2+25)>40001*25*phi(39.76/5)/5/39.76
    assert .03832*(7.4-3.25)**2>.22+.04*3.25**2
def envelope(z):
    w=z
    a=.241
    r=pos(w)
    b=(r+np.sqrt(r*r+4))/2
    return (.047*exp0(a*r)+.006*b*exp0(b*r-b*b/2))/.994*exp0(a*pos(-w)+a*a/2)
def control():
    assert exp0(-1.58*3.25)<.006 and .074/1.58<.047
    z=np.arange(-8000,8000)[None,:]*.001
    y=z+.001
    high=phi(pos(np.maximum(z,-y)))
    t=np.arange(50,100)[:,None]*.01
    h=t+.01
    H=np.maximum(envelope(y+h),envelope(z+t))
    # max of (1+zt)m-zm^2/2, m nonnegative. interval upper coefficient.
    A=1+np.maximum(y*t,y*h)
    P=np.minimum(H,pos(A)/np.maximum(z,1.e-8))
    positive=np.where(z>0,A*P-z*P*P/2,pos(A*H-z*H*H/2))
    loss=.001*np.sum(positive*high,axis=1)
    c=.11*exp0(.5*h*h-1)/t
    q=.001*np.sum(high*exp0(np.maximum(z*t,z*h)+.001*h+h*h/2)*pos(-1-np.minimum(z*t,z*h))**2,axis=1)
    assert np.sqrt(.22*q).min()>.001
    rem=t[:,0]-loss-c[:,0]-np.sqrt(.22*q)-.04*(9.65-3.25-t[:,0])
    print('early derivative margin',rem.min())
    assert rem.min()>.02
    z=z[:,::5]
    y=z+.005
    t=np.arange(100,350)[:,None]*.01
    h=t+.01
    H=np.maximum(envelope(y+h),envelope(z+t))
    a=.005*np.sum(phi(np.maximum(-z,y))*pos(t-H)**2,axis=1)-.22-.04*(h*(2*(9.65-3.25)-t))[:,0]
    print('intermediate risk',a.min())
    assert a.min()>.02
def crossing(tmin,tmax,d,m,r):
    z=np.arange(1,round((tmin-.5)*100))[None,:]*.01
    t=np.arange(round(100*tmin),round(100*tmax))[:,None]*.01
    h=t+.01
    g=t-.5
    sig=exp0(h*(z-h/2))
    A=phi(z+.01)*.01
    best=99
    for i in range(int(d*50),round(m*50)):
        l=i/50
        s=l+.02
        q=exp0((2*r+l)*l/50)-1
        P=sig*q
        u=P*g/(1+P)
        V=np.sum(pos(u-pos(1-z*u)**2/(.734*z))**2*A,axis=1)
        v=.22+.04*(2*h*(s-d)-t*t)
        best=min(best,min(V-v[:,0]))
    print('next cut',tmin,tmax,d,m,r,best)
    assert best>.005
def curvature():
    z=np.arange(-8000,8000)[None,:]*.001;y=z+.001
    high=phi(pos(np.maximum(z,-y)))
    t=np.arange(50)[:,None]*.01
    h=t+.01
    H=np.maximum(envelope(y+h),envelope(z+t))
    C=pos(np.maximum(z,-y))**2-1
    D=np.maximum(-z,y)**2-1
    A=2*y+np.maximum(h*D,t*D)
    Amin=2*z+np.minimum(h*C,t*C)
    P=np.minimum(H,pos(A)/np.maximum(C,1.e-8))
    positive=np.where(C>0,A*P-C*P*P/2,pos(A*H-C*H*H/2))
    loss=.001*np.sum(positive*high,axis=1)
    ratio=exp0(np.maximum(y*t,y*h)+h*h/2)
    c=.11*np.max(pos(-C)*ratio,axis=1)
    q=.001*np.sum(high*ratio*pos(-Amin)**2,axis=1)
    assert np.sqrt(.22*q).min()>.001
    rem=1-loss-c-np.sqrt(.22*q)
    print('terminal half curvature',rem.min())
    assert rem.min()>.13
def suffix():
    curvature()
    trace_bounds()
    control()
    crossing(3.5,5.5,3.25,9.66,39.76)
    crossing(5.5,10,3.25,7.24,39.76)
    crossing(5.5,10,4.,8.16,40.34)
if __name__=='__main__':suffix()


def thirteen():
    file=D.parent/'extrapolate/wide13.txt'
    Q=np.loadtxt(D.parent/'phase/lift13.txt').reshape(13,11)
    r=np.array([0,.45,.35,.16,.16,.16,.16,0,.16,.16,.16,.35,.45,0])
    diff=np.abs(np.diff(Q,axis=0))@np.delete(r,[0,7,13])
    assert max(diff)<.29
    W=.42*np.ones(13);W[[0,12]]=.52
    k=1024
    mid=.12*((np.arange(k)+.5)*2/k-1)
    for source,width in [(file,.16),(D/'extarc.txt',.004)]:
        B=np.loadtxt(source)/8e20
        v=np.polynomial.chebyshev.chebval(mid/.16,B).T
        c=v[:,:14];u=v[:,14::11]
        dr=np.diff(c,axis=1)
        assert np.min(dr)>6.58
        # Check nominal polynomial radius on the extensions by exact coefficient bounds.
        E=[[F(int(z),8*10**20) for z in row.split()] for row in source.read_text().splitlines()]
        cols2=list(zip(*E))
        for i in range(13):
            Z=[F(1),F('1.14')]
            for j in range(2,11):Z.append(2*Z[1]*Z[-1]-Z[-2])
            assert sum(sum(map(abs,cols2[14+11*i+j]))*Z[j] for j in range(1,11))<F('.17')
        assert min(abs(c[:,[2,11]]).ravel())>31.824
        assert max(abs(c[:,[2,11]]).ravel())<32.1195
        assert min(abs(c[:,[1,12]]).ravel())>40.212
        assert max(abs(c[:,[1,12]]).ravel())<40.531
        assert min(abs(u[:,[0,12]]).ravel())>44.56
        for case in [0,1,2]:
            # case 0 artificial terminal packet, 1 ordinary terminal, 2 ordinary with lower incoming mass ratio
            r0=r.copy()
            if case==0:r0[[1,12]]=0
            lo,hi=boxes(c,r0+.0002)
            gaps=np.diff(u,axis=1)-.0002-1.14
            gaps[:,[1,10]]=7.40
            gaps[:,[0,11]]=[7.51,7.4,7.4][case]
            assert np.min(np.diff(u,axis=1)[:,[0,11]])>8.65
            assert np.min(np.diff(u,axis=1)[:,[1,10]])>8.07
            print('wide13',width,case)
            folded(gaps,lo,hi,W,case)
if __name__=='__main__':thirteen()

