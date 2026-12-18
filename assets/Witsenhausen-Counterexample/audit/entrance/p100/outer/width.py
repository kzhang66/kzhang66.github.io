"""Uniform packet curvature for the continued branches, C100.
Run with python width.py. No input data.
"""
import numpy as np

def exp0(x):
    assert np.max(abs(x))<=215
    t=x/2048
    s=1+t/16
    for k in range(15,0,-1): s=1+t*s/k
    for k in range(11):s=s*s
    return s
def up(x):return exp0(x)*(1+1e-8)
def dn(x):return exp0(x)*(1-1e-8)
def phi(x):return .398942280402*up(-x*x/2)
def pos(x):return np.maximum(0,x)

def check_trace():
    z=np.arange(-5000,-1900)*.001
    e=-z-.001
    p=2.3/(4.2*up(4.2*(-e+1.90)))
    F=4.2*p/(1+p)
    B=pos(F-pos(1-e*F)**2/(.734*e))
    V=.001*.398942280400*np.sum(dn(-z*z/2)*B**2)
    print('Trace test',V)
    assert V>.2421
    def Q(a):
        z=np.arange(round(100*a),6500)*.01
        return np.sum(up(-z*z/50)),np.sum(dn(-(z+.01)**2/50))
    for a,b,p,g in ranges:
        p0=1-(Q(a+2.3)[0]+1e-30)/Q(a-1.9)[1]
        print('mass',a,p0)
        assert p0>p+.0001

def stat(a,L,q,side,s,t,W):
    x=np.arange(-round(100*L),round(100*q))*.01
    r=x+.01
    p=up(-x*(x+2*a)/50)/np.sum(dn(-r*(r+2*a)/50))
    z=x if side<0 else r
    y=s*np.minimum(z,0)+np.minimum(W,t*pos(z))
    return p,y

def prior(a,b,L,R,s,t,w,W,initial):
    p,x=stat(b,R,2.30,-1,s,t,W)
    e,y=stat(a,L,5.75,+1,s,t,W)
    m1=min(w,np.sum(p*pos(-x))+.000001)
    m2=min(W,np.sum(e*pos(y))+.000001)
    # Select a reference T(a-d/s) on the incoming side.
    d=np.arange(int(s*L*100)+1)*.01
    d=d[d<=s*L+1e-12]
    A=np.sum(p[:,None]*pos(-x[:,None]-d)**2,axis=0)
    B=pos(y[:,None]+d)**2
    V=np.min(A+np.sum(e[:,None]*B,axis=0))+.000001
    U=.45 if initial else W
    E0=max(m1*(U+m1),(m2+w)*(m2+(0 if initial else w)))
    E=np.maximum(E0,(m1+y)*(U+m1))
    Val=np.min(up(E0)*A+np.sum((e*up(E))[:,None]*B,axis=0))*up(V/2)+.000001
    return m1,m2,V,Val

def losses(xl,xh,w,W,m1,m2,V,g,P,initial):
    # xl,xh are signal displacement cell endpoints relative to the center.
    h=.002
    z=np.arange(0,5000)[None,:]*h
    r=z+h
    wt=h*phi(z)
    C=(z*z-1)/2; C1=(r*r-1)/2
    t=pos(xl)
    T=xh+w
    B=w+W
    def ao(z,cap):
        d=1.9+t-z
        a=2.3*up(-4.2*d)*(1+B/4.2)/P*up((w+m2)*pos(z+B/2-t))
        return np.where(d>=1e-8,np.minimum(cap,a),cap)
    am,an=ao(r,2*r+14),ao(-z,2*r+14)
    d=4.2+pos(.45-xh) if initial else np.full_like(xl,4.2)
    v=np.maximum(np.abs(xh+m1),np.abs(xl-m2))
    bm=np.minimum(2*r+14,(np.maximum(d,r+1)+B)*(1-P)/P*up(((r+v)**2+V-pos(d-r)**2)/2))
    bn=(d+B)*(1-P)/P*up(((r+v)**2+V-(d+z)**2)/2)
    def calc(a,b,d,e,g):
        c=d-e-B*B/(4*g)-r
        penalty=pos(r-np.minimum(C*c,C1*c))
        near=(2*r+2*abs(C)*B)*(a+b)+abs(C)*(a*a+b*b)
        return np.sum(np.where(z<1,near,penalty*a)*wt,axis=-1)
    return calc(am,an,g+t,m2-xl,g)+calc(bm,bn,d,T,4.2)+.00001

ranges=[(10,13,.865,5.),(13,20,.914,4.2),(20,41,.971,4.2)]
def test(w,W,s,t,initial=False,bound=0):
    S=[]
    for a0,a1,P,g in ranges:
        U=.45 if initial else W
        x=(np.arange(0 if initial else -round(200*w),round(200*U))*.005)[:,None]
        si=min(s,.074 if a0>=20 else .093)
        Y=[prior(a,a+1,j/10,(j+2)/10,si,t,w,W,initial)
           for a in range(a0,a1) for j in range(19,48 if a<20 else 61,2)]
        m1,m2,V,F=np.max(Y,axis=0)
        loss=losses(x,x+.005,w,W,m1,m2,V,g,P,initial)
        base=1-(2+(w+W)*np.maximum(W-x,w+.005+x))*F
        c=base[:,0]-loss
        slope=.04/(.04+(c.mean() if initial else c.min()))
        print('radii',w,W,'a',a0,'moments',np.round([m1,m2,V,F],6),
              'point, average',round(c.min(),6),round(c.mean(),6),'slope',round(slope,7))
        assert c.min()>.01
        assert (c.mean() if initial else c.min())>bound+1e-6
        S.append((slope,V))
    return np.max(S,axis=0)

def run():
    check_trace()
    assert test(.46,.90,.093,.20,True,.4934)[0]*5.75<.4499
    for w,W,s,t,r,b in [(.46,.45,.093,.20,.08,.4830),(.46,.45,.08,.08,.062,.6157),
                      (.38,.36,.062,.062,.05,.8090),(.305,.29,.05,.05,.045,.8916),
                      (.275,.26,.045,.045,.043,.9139),(.265,.25,.043,.043,.04164,.92068)]:
        S,V=test(w,W,s,t,bound=b)
        print('worst',S,V)
        assert S<r-.000001
    assert V<.008992

if __name__=='__main__':run()
