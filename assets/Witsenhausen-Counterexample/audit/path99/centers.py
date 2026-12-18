"""Direct integer replay of C101 plus wide13 derivative at d and j12(0).
Run python centers.py /path/to/reftrace. The loop wide_force is adapted
from C101 arc/forces.py for the wider thirteen-cell family.
"""
import sys
from pathlib import Path
from zipfile import ZipFile
from fractions import Fraction as Q
import json

if not __debug__:
    raise RuntimeError("Run without -O")
sys.dont_write_bytecode=True
root=Path(sys.argv[1]).resolve()
sys.path.insert(0,str(root/'arc'))
import prices as P, forces
from prices import (S,H,B,W,R,intervals,atoms,exp,table,signal,scale)
D = Q("3.29462462351828166")
ERR = Q("1e-35")

def cells_at_zero(src):
    rows = table(src,"phase/arc.txt")
    v = [Q(sum((-1)**j*x for j,x in enumerate(c)),8*10**20) for c in zip(*rows)]
    assert v[0]==-44 and v[6]==0 and v[12]==44
    return [(v[i],v[i+1],v[13+11*i:24+11*i]) for i in range(12)]

def velocities(src,n,cells,nodes):
    wide = table(src,'extrapolate/wide13.txt')
    assert n==13 and len(wide)==21 and all(len(row)==157 for row in wide)
    # At v=0, T_k(v/.16) has slope (25/4) k sin(k pi/2).
    centers = [Q(sum(c[::4])-sum(c[2::4]),8*10**20) for c in zip(*wide)]
    vals = [Q(25*sum(k*(0,1,0,-1)[k%4]*x for k,x in enumerate(c)),4*8*10**20)
            for c in zip(*wide)]
    assert vals[0]==vals[13]==0 and vals[7]==1 and centers[7]==D
    for i,(a,b,row) in enumerate(cells):
        assert centers[i:i+2]==[a,b] and centers[14+11*i:25+11*i]==row
        da,db = vals[i:i+2]
        vel = vals[n+1+11*i:n+1+11*(i+1)]
        assert max(abs(da),abs(db))<2
        assert sum(abs(t)*Q('7.2')**j for j,t in enumerate(vel))<3
        for z,w in nodes:
            x = (a+b+(b-a)*z)/2
            dx = (da+db+(db-da)*z)/2
            q = (db-da)/(b-a)-x*dx/25
            v = signal(vel,z)
            yield scale(dx), scale(q), scale(v)


def wide_force(src, n, nodes, gaussian):
    cells = intervals(src,n)
    density = [0]*(2*W+1)
    first = [0]*(2*W+1)
    records = []
    effort = 0
    for (X,U,M),(DX,QX,V) in zip(atoms(cells,nodes),velocities(src,n,cells,nodes)):
        effort += M*(U-X)*(QX*(U-X)+2*S*(V-DX))
        k = (H*U)//S
        a = Q(U,S) - Q(k,H)
        step = exp(a/H)
        factor = (M * exp(-a*a/2 - 18*a)) >> B
        p = W+k-R
        assert 0<=p and p+2*R<=2*W
        records.append((U,V,QX,k,step,factor))
        for base in gaussian:
            wt = (factor*base) >> B
            density[p] += wt
            first[p] += wt*U
            factor = (factor*step) >> B
            p += 1
    assert len(records)==n*48
    h = [v//p if p else 0 for p,v in zip(density,first)]
    total = 0
    for U,V,QX,k,step,factor in records:
        p = W+k-R
        P = H*(QX-((U*V)>>B)) + (k-R)*V
        L = 2*H*S*V
        for base in gaussian:
            wt = (factor*base) >> B
            e = U-h[p]
            total += wt*e*(P*e+L)
            factor = (factor*step) >> B
            p += 1
            P += V
    return Q(effort,25*S**4)+Q(total,H**2*S**4)


def check(src):
    # Check consistency between the archived and extracted coefficients.
    for fn in ['phase/arc.txt','ext/extarc.txt','extrapolate/wide13.txt','ext/I94.json','ext/rule.txt']:
        assert src.read(fn) == (root/'p100'/fn).read_bytes()
    for fn in ['arc.txt','rule.txt']:
        assert src.read('phase/'+fn) == (root/'p99/path'/fn).read_bytes()
    assert src.read('ext/rule.txt') == src.read('phase/rule.txt')
    assert src.read('ext/I94.json') == (root/'p99/path/I94.json').read_bytes()
    assert all(x==0 for row in table(src,'ext/extarc.txt')[5:] for x in row)
    nodes = P.rule(src)
    half = [(P.C*exp(-Q(i*i,2*H*H))) >> B for i in range(R+1)]
    gaussian = half[:0:-1]+half
    a = P.price(cells_at_zero(src),nodes,gaussian)
    b = wide_force(src,13,nodes,gaussian)
    out = {'j12_zero':P.bounds(a,P.TOL),'wide13_derivative_d':P.bounds(b,ERR)}
    assert a-P.TOL > Q('.16692277994430')
    assert -Q('1e-24') < b-ERR < b+ERR < 0, out
    out.update(P.check(src))
    out.update(forces.check(src))
    return out

class FromDirectory:
    def read(self,name):
        return (root/'p100'/name).read_bytes()

if __name__=='__main__':
    archive=root/'prior/Witsenhausen_Continuation100.zip'
    if archive.is_file():
        with ZipFile(archive) as src:
            out=check(src)
    else:
        out=check(FromDirectory())
    print(json.dumps(out,indent=2))
