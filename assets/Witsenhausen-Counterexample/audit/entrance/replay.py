"""Run guarded C100 physical-source localization checks, including phase registration.
Usage: python3 replay.py PATH_TO_P100; needs g++ and NumPy. No external data.
Uses source from PATH_TO_P100 without modifying it; all C++ changes made in temp.
"""
from pathlib import Path
from tempfile import TemporaryDirectory
from subprocess import run
import os,sys
os.environ.update(OPENBLAS_NUM_THREADS='1',OMP_NUM_THREADS='1',PYTHONDONTWRITEBYTECODE='1')
P=Path(sys.argv[1]).resolve()
if '--skip-outer' not in sys.argv:
    for name in ('width','upper'):
        run([sys.executable,'-B',str(P/'outer'/(name+'.py'))],check=True)
with TemporaryDirectory() as tmp:
    root=Path(tmp)
    def patch(name,*edits):
        src=(P/'rank'/name).read_text()
        for old,new in edits:
            if old not in src: raise ValueError((name,old))
            src=src.replace(old,new)
        (root/name).write_text(src)
    patch('fixed.hpp',
          ('printf("INWARD=', '''assert(maxW<.42999 && minD>5.83001);
    assert(M[0]<.45999 && M[1]<.53999 && M[2]<.88999 && M[3]<1.91999);
    printf("INWARD='''))
    patch('pressure.hpp',('double pad=1.e-5*(1.+B.root)+1.e-7','double pad=4.e-5*(1.+B.root)+4.e-7'),('.0010000001','.00100001'))
    patch('tie100.hpp',('b[j]-.000001','b[j]-.000004'),('a[j]+.000069','a[j]+.000072'),('-.000001;','-.000004;'),('+.000001;','+.000004;'))
    patch('sharp.hpp',
          ('int i=int(g.l*I-.00001),j=int(g.h*I+.00001);',
           'if(g.l<6.14 || g.h>8.56)return orig; int i=int(g.l*I-.00001),j=int(g.h*I+.00001);'),
          ('up[j]+.000061','up[j]+.000064'),('lw[j]-.000001','lw[j]-.000004'))
    patch('terminal.hpp',('-.00002*(1+ratio.root)','-.00008*(1+ratio.root)'),
          ('double g=4.2+l*.002;', 'double g=4.2+l*.002;assert(d1+delta<g+.08999);'))
    patch('capture.hpp',
          ('k<4;k++)for(int i=3','k<4&&ok;k++)for(int i=3'),
          ('it<4;it++)rad','it<4&&!empty(rad);it++)rad'),
          ('double highphase=', 'double right_region=0, left_amin=100, amax=0; int accepted=0; double highphase='),
          ('mcut=max(mcut,C[6].h);','''mcut=max(mcut,C[6].h);accepted++;
    assert(C[6].h<3.34860);
    left_amin=min({left_amin,-C[2].h,C[10].l});
    amax=max({amax,-C[2].l,C[10].h});'''),
          ('if(!empty(region))last=region.l;', '''if(!empty(region)){
             last=region.l;
             if(side)right_region++;
          }'''),
          ('printf("conditional ','''printf("accepted=%d right_regions=%.0f |a2|,a10 in [%.9f,%.9f]\\n",accepted,right_region,left_amin,amax);
 printf("conditional '''),
          ('um[i],dv[i]);', '''um[i],dv[i]);
 fflush(stdout);
 assert(accepted>0 && right_region==0 && left_amin>23.90 && amax<32.36);
 assert(mcut<3.34701);
 const double ec[]={.058,.15,.212,.29,.414},pc[]={.148,.212,.274,.363},uc[]={.235,.30,.375,.476},lc[]={.15,.13,.177,.24};
 const double best[]={.365,.258,.194,.139,1,.139,.194,.256,.359};
 for(int i=2;i<=10;i++){
    assert(er[i]<ec[abs(i-6)]-.000001);
    if(!clipped && i!=6)assert(er[i]<best[i-2]-.000001);
    if(i<10){
        int k=max(5-i,i-6);
        assert(um[i]<uc[k]-.000001 && eu[i]<pc[k]-.000001 && dv[i]<lc[k]-.000001);
        if(!clipped)assert(um[i]<.425999);
    }
 }
 if(!clipped){
    assert(conditional<.302999 && conditional2<.279999);
    assert(highphase<34.49999 && max(outerlower,outerupper)<.429999);
    assert(miss[0]<.459999 && max(rd[0],rd[1])<.122999 && max(sd[0],sd[1])<.330999);
 }'''))
    patch('pressure.cpp',
        ('Data get(Bounds c){','Data get(Bounds c){assert(c.l>=-60.1 && c.l<=60.1 && c.h>=-60.1 && c.h<=60.1);'),
        ('eps=1.e-7','eps=4.e-7'),('1.e-6,exc','4.e-6,exc'),('0))+1.e-6','0))+4.e-6'),
        ('assert(k<=QMAX*QK); return k<0 ? 25*(press100::pi0/5)/Q(k)-double(k)/QK : excess[k];','assert(k>=0 && k<=QMAX*QK); return excess[k];'),
        ('if(!empty(inter(score,press)))','''if(iter==19 && c.l<=32.3600001 && c.h>=27.5499999 && !empty(inter(score,press)))assert(i<=1989);
       if(!empty(inter(score,press)))'''),
        (' for(int j=0;j<7;j++){','''
 // Further enclosure passes. Follow exact nominal source and gap bins,
 // then use unions if a query spans more than one bin.
 for(int k=17;k<20;k++){
   const int S=k==19?5:1;
   for(int i=0;i<N;i++){
      Data broad=vac;
      for(int m=0;m<S;m++){
         Bounds c={(i*S+m)*1./(Grid*S),(i*S+m+1)*1./(Grid*S)};
         broad=combine(broad,step(c,data1[i],k));
      }
      assert(!empty(broad.g));next1[i]=broad;
   }
   copy(next1,next1+N,data1);
 }
 for(int j=0;j<7;j++){'''),
        ('printf("REGION ','''const double gl[]={6.4,6.50,6.66,6.89,7.19,7.50,7.85},gh[]={6.63,6.77,7.01,7.31,7.67,8.02,8.37};
    const double el[]={-.04,-.01,.01,.01,.01,0.,-.02},eh[]={.08,.12,.14,.16,.23,.23,.24};
    assert(d.g.l>gl[j]+.000001 && d.g.h<gh[j]-.000001 && d.e.l>el[j]+.000001 && d.e.h<eh[j]-.000001);
    assert(d.L.h<8.34999);
    if(j>=4)assert(d.dr.h<4.14999 && d.R.l>5.60001);
    if(j==6)assert(d.R.l>5.80001);
    printf("REGION '''),
        ('printf("from %d ','''if(l==2)assert(delta>.02001);
   if(l==10)assert(delta>.23001 && ds>.00001);
   printf("from %d '''),
        ('capture(true);capture(false);','''fflush(stdout);
 auto E=get({20.,25.}),F=get({27.55,32.36}),G=get({31.59,32.36}),A=get({24.06,24.28}),B=get({23.5,32.47});
 assert(E.g.l>7.190001 && E.g.h<7.669999 && E.dr.l>3.470001 && E.dr.h<3.769999);
 assert(F.g.l>7.690001 && F.g.h<8.180000002 && F.dr.l>3.677001 && F.dr.h<4.044999);
 assert(G.g.l>7.970001 && G.g.h<8.180000002 && G.dr.l>3.819001 && G.dr.h<4.044999);
 assert(A.R.l>7.600001 && A.R.h<8.019999 && A.dr.l>3.585001 && A.dr.h<3.734999);
 assert(B.R.h<10.059999);
 capture(true);capture(false);'''))
    exe=root/'guard'
    run(['g++','-std=c++17','-O3','-fno-fast-math','-ffp-contract=off','-fsanitize=float-cast-overflow','-fno-sanitize-recover=all','-D_GLIBCXX_ASSERTIONS','-o',str(exe),str(root/'pressure.cpp')],check=True)
    run([str(exe)],cwd=P,check=True)
    print('PASS: pressure, phase, terminal and outer comparisons')
