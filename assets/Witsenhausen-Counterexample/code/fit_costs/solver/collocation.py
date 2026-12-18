"""Local numerical fit for specified k and sigma, no tables or target value as input."""
import os
os.environ.update(OPENBLAS_NUM_THREADS='1',MKL_NUM_THREADS='1',OMP_NUM_THREADS='1')
import numpy as np
from numpy.polynomial.chebyshev import chebvander, chebder, chebval
from scipy.integrate import cumulative_trapezoid
from scipy.special import ndtr
from scipy.optimize import root
import time

def phi(x):
    return np.exp(-x*x/2)/np.sqrt(2*np.pi)

def fit(k=.2,sigma=5.,B=9, D=16, L=32, H=16, end=70.5, start=6.3, curvature=.24,centered=True):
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
    seed=(start*j+curvature*j*(j-1) if centered else start*(j+0.5)+curvature*j*j)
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
    final = equations(sol.x)
    residual = max(abs(final))
    metrics = dict(nfev=int(sol.nfev), max_equation=float(residual),
                   max_switch=float(max(abs(final[:B-1]))),
                   max_stationarity=float(max(abs(final[B-1:]))),
                   status=int(sol.status),seconds_fit=time.perf_counter()-tic)
    print('seconds',time.perf_counter()-tic,'evaluations',sol.nfev,'residual',residual)
    print('cuts',c.tolist(),'tail',t)
    if not (abs(t)<y[-1]-10 and v.min()>-1 and np.max(v)<y[-1]-10): raise ArithmeticError("inadequate observation range")
    assert residual<1.e-10 and min(np.diff(c))>0 and min(np.diff(v.ravel()))>0
    return dict(cuts=c.tolist(),coef=(v@inv.T).tolist(),tail=float(t)),metrics

def fixed(k,q,counts,precision,mode,centered):
    base={'type':'odd_piecewise_affine','breakpoints':[],'slopes':[],'intercepts':[]}
    z,g=np.polynomial.legendre.leggauss(32)
    loss=0.
    for i,n in enumerate(counts):
        coeff=q['coef'][i]
        a,b=q['cuts'][i:i+2]
        def fun(x,d):return chebval((2*x-(a+b))/(b-a),chebder(coeff,m=d))*(2/(b-a))**d
        def w(x):return k*k*np.exp(-x*x/50)/(5*np.sqrt(2*np.pi))/fun(x,1)
        x=np.linspace(a,b,10001)
        r=(w(x)*fun(x,2)**2)**.2
        cum=cumulative_trapezoid(r,x,initial=0)
        knots=np.interp(cum[-1]*np.linspace(0,1,n+1),cum,x) if mode=='adaptive' else np.linspace(a,b,n+1)
        if precision:knots=np.round(knots,precision)
        assert np.all(np.diff(knots)>0)
        X=knots[:-1,None]+np.diff(knots)[:,None]*((z+1)/2)
        R=g[None,:]*w(X)*np.diff(knots)[:,None]/2
        Y=fun(X,0)
        # Continuous weighted linear least-squares projection onto piecewise affine splines.
        dif=Y - (fun(knots[:-1],0)[:,None]*((1-z)/2)+fun(knots[1:],0)[:,None]*((1+z)/2))
        p=(1-z)/2;t=1-p
        diag=np.r_[R@(p*p),0]+np.r_[0,R@(t*t)]
        side=R@(p*t)
        rhs=np.r_[(dif*R)@p,0]+np.r_[0,(dif*R)@t]
        F=np.diag(diag)+np.diag(side,1)+np.diag(side,-1)
        if centered and i==0: F[0]=0;F[0,0]=1;rhs[0]=-fun(0,0)
        nodal=fun(knots,0)+np.linalg.solve(F,rhs)
        if centered and i==0:nodal[0]=0
        if precision:nodal=np.round(nodal,precision)
        slopes=np.diff(nodal)/np.diff(knots)
        ints=nodal[:-1]-slopes*knots[:-1]
        if precision:
            slopes=np.round(slopes,precision+2);ints=np.round(ints,precision+2)
        assert np.all((slopes>=0)&(slopes<1))
        err=2*np.sum(R*(Y-(ints[:,None]+slopes[:,None]*X))**2)
        loss+=err
        base['slopes'].extend(slopes.tolist());base['intercepts'].extend(ints.tolist());base['breakpoints'].extend(knots[:-1].tolist())
    base['breakpoints']=base['breakpoints'][1:]
    if centered: assert base['intercepts'][0]==0
    return base,loss,counts
def table(k,q,N,precision,mode,centered):
    weights=[]
    for i,coeff in enumerate(q['coef']):
        a,b=q['cuts'][i:i+2]
        if a>37.:break
        def fun(x,d):return chebval((2*x-(a+b))/(b-a),chebder(coeff,m=d))*(2/(b-a))**d
        x=np.linspace(a,b,6001)
        r=k*k*np.exp(-x*x/50)*fun(x,2)**2/fun(x,1)
        assert r.min()>=0
        weights.append(np.trapezoid(r**.2,x)**5 if mode=='adaptive' else np.trapezoid(r,x)*(b-a)**4)
    counts=np.ones(len(weights),dtype=int)
    for j in range(N-len(weights)):
        counts[np.argmax(np.array(weights)*(counts.astype(float)**-4-(counts+1.).astype(float)**-4))]+=1
    return fixed(k,q,counts,precision,mode,centered)
