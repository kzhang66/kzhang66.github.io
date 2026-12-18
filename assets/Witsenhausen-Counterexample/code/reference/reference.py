"""Independent integer endpoint check. Standard library only. Run python3 reference.py."""
from fractions import Fraction as Q
from math import isqrt
from pathlib import Path
import json

if not __debug__:
    raise RuntimeError('Assertions required')

B = 226
S = 1 << B
H = 1040
R = 18 * H
W = 84 * H
TOL = Q(1, 10**32)


def scale(x):
    return (S * x) // 1


def normalizer():
    def atan(q):
        return sum(Q((-1)**i, (2*i+1)*q**(2*i+1)) for i in range(64))
    pi = 16*atan(5) - 4*atan(239)
    radius = Q(20, 129 * 5**129)
    c = isqrt((S*S / (2*(pi+radius))) // 1)
    assert (c+2)**2 * 2*(pi-radius) > S*S
    return c


def exp_lo(x):
    assert -200 <= x <= 0
    a = scale(x/1024)
    num = den = 1
    for j in range(43,0,-1):
        den *= S*j
        num = den + a*num
    v = S*num//den
    for _ in range(10):
        v = (v*v) >> B
    return v


def table(src, key):
    return [tuple(map(int, line.split())) for line in (src/key).read_bytes().splitlines()]


def rule(src):
    nodes = table(src, 'rule.txt')
    N = 10**82
    assert len(nodes) == 48
    assert all(abs(x)<N and 2*N<1000*w<N*1000 for x,w in nodes)
    assert nodes[0][0]*1000 < -998*N and nodes[-1][0]*1000 > 998*N
    assert all(0<13*(y-x)<N for (x,_),(y,_) in zip(nodes,nodes[1:]))
    for j in range(96):
        diff = (j+1)*sum(w*x**j for x,w in nodes)-(0 if j%2 else 2*N**(j+1))
        assert abs(diff)*10**76 < (j+1)*N**(j+1)
    return [(Q(x,N), Q(w,N)) for x,w in nodes]


def intervals(src, n):
    if n==18:  # I94, both signs, including ninth cell
        data = json.loads((src/'I94.json').read_bytes(), parse_float=Q, parse_int=Q)
        x,c = data['cuts'], data['coef']
        assert len(x)==10 and len(c)==9 and x[0]==0 and x[-1]==Q('70.5')
        assert abs(data['tail'])<76
        right = list(zip(x,x[1:],c))
        left = [(-b,-a,[(-1)**(j+1)*t for j,t in enumerate(row)])
                for a,b,row in right[::-1]]
        return left + right
    assert n==13
    key = "extarc.txt"
    arc = table(src, key)
    assert len(arc)==21 and all(len(row)==12*n+1 for row in arc)
    vals = [Q(sum(c[::4])-sum(c[2::4]), 8*10**20)
            for c in zip(*arc)]
    x = vals[:n+1]
    assert x[-1]==-x[0]==Q('49.4')
    assert x[n-6]==Q('3.29462462351828166')
    c = vals[n+1:]
    return list(zip(x,x[1:],(c[i:i+11] for i in range(0,len(c),11))))


def signal(row,z):
    v = w = 0
    for term in row[:0:-1]:
        v,w = term+2*z*v-w,v
    return row[0]+z*v-w


C = normalizer()


def atoms(cells, nodes):
    for a,b,row in cells:
        assert 3<b-a<13
        assert sum(abs(t) for t in row) < (65 if len(cells)==18 else 46)
        assert max(abs(row[0]-x) for x in (a,b))+sum(map(abs,row[1:]))<9
        assert sum(abs(t)*Q('7.2')**j for j,t in enumerate(row) if j)<2
        for z,w in nodes:
            x = (a+b+(b-a)*z)/2
            u = signal(row,z)
            m = (w*(b-a)*C*exp_lo(-x*x/50))//(10*S)
            assert 0<m<S
            yield scale(x),scale(u),m


def price(cells,nodes):
    density = [0]*(2*W+1)
    first = [0]*(2*W+1)
    mass = effort = second = retained = 0
    decay = exp_lo(-Q(1,H**2))
    for X,U,M in atoms(cells,nodes):
        mass += M
        effort += M*(U-X)**2
        k = (H*U)//S
        row_mass = 0
        for start,sign in [(k,-1),(k+1,1)]:
            pos = start+W
            assert 0<=pos+sign*R<=2*W
            a = abs(Q(start,H)-Q(U,S))
            weight = (M*C*exp_lo(-a*a/2)) >> (2*B)
            ratio = exp_lo(-a/H-Q(1,2*H*H))
            for _ in range(R):
                density[pos] += weight
                first[pos] += weight*U
                row_mass += weight
                weight = (weight*ratio) >> B
                ratio = (ratio*decay) >> B
                pos += sign
        retained += row_mass
        second += row_mass*U**2
    assert mass < Q('1.001')*S
    lost = Q(mass*H-retained,H*S)+Q(1,10**40)
    assert 0<=lost<Q(1,10**40)*2
    projected = sum((v*v)//p for p,v in zip(density,first) if p)
    return Q(effort,25*S**3) + Q(second-projected, H*S**3)


def check():
    src=Path(__file__).resolve().parent
    nodes=rule(src)
    i,j = (price(intervals(src,n),nodes) for n in (18,13))
    assert Q('.16692231009554064768261826809') < i-TOL < i+TOL < Q('.16692231009554064768261826810')
    assert Q('4.32112011e-23') < i-j-2*TOL < i-j+2*TOL < Q('4.32112013e-23')
    for name,x,t in [('J(I)',i,TOL),('J_D(P_d)',j,TOL),('J(I)-J_D(P_d)',i-j,2*TOL)]:
        print((x-t)*10**33//1,'<=',name,'* 10^33 <=',-(((-x-t)*10**33)//1))


if __name__=='__main__':
    check()
