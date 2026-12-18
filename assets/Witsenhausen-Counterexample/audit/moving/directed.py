"""Instantiate the directed-radius movement kernel from the archived equations."""
from fractions import Fraction as F
import struct

def header(src):
    n=13 if 'lift13.txt' in src else 12
    return '''#include <cfenv>
#include <limits>
#include <cassert>
#include <cstdint>
#include "data.hpp"
#pragma STDC FENV_ACCESS ON
static_assert(std::numeric_limits<double>::is_iec559 && std::numeric_limits<double>::digits==53);
constexpr double pad=1e-270;
void start(){
  assert(fesetround(FE_UPWARD)==0);
  volatile double one=1, tiny=0x1p-54, least=0x1p-1074, half=0.5;
  assert(one+tiny>one && least*half==least);
  assert(feclearexcept(FE_ALL_EXCEPT)==0);
}
void finish(){
  assert(fegetround()==FE_UPWARD && !fetestexcept(FE_INVALID|FE_OVERFLOW|FE_DIVBYZERO));
  assert(fesetround(FE_TONEAREST)==0);
}
'''

def data(root,case,src):
    name=case[0]
    n=12 if name=='twelve' else 13
    arc={'local':'ext/extarc.txt','twelve':'phase/arc.txt','thirteen':'extrapolate/wide13.txt'}[name]
    def read(file):
        return src.read(file).decode('ascii').split()
    def rounded(values):
        for x in values:
            z=float(x)
            assert abs(x-F(z))<=abs(x)*F(1,2**53)
            assert not x or F('1e-100')<abs(x)<100
            yield z.hex()
    cs=read(arc)
    rs=read('phase/rule.txt')
    qs=read('phase/lift%d.txt'%n)
    assert len(cs)==21*(12*n+1) and len(rs)==96
    assert len(qs)==(660*120 if n==12 else 143)
    rows=[]
    for key,t in [('rule',rounded(F(int(x),10**82) for x in rs)),
                  ('arc',rounded(F(int(x),8*10**20) for x in cs)),
                  ('lift',(float(x).hex() for x in qs))]:
        rows.append('constexpr double src_'+key+'[]={'+','.join(t)+'};\n')
    (root/'data.hpp').write_text(''.join(rows))

def make(src):
    n=13 if 'lift13.txt' in src else 12
    begin=src.index(' ifstream rule(')
    end=src.index(' pol zph=',begin)
    s=src[:begin]+''' for(int j=0;j<NQ;j++){nodes[j]=src_rule[2*j];weights[j]=src_rule[2*j+1];}
'''+(''' int panel=min(659,int(theta*660/d));
 for(int i=0;i<12;i++)for(int j=0;j<8;j++)Q[i][j]=src_lift[panel*120+10*i+j+1];
''' if n==12 else ''' for(int i=0;i<13;i++)for(int j=0;j<11;j++)Q[i][j]=src_lift[11*i+j];
''')+src[end:]
    def rep(x,y,k=1):
        nonlocal s
        assert s.count(x)==k,(x,k,s.count(x))
        s=s.replace(x,y)
    rep('#include <cmath>',header(src)+'#include <cmath>')
    rep('double x;a>>x;x/=8e20;',f'double x=src_arc[i*{12*n+1}+j];')
    rep('assert(!a.fail());','')
    rep('constexpr double F=2e-13;', 'constexpr double F=1e-12;')
    rep('r+=F*(d+r);','r+=F*(d+r)+pad;')
    rep('w+=x.w;z+=x.z;', 'w=(w+x.w)*(1+2e-15)+pad;z=(z+x.z)*(1+2e-15)+pad;')
    rep('t.w=x.w*abs(a);t.z=x.z*abs(a);','t.w=x.w*abs(a)*(1+2e-15)+pad;t.z=x.z*abs(a)*(1+2e-15)+pad;')
    rep('(x.mag()-x.r)','(abs(x.a)+x.w+x.z)')
    rep('pl+=max(0.,r.A.a-r.A.dev());','pl=-((-pl)+min(0.,r.A.dev()-r.A.a));')
    rep('double den=max(pl,y.a-y.dev())*(1-1.e-10);', '''assert(y.a>1e-125 && y.mag()<1e50);
 double den=max(pl,-(y.dev()-y.a));''')
    rep('F*(x.mag()+t.mag()*y.mag()))/den;', 'F*(x.mag()+t.mag()*y.mag())+pad)/den;')
    rep('ex(S)*S*S*S/6;', '(1+1e-9)*ex(S)*S*S*S/6;')
    rep('t.r+=5e-11*t.mag();', 't.r+=1e-9*t.mag()+pad;')
    rep('sh.r+=1e-10;der.r+=1e-10;', 'sh.r+=1e-9;der.r+=1e-9;')
    rep('pol A[13],D[13],p,e0;', 'assert(lo<=hi);pol A[13],D[13],p,e0;')
    rep('pol T;','assert(best>0&&a>=lo&&a<=hi);pol T;')
    rep('2.e-7','6.e-7',3)
    rep('U[l][k]+=w*g[k]*a;', '''double wga=w*g[k]*a;
     R[l][k]+=1e-12*(abs(U[l][k])+abs(wga))+pad;
     U[l][k]+=wga;''')
    rep('))*abs(a);', '))*(abs(Q[i][l])/f[l]);')
    rep('sq(Q[i][k]/f[k])','sq(abs(Q[i][k])/f[k])')
    rep('assert(a.a-a.dev()>0);U[l][k]+=lo*(a.a-a.dev());','''double dl=-(a.dev()-a.a); assert(dl>0);
    U[l][k]=-((-U[l][k])+(-lo)*dl);''')
    rep('init(1);build();loop(h);check(h);', 'start(); init(1);build();loop(h);check(h);')
    rep('cout<<setprecision(9)<<theta','''finish();
 cout<<setprecision(17);
 for(int i=0;i<b;i++)cout<<pc[C[i]].a<<" "<<f[i]<<endl;
 for(int i=0;i<(b==8?12:13);i++){for(int j=0;j<b;j++)cout<<Q[i][j]<<" ";cout<<endl;}
 for(int i=0;i<b;i++){
   cout<<v[i];
   for(int j=0;j<b;j++)cout<<" "<<U[i][j]<<" "<<R[i][j]<<" "<<L[i][j];
   cout<<endl;
 }
 cout<<q2<<" "<<theta''')
    return s
