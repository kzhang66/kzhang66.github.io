"""Recompute the three maps between fitted polynomial and executed table."""
from pathlib import Path
import cert,sys,json
from cert import ROOT,F,ceil
from decimal import Decimal
def fitname(j):
    return f"k0.{j}0_s5_"+('centered' if j<=3 else 'shifted')+'.fit.json'
def generate(dst):
    sys.path.insert(0,str(ROOT.parent/'solver'))
    from collocation import table
    dst.mkdir(parents=True,exist_ok=True)
    for j in range(1,6):
        q=json.loads((ROOT/'fits'/fitname(j)).read_text())
        for m in (90,180,360,720):
            u,loss,n=table(j/10,q,m,0,'adaptive',j<=3)
            s,_,a=table(j/10,q,m,8,'adaptive',j<=3)
            assert (a==n).all() and len(n)==sum(x<=37 for x in q['cuts'][:-1])
            if m==360:
                actual=json.loads((ROOT/f'affine/k0.{j}0_s5.json').read_text(),parse_float=Decimal,parse_int=Decimal)
                assert json.loads(json.dumps(s),parse_float=Decimal,parse_int=Decimal)==actual['controller']
            print(j,m,n,'proxy',loss)
            (dst/f'{j}-{m}.json').write_text(json.dumps(u,separators=(',',':'))+'\n')
def source(j,stage,m):
    assert stage in ('P','U','S')
    if stage=='S':
        assert m==360
        a=cert.file(f'affine/k0.{j}0_s5.json')['controller']
    else:
        a=cert.file(f'raw/{j}-{m}.json')
    info=cert.file('fits/'+fitname(j))
    end=min(u for u in info['cuts'] if u>37)
    assert end<58
    stop=end if stage=='P' else F(58)
    edges=[F(0)]+a['breakpoints']+[stop]
    assert len(edges)==m+1 and edges==sorted(set(edges))
    for l,r,b,k in zip(edges[:-1],edges[1:],a['intercepts'],a['slopes'],strict=True):
        assert abs(b)+62*abs(k)<=72 and abs(k)<=F(1,2)
        count=ceil(r-l)
        step=(r-l)/count
        for i in range(count):
            left=l+i*step
            yield left,left+step,lambda t,x=left+step/2,u=b,v=k,z=step/2:u+v*(x+z*t)
    if stage=='P':
        for l,r,g in orig(j,j<=3):
            if r<=end:continue
            assert l>=end
            yield l,r,g
orig=cert.panels
def verify(j,stage,m):
    cert.panels=lambda j0,cen:source(j0,stage,m)
    try:
        assert F(1,4)*(72+F(3,2)*58)**2+(144+29)**2<16*58**2
        return cert.verify(j,int(j<=3))
    finally:cert.panels=orig
if __name__=='__main__':
    if sys.argv[1]=='generate':generate(Path(sys.argv[2]))
    else:
        j=int(sys.argv[1]);stage=sys.argv[2];m=int(sys.argv[3])
        print(j,stage,m,*verify(j,stage,m))
