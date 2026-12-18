"""Upper curvature at each signal on the complete branches."""
import numpy as np
from width import up,dn,pos,phi

h=.002
z=np.arange(-5000,5000)*h
Z=z+h
p=phi(pos(np.maximum(z,-Z)))*h
def envelope(sgn,G,M,W):
    y=Z if sgn>0 else -z
    b=0 if sgn>0 else W
    f=dn(np.minimum(0,W*(z-W/2)))
    def test(c):
        s=np.maximum(G,(y+c-b+np.sqrt((y-c+b)**2+4))/2)
        return c*f-M*pos(s+b-c)*up(np.maximum(-200,s*(y-s/2)))
    lo=np.zeros_like(z)
    hi=np.full_like(z,30)
    for _ in range(24):
        mid=(lo+hi)/2
        ok=test(mid)>1.e-6
        lo=np.where(ok,lo,mid)
        hi=np.where(ok,mid,hi)
    assert np.min(test(hi))>1.e-7
    return hi

def product(a,b,c,d,lower=False):
    arr=[a*c,a*d,b*c,b*d]
    return np.minimum.reduce(arr) if lower else np.maximum.reduce(arr)
def qsup(A,B,U):
    t=np.where(A>=-1e-10,U,np.minimum(U,pos(-.5*B/np.minimum(A,-1e-10))))
    return pos(A*t*t+B*t)+1e-7

def check(name,W,H,D,V,M,G,ratio,cap,kind):
    A1=envelope(1,G,M,W)
    if ratio:
        A0=envelope(-1,5.84,ratio,W)
    else:
        A0=np.minimum(np.maximum(-z+W,0)+np.sqrt((np.abs(z)+h+W)**2+cap),
            np.where(z>=-1.9+1.e-8,2.3*(1+W/4.2)*(1+M)*up(-4.2*(z+1.90)+H*pos(W/2-z)),100))
    B0=np.where(Z<=-1.e-8,H,W)
    def test(t,b):
        if kind==0: eta,lam=0,2.8-2*t
        if kind==1: eta,lam=0,2.2-2.4*t
        if kind==2: eta,lam=.6,1.5-3*t
        if kind==3: eta,lam=max(.52,1.3-2*t),0
        assert eta>=0 and lam>=0
        l=z-b
        r=Z-t
        c=(pos(np.maximum(l,-r))**2-1)/2
        d=(np.maximum(-l,r)**2-1)/2
        E=dn(np.minimum(t*z,b*z)-b*b/2)
        F=up(np.maximum(t*Z,b*Z)-t*t/2)
        a=product(E,F,c,d,True)+eta*z-lam-1.e-8
        A=product(E,F,c,d)+eta*Z-lam+1.e-8
        X=l+np.minimum(t*c,b*c)
        Y=r+np.maximum(t*d,b*d)
        B=2*(product(E,F,X,Y)+eta)+1.e-8
        C=-2*(product(E,F,X,Y,True)+eta)+1.e-8
        l1=qsup(A,B+2*B0*pos(-a),A0)
        l2=qsup(A,C+2*B0*pos(A),A1)
        return 1+.08*eta*D+lam*V+p@np.maximum(l1,l2)+.00001
    k=int(round(1000*(W/2 if kind==0 else W)))
    vals=[test(i*.001,min(i+2,k)*.001) for i in range(0,k,2)]
    mx=max(vals)
    print(name,'W',W,'H',H,'D',D,'M',M,'peak',np.argmax(vals)*.002,mx,'slope',.04/(mx+.04))
    return mx

def prerequisites():
    x=np.arange(4200,600,-1)*.001
    y=x-.001
    vals=[]
    for i in range(8):
        g=4.2+i*.05
        d=g+.05+.498
        q=.865/.135*dn(d*(y-d/2))
        F=g*q/(1+q)
        B=pos(F-pos(1-y*F)**2/(.734*y))
        vals.append(.001*.398942280400*np.sum(dn(-x*x/2)*B**2))
    print('Incoming trace risk test, minimum',min(vals))
    assert min(vals)>.2251
    def Q(r):
        y=np.arange(round(100*r),6500)*.01
        return np.sum(up(-y*y/50))+1e-30,np.sum(dn(-(y+.01)**2/50))
    for a,l,r in [(10,1.9,.135),(10,2.8,.098),(10,3.5,.075),(10,4,.065),
                  (20,1.9,.029),(20,4.8,.004)]:
        assert Q(a+2.30)[0]/Q(a-l)[1]<r-1e-5
    for r,c in [(6.45,.042*2.39),(13.9,.075)]:
        assert .042*(2500*up(-r*r/50)/Q(r)[1]-r)<c-1e-5

def run():
    prerequisites()
    assert check('center',.35,.35,4.15,.190,2.6,5.84,2.6,6,0)<1.667
    assert check('adj',.35,.35,4.,.211,.405,5.075,30,8,1)<1.703
    for d,m,w in [(2.8,.135,.36),(3.5,.098,.39),(4,.075,.41),(4.78,.065,.443)]:
        assert check('low',w,.11,d,.24,m/(1-m),4.6,0,22,2)<1.855
    for d,m in [(4.8,.029),(5.85,.004)]:
        assert check('high',.498,.075,d,.22,m/(1-m),4.6,0,80,3)<1.793

if __name__=='__main__':run()
