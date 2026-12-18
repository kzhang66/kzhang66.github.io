"""Independent fixed-point enclosure of both integrals in Sec. 11.4.
The integer S represents one. Exponents and grid coordinates are exact.
"""
from decimal import Decimal as D,localcontext
if not __debug__: raise RuntimeError('Enable assertions')
S=10**40
def val(s):
    with localcontext() as c:
        c.prec=85
        f=D(s)*S
        assert int(f)==f
        return int(f)
def up(x,y):return -(-x//y)
def exp_bounds(x):
    t=abs(x)
    assert t<128*S
    lo=hi=S
    # Enclose sum through degree 32 at argument |x|/256.
    for k in range(32,0,-1):
        lo=S+lo*t//(256*S*k)
        hi=S+up(hi*t,256*S*k)
    hi+=1 # 2*(1/2)^33/33! < 10^(-40)
    for k in range(8):
        lo=lo*lo//S
        hi=up(hi*hi,S)
    if x<0:return S*S//hi,up(S*S,lo)
    return lo,hi
def exact(x,y):
    assert x*y%S==0
    return x*y//S
def phi(x,upper):
    lo,hi=exp_bounds(-exact(x,x)//2)
    return up(398942281*hi,10**9) if upper else 39894228*lo//10**8
def lip(x):
    a=42*x//100
    assert a*100==42*x and x>=0
    return S+up(12*(exp_bounds(a)[1]-S-a),1764)
def tail_at(t,upper):
    z=t//5
    assert 5*z==t
    if upper:return up(phi(z,True)*S,z)
    return phi(z,False)*(z*z-S*S)*S//(z**3)
h=S//2000
g=val('8.153')
assert g%2==0
total=0
for k in range(12000):
    z=k*h
    b=7000*9948*exp_bounds(exact(g,z-g//2))[0]//10000
    adverse=exp_bounds(-exact(val('4.2'),z+val('1.65')))[1]
    opposite=up((420+865)*8000*adverse,420*994)
    m=max(0,val('7.57')*b//(lip(z)+b)-val('.0004')-opposite)
    total+=m*m*phi(z+h,False)//(S*S*2000)
print('Integral lower',D(total)/S)
assert total>val('.06194327')
G=val('8.87')
upper=tail_at(val('31.9'),True)
lower=tail_at(val('40.81'),False)
total=0
for k in range(33740):
    y=k*h-G
    T=exp_bounds(-exact(G,y+G//2))[1]
    b=up(upper*lip(y+h+G)*T,lower*S)
    density=phi(max(0,y,-y-h),True)
    total+=up(density*val('8.8704')**2*b,2000*S*S*(S+b))
assert y+h==8*S
print('Overlap upper',D(total)/S)
assert total<val('.15813448')
print('Integer comparisons passed')
