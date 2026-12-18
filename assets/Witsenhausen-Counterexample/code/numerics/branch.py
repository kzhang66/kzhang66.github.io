"""Local numerical fit for specified k and sigma, no tables or target value as input."""
import os
os.environ.update(OPENBLAS_NUM_THREADS='1',MKL_NUM_THREADS='1',OMP_NUM_THREADS='1')
import numpy as np
from numpy.polynomial.chebyshev import chebvander, chebder, chebval
from scipy.integrate import cumulative_simpson
from scipy.special import ndtr
from scipy.optimize import root
import time

def phi(x):
    return np.exp(-x*x/2)/np.sqrt(2*np.pi)

def fit(k=.2,sigma=5.,B=9, D=16, L=32, H=16, end=70.5, start=6.3, curvature=.24):
    """Fit an odd signal using collocation and switch indifference."""
    # Post-control signal odd, B branches for 0 <= x < end and one constant tail.
    tic=time.perf_counter()
    q=np.cos(np.linspace(np.pi,0,D+1))
    g,w=np.polynomial.legendre.leggauss(L)
    inv=np.linalg.inv(chebvander(q,D))
    evalg=chebvander(g,D)@inv
    y=np.arange(-12*H,max(95,int(end+26),int(start*B+curvature*B*(B-1)+24))*H+1)/H
    tailmass=ndtr(-end/sigma)
    tailmean=sigma*phi(end/sigma)/tailmass
    j=np.arange(B+1)
    seed=start*j+curvature*j*(j-1)
    initial=np.r_[(seed[:B-1]+seed[1:B])/2., np.repeat(seed[:B],D+1),seed[-1]]
    def grid(c,t):
        return c[:-1,None]+np.diff(c)[:,None]*(t+1)/2
    def decode(a):
        return np.r_[0,a[:B-1],end],a[B-1:-1].reshape(B,D+1),a[-1]
    def equations(a):
        c,v,tail=decode(a)
        G=grid(c,g)
        p=np.r_[(w*np.diff(c)[:,None]*phi(G/sigma)/(2*sigma)).ravel(),tailmass]
        u=np.r_[(v@evalg.T).ravel(),tail]
        u,p=np.r_[u,-u],np.r_[p,p]
        kernel=phi(y[:,None]-u)*p
        den=kernel.sum(1)
        ok=den>1e-280
        h=np.empty_like(y)
        h[ok]=(kernel[ok]@u)/den[ok]
        if not np.all(ok):
            a=-.5*(y[~ok,None]-u)**2
            a-=a.max(axis=1,keepdims=True)
            wide=np.exp(a)*p
            h[~ok]=(wide@u)/wide.sum(1)
        x=np.r_[grid(c,q).ravel(),tailmean]
        s=np.r_[v.ravel(),tail]
        z=y-s[:,None]
        e=s[:,None]-h
        m=phi(z)/H
        grad=2*k*k*(s-x)+np.sum(m*e*(2+z*e),axis=1)
        loss=k*k*(x-s)**2+np.sum(m*e**2,axis=1)
        a=loss[:-1].reshape(B,D+1)
        return np.r_[a[:-1,-1]-a[1:,0],grad]
    sol=root(equations,initial,method='hybr',options={'xtol':5.e-14,'maxfev':1800})
    c,v,t=decode(sol.x)
    residual=max(abs(equations(sol.x)))
    print('seconds',time.perf_counter()-tic,'evaluations',sol.nfev,'residual',residual)
    print('cuts',c.tolist(),'tail',t)
    if not (abs(t)<y[-1]-10 and v.min()>-1 and np.max(v)<y[-1]-10): raise ArithmeticError("inadequate observation range")
    assert residual<1.e-10 and min(np.diff(c))>0 and min(np.diff(v.ravel()))>0
    return dict(cuts=c.tolist(),coef=(v@inv.T).tolist(),tail=t)


def design(fit,n,mode,positive=9,sigma=5.0):
    """Return the signal values and interior source cuts, in increasing order."""
    cuts=np.array(fit['cuts'],float)
    coef=np.array(fit['coef'],float)
    def smooth(x):
        a=np.abs(x)
        j=np.searchsorted(cuts,a,side='right')-1
        vals=np.full_like(x,float(fit['tail']))
        for i,(l,r) in enumerate(zip(cuts,cuts[1:])):
            m=j==i
            vals[m]=chebval((2*a[m]-l-r)/(r-l),coef[i])
        return np.sign(x)*vals
    assert n%2==0 and 1<=positive<=len(coef) and n>=2*positive
    if mode == 'grid35':
        edge=35
        grid=np.linspace(-edge,edge,n)
        t=(grid[:-1]+grid[1:])/2
    else:
        blocks=[]
        weights=[]
        for j, (l,r,row) in enumerate(zip(cuts[:positive],cuts[1:],coef)):
            z=np.linspace(-1,1,16385)
            x=l+(z+1)*(r-l)/2
            slope=chebval(z,chebder(row))*2/(r-l)
            assert slope.min()>0
            g=phi(x/sigma)/sigma*slope
            if mode=='aligned':
                weights.append(np.cbrt((r-l)**2*np.trapezoid(g,x)))
                blocks.append((x,x-l))
            elif mode=='density':
                integ=cumulative_simpson(np.cbrt(g),x=x,initial=0)
                weights.append(integ[-1])
                blocks.append((x,integ))
            else:raise ValueError(mode)
        w=np.array(weights)
        count=np.ones(len(w),int)
        for k in range(n//2-len(w)):
            b=w**3*(1./count**2-1./(count+1)**2)
            count[b.argmax()]+=1
        print(f"  positive cell counts = {count.tolist()}")
        edges=[]
        for i,(x,u) in enumerate(blocks):
            m=count[i]
            q=np.arange(m)/m
            edges.extend(np.interp(q*u[-1],u,x))
        t=np.r_[-np.array(edges[:0:-1]),edges]
    a=np.r_[-np.inf,t,np.inf]/sigma
    p=np.where(a[:-1]>=0,ndtr(-a[:-1])-ndtr(-a[1:]),ndtr(a[1:])-ndtr(a[:-1]))
    mu=-sigma*np.diff(phi(a))/p
    v=smooth(mu)
    v[:n//2]=-v[:n//2-1:-1]
    assert len(v)==n and min(np.diff(v))>0
    return v,t
