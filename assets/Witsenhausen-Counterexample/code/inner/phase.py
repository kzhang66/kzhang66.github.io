"""Integer local phase check. Standard Python 3 only. Input directory contains extarc.txt and rule.txt."""
from fractions import Fraction as Q
from math import isqrt
from pathlib import Path
import sys
if not __debug__: raise ValueError('assertions required')
src=Path(sys.argv[1]) if len(sys.argv)>1 else Path('.')
B=430
S=1<<B
H=135
A=H*60
rho=Q('3.5e-8')
d=Q('3.29462462351828166')
def sf(x):return (x*S)//1
def table(name):
    return [tuple(map(int,l.split())) for l in (src/name).read_bytes().splitlines()]
arc=table('extarc.txt')
assert len(arc)==21 and all(len(l)==157 for l in arc) and all(not any(l) for l in arc[5:])
rule=table('rule.txt')
N=10**82
assert len(rule)==48 and all(abs(x)<N and 2*N<1000*w<N*1000 for x,w in rule)
assert rule[0][0]*1000 < -998*N and rule[-1][0]*1000>998*N
assert all(0<13*(y-x)<N for (x,_),(y,_) in zip(rule,rule[1:]))
for j in range(96):
    diff=(j+1)*sum(w*x**j for x,w in rule)-(0 if j%2 else 2*N**(j+1))
    assert abs(diff)*10**76 < (j+1)*N**(j+1)
nodes=[(Q(-1),Q(0))]+[(Q(x,N),Q(w,N)) for x,w in rule]+[(Q(1),Q(0))]
def normalizer():
    def atan(q):return sum(Q((-1)**i,(2*i+1)*q**(2*i+1)) for i in range(128))
    pi=16*atan(5)-4*atan(239)
    radius=Q(20,257*5**257)
    c=isqrt((S*S/(2*(pi+radius)))//1)
    assert (c+2)**2*2*(pi-radius)>S*S
    return c
C=normalizer()
def expa(x):
    assert -100<=x<=0
    a=sf(x/1024)
    y=S
    for n in range(82,0,-1): y=S+(a*y)//(n*S)
    for j in range(10): y=(y*y)>>B
    return y
def f(x):return C*expa(-x*x/50)//(S*5)
def cheb(x,n):
    c=[1,x]; dc=[0,1]
    for j in range(2,n):
        dc.append(2*c[-1]+2*x*dc[-1]-dc[-2])
        c.append(2*x*c[-1]-c[-2])
    return c,dc
def dot(x,y):return sum(a*b for a,b in zip(x,y))
def geom(r):
    c,dc=cheb(r*rho*250,5)
    vals=[dot(c,v)/Q(8*10**20) for v in zip(*arc)]
    speed=[250*dot(dc,v)/Q(8*10**20) for v in zip(*arc)]
    cuts=vals[:14]
    assert cuts[0]==-cuts[13]==Q('-49.4') and cuts[7]==d+r*rho
    rows=[]
    for i in range(13):
        left,right=cuts[i:i+2]
        p=vals[14+i*11:25+i*11]
        dp=speed[14+i*11:25+i*11]
        for z,w in nodes:
            c,dc=cheb(z,11)
            x=left+(right-left)*(z+1)/2
            dx=speed[i]+(speed[i+1]-speed[i])*(z+1)/2
            u=dot(c,p)
            l=dot(c,dp)-dx*2*dot(dc,p)/(right-left)
            m=(f(x)*(right-left)*w)//2
            rows.append((sf(x),sf(u),m,sf(l)))
    return rows,[(f(x),sf(v)) for x,v in zip(cuts,speed)]
decay=expa(-Q(1,H*H))
def ray(u,sign):
    k=(u*H)//S+int(sign==1)
    z=sign*(Q(k,H)-Q(u,S))
    a=C*expa(-z*z/2)>>B
    b=expa(-z/H-Q(1,2*H**2))
    return k,a,b
def sample(r):
    rows,cuts=geom(r)
    p=[0]*(2*A+1); h=[0]*(2*A+1)
    for x,u,m,l in rows:
        if not m: continue
        for sign in (-1,1):
            k,a,b=ray(u,sign)
            for j in range(k,k+sign*23*H,sign):
                if abs(j)>A:break
                w=a*m
                p[A+j]+=w; h[A+j]+=w*u
                a=a*b>>B; b=b*decay>>B
    assert min(p)*10**80>S*S
    h=[n//v for n,v in zip(h,p)]
    G=[]; prices=[]
    for x,u,m,l in rows:
        g=c=0
        for sign in (-1,1):
            k,a,b=ray(u,sign)
            for j in range(k,k+sign*23*H,sign):
                if abs(j)>A:break
                e=u-h[A+j]
                z=j*S-u*H
                g+=a*e*(2*H*S*S+e*z)
                c+=a*e*e
                a=a*b>>B; b=b*decay>>B
        G.append((u-x)//25+g//(2*H**2*S**3))
        prices.append((u-x)**2//(25*S)+c//(H*S*S))
    D=[prices[50*k-1]-prices[50*k] for k in range(1,13)]
    force=(2*sum(g*m*l for g,(_,_,m,l) in zip(G,rows))+sum(a*b*v for a,(b,v) in zip(D,cuts[1:])))//(S*S)
    print('phase',r,'estimated force',force/S,flush=True)
    return G+D+[force]
def lagrange(x,R):
    a=[Q(1)]
    for y in R:
        if x==y: continue
        a=[(p-y*q)/(x-y) for p,q in zip([0]+a,a+[0])]
    return a
def check():
    R=[Q(j,3) for j in range(-3,4)]
    M=list(zip(*(lagrange(x,R) for x in R)))
    assert max(sum(map(abs,c)) for c in M)<150
    vals=[sample(x) for x in R]
    polys=[[dot(c,v)/S for c in M] for v in zip(*vals)]
    T=Q('4e-20')
    rows,cuts=geom(Q(0))
    norm=sum((Q(m,S)+Q('1e-110'))*(sum(map(abs,p))+T)**2 for (_,_,m,l),p in zip(rows,polys))
    # Pair twelve differences with the interior cuts. The final endpoint
    # also contributes a harmless nonnegative square of the force bound.
    cutnorm=sum((Q(b,S)+Q('1e-110'))*(sum(map(abs,p))+T)**2 for k,((b,v),p) in enumerate(zip(cuts[1:],polys[650:]),1) if k!=7)
    norm=norm*Q('1.00001')+Q('1e-33')
    cutnorm=cutnorm*Q('1.00001')+Q('1e-33')
    force=polys[-1]
    slope=(force[1]-sum(k*abs(a) for k,a in enumerate(force) if k>=2)-Q('1e-16'))/rho
    print('G^2 <=',float(norm),'cut^2 <=',float(cutnorm),'force(0)',float(force[0]),'curvature >=',float(slope))
    assert norm<Q('1.767e-30') and cutnorm<Q('2.66e-32')
    assert abs(force[0])<Q('1e-22') and slope>Q('2.09e-7')
if __name__=='__main__':check()
