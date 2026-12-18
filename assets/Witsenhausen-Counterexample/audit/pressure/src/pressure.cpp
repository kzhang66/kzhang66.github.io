#include <algorithm>
#include <cassert>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <array>
using namespace std;
struct Bounds { double l,h; };
#include "pressure.hpp"
constexpr double eps=4.e-7;
inline Bounds add(Bounds a,Bounds b){return {ad(ad(a.l,b.l),-eps),au(au(a.h,b.h),eps)};}
inline Bounds sub(Bounds a,Bounds b){return {ad(ad(a.l,-b.h),-eps),au(au(a.h,-b.l),eps)};}
inline Bounds posmul(Bounds a,Bounds b){
 assert(a.l>=0 && b.l>=0);return {ad(md(a.l,b.l),-eps),au(mu(a.h,b.h),eps)};
}
inline Bounds half(Bounds a){return {.5*a.l,.5*a.h};}
inline Bounds inter(Bounds a,Bounds b){return {max(a.l,b.l),min(a.h,b.h)};}
inline Bounds hull(Bounds a,Bounds b){return {min(a.l,b.l),max(a.h,b.h)};}
inline bool empty(Bounds a){return a.h<a.l;}
constexpr int QK=1000,QMAX=48;
Ival probs[QMAX*QK+1],excess[QMAX*QK+1],dens[QMAX*QK+1];
Ival QI(int k){assert(abs(k)<=QMAX*QK);return k<0?1-probs[-k]:probs[k];}
Ival fI(int k){assert(abs(k)<=QMAX*QK);return dens[abs(k)];}
double Q(int k){return QI(k).l;}
void buildsource(){
 Ival sum=0;
 auto f=[](Ival x){return expx(-sqr(x)/50)*norm()/5;};
 for(int i=74999;i>=0;i--){
    Ival x=ratd(i,1000),p=f(x);
    sum=sum+(p+4*f(ratd(2*i+1,2000))+f(ratd(i+1,1000)))/6000;
    if(i<=QMAX*QK){
        probs[i]=sum*Ival(.99999999999,1.00000000001);
        dens[i]=p;excess[i]=25*p/probs[i]-x;
    }
 }
}
int down(double x){return int(floor(ad(md(x,QK),-1e-6)));}
int up(double x){return int(ceil(au(mu(x,QK),1e-6)));}
Ival exc(int k){assert(k>=0 && k<=QMAX*QK); return excess[k];}
Bounds tau(Bounds c){return {ad(exc(up(c.h)).l,-4.e-6),au(exc(max(down(c.l),0)).h,4.e-6)};}
Bounds bval(Bounds c,Bounds L){
 auto fn=[](int k,int i){return QI(k-i)/QI(k)-1;};
 return {max(0.,md(fn(down(c.l),down(L.l)).l,.9999999)-1.e-9),mu(fn(up(c.h),up(L.h)).h,1.0000001)+1.e-9};
}
Bounds qval(Bounds c,Bounds R){
 auto fn=[](int k,int i){return QI(k+i)/QI(k);};
 return {md(fn(up(c.h),up(R.h)).l,.9999999),mu(fn(down(c.l),down(R.l)).h,1.0000001)};
}
Ival massLR(int l,int r){return l+r<0?QI(-r)-QI(-l):QI(l)-QI(r);}
Ival mean_end(int c,int L){return ratd(c,1000)-25*(fI(c-L)-fI(c))/massLR(c-L,c);}
Ival packetvar(int c,int L){
 int l=c-L;
 Ival a=fI(l),b=fI(c),p=massLR(l,c);
 Ival m=25*(a-b)/p;
 return 25+ratd(1,40)*(l*a-c*b)/p-sqr(m);
}
Bounds variance(Bounds c,Bounds L){
 int a=down(c.l),b=up(c.h),l=down(L.l),r=up(L.h);assert(r<=11870);
 int m=clamp(r/2,a,b);
 double lo=min(packetvar(a,l).l,packetvar(b,l).l),hi=max(packetvar(m,r).h,packetvar(min(m+1,b),r).h);
 return {max(0.,md(ad(lo,-.003),.000440999999)),min(.011,mu(au(hi,.003),.001764000001))};
}

#include "tie100.hpp"
constexpr int Grid=80,N=34*Grid+Grid/2;
constexpr Bounds baseL{2.0499999999,6.0100000001},baseR{1.8999999999,6.3200000001},basegap{4.1999999999,12.1000000001},basewidth{4.1999999999,11.8600000001};
struct Data{Bounds g,e,dl,dr,L,R;};
Data base={basegap,{-2.2000000001,2.2000000001},baseL,baseR,basewidth,basewidth};
Data vac={{1e20,-1e20},{1e20,-1e20},{1e20,-1e20},{1e20,-1e20},{1e20,-1e20},{1e20,-1e20}};
Data combine(Data a,Data b){return {hull(a.g,b.g),hull(a.e,b.e),hull(a.dl,b.dl),hull(a.dr,b.dr),hull(a.L,b.L),hull(a.R,b.R)};}
Data flip(Data a){return {a.g,{-a.e.h,-a.e.l},a.dr,a.dl,a.R,a.L};}
Data data1[N],next1[N];
Data get(Bounds c){assert(c.l>=-60.1 && c.l<=60.1 && c.h>=-60.1 && c.h<=60.1);
 int l=int(floor(ad(md(c.l,Grid),-eps))),h=int(floor(au(mu(c.h,Grid),eps)));
 Data d=vac;
 for(int j=max(-N,l);j<=min(N-1,h);j++)d=combine(d,j<0?flip(data1[-j-1]):data1[j]);
 if(l< -N)d=combine(d,flip(base));
 if(h>=N)d=combine(d,base);
 return d;
}
Data step(Bounds c,Data m,int iter){
 if(empty(m.g))return vac;
 Bounds cp=sub(c,m.L),cn=add(c,m.R);
 Data prev=get(cp),nxt=get(cn);
 m.L=inter(m.L,add(m.dl,prev.dr));
 m.R=inter(m.R,add(m.dr,nxt.dl));
 if(empty(m.L)||empty(m.R))return vac;
 cp=sub(c,m.L); cn=add(c,m.R);
 prev=get(cp);nxt=get(cn);
 auto b=bval(c,m.L),q=qval(c,m.R);
 auto bp=bval(cp,prev.L);
 Bounds qp={dd(1,au(1,b.h)),du(1,ad(1,b.l))};
 Bounds bn={ad(dd(1,q.h),-1.),au(du(1,q.l),-1.)};
 bool full=c.h<=21;
 auto qn=full?qval(cn,nxt.R):Bounds{0,1};
 auto gn=full?nxt.g:Bounds{0,1e30};
 auto tau0=tau(c);
 // Terminal bound at t>=8.4. Upper addition ≤2*(25/8.4)+sqrt(6).
 Bounds source;
 if(full){
   // t-m3 is dl at the next-next cut, not dr at the next cut.
   auto n2=get(add(cn,nxt.R));
   Bounds rem=posmul(qn,add(n2.dl,{1.8999999999,14.6000000001}));
   source=sub(posmul(q,add(gn,rem)),tau0);
 } else source=sub(posmul(q,add(nxt.dl,{1.8999999999,14.6000000001})),tau0);
 double prior=mu(bp.h,au(1.,b.h)),tail=md(Q(up(c.h)),.9999999);
 Bounds va=variance(c,m.L),vb=variance({-c.h,-c.l},m.R);
 Data out=vac;
 for(int i=max(0,int(floor((m.g.l-4.2)*500-1e-6)));i<=min(press100::NG-1,int(floor((m.g.h-4.2)*500+1e-6)));i++){
    Bounds g=inter(m.g,{ad(dd(2100+i,500),-1.e-9),au(du(2101+i,500),1.e-9)});
    if(empty(g))continue;
    Bounds h=half(g);
    auto P=press100::pressure(i,b,q,prev.g.l,gn.l,prior,tail,va,vb);
    Bounds e=inter(m.e,sub(add(h,source),P));
    e=inter(e,sub(m.dl,h));e=inter(e,sub(h,m.dr));
    if(empty(e))continue;
    e=inter(e,tie100(c,g,b,q,prev.g,bp,qp,gn,bn,qn,m.L,m.R,va,vb,iter>=10));
    if(empty(e))continue;
    Bounds dl=inter(m.dl,add(h,e)),dr=inter(m.dr,sub(h,e));
    auto L=inter(m.L,add(prev.dr,dl)),R=inter(m.R,add(nxt.dl,dr));
    if(empty(L)||empty(R))continue;
    if(iter<12){out=combine(out,{g,e,dl,dr,L,R});continue;}
    // Subdivide the offset and propagate through its two source cuts.
    int T=int(ceil((e.h-e.l)/.005))+1;
    for(int j=0;j<T;j++){
       Bounds ee={ad(ad(e.l,dd(md(j,ad(e.h,-e.l)),T)),-1.e-9),au(au(e.l,du(mu(j+1,au(e.h,-e.l)),T)),1.e-9)};
       Bounds pl=inter(dl,add(h,ee)),pr=inter(dr,sub(h,ee));
       auto U=inter(L,add(prev.dr,pl)),V=inter(R,add(nxt.dl,pr));
       if(empty(U)||empty(V)||empty(pl)||empty(pr))continue;
       auto C=bval(c,U),D=qval(c,V);
       auto press=press100::pressure(i,C,D,prev.g.l,gn.l,prior,tail,va,vb);
       Bounds tailpiece=add(nxt.dl,{1.8999999999,14.6000000001});
       if(full){
          auto n2=get(add(cn,nxt.R));
          Bounds rem=add(n2.dl,{1.8999999999,14.6000000001});
          if(c.h<=10){
             auto q2=qval(add(cn,nxt.R),n2.R);
             rem=add(n2.g,posmul(q2,{3.8999999999,21.}));
          }
          tailpiece=add(gn,posmul(qn,rem));
       }
       auto score=sub(add(pr,posmul(D,tailpiece)),tau0);
       if(iter==19 && c.l<=32.3600001 && c.h>=27.5499999 && !empty(inter(score,press)))assert(i<=1989);
       if(!empty(inter(score,press)))
          out=combine(out,{g,ee,pl,pr,U,V});
    }
 }
 return out;
}
#include "capture.hpp"
#include "fixed.hpp"
#include "terminal.hpp"

int main(){
 setup();setvbuf(stdout,nullptr,_IOLBF,0);
 press100::build();

 buildsource();
 printf("pressure and source ready\n");
 for(int i=0;i<N;i++){
   data1[i]=base;
   if(i<516)data1[i]={{5.8429999999,7.5720000001},{-.5350000001,.5350000001},{2.5199999999,4.3250000001},{2.5199999999,4.3250000001},{5.1499999999,8.3000000001},{5.1499999999,8.3000000001}};
 }
 for(int k=0;k<17;k++){
    fprintf(stderr,"pass %d\n",k+1);
   for(int i=0;i<N;i++){
     next1[i]=step({dd(i,Grid),du(i+1,Grid)},data1[i],k);
     if(empty(next1[i].g)){printf("empty k=%d c=%.2f\n",k,i*1./Grid);exit(1);}
   }
   copy(next1,next1+N,data1);
 }

 // Further enclosure passes. Follow exact nominal source and gap bins,
 // then use unions if a query spans more than one bin.
 for(int k=17;k<20;k++){
   fprintf(stderr,"pass %d\n",k+1);const int S=k==19?5:1;
   for(int i=0;i<N;i++){
      Data broad=vac;
      for(int m=0;m<S;m++){
         Bounds c={dd(i*S+m,Grid*S),du(i*S+m+1,Grid*S)};
         broad=combine(broad,step(c,data1[i],k));
      }
      assert(!empty(broad.g));next1[i]=broad;
   }
   copy(next1,next1+N,data1);
 }
 puts("Final 20-pass hulls (rounded diagnostics only)");
 for(int j=0;j<7;j++){
    int l=j*5*Grid,h=min(N,l+5*Grid);
    Data d=vac;
    for(int i=l;i<h;i++)d=combine(d,data1[i]);
    const double gl[]={6.4,6.50,6.66,6.89,7.19,7.50,7.85},gh[]={6.63,6.77,7.01,7.31,7.67,8.02,8.37};
    const double el[]={-.04,-.01,.01,.01,.01,0.,-.02},eh[]={.08,.12,.14,.16,.23,.23,.24};
    assert(d.g.l>gl[j]+.000001 && d.g.h<gh[j]-.000001 && d.e.l>el[j]+.000001 && d.e.h<eh[j]-.000001);
    assert(d.L.h<8.34999);
    if(j>=4)assert(d.dr.l>3.47001 && d.dr.h<4.14999 && d.R.l>5.60001);
    if(j==6)assert(d.R.l>5.80001);
    printf("REGION %.1f-%.1f g=[%.7f %.7f] e=[%.7f %.7f] dl=[%.7f %.7f] dr=[%.7f %.7f] L=[%.7f %.7f] R=[%.7f %.7f]\n",1.*l/Grid,1.*h/Grid,d.g.l,d.g.h,d.e.l,d.e.h,d.dl.l,d.dl.h,d.dr.l,d.dr.h,d.L.l,d.L.h,d.R.l,d.R.h);
 }
 for(int l=0;l<12;l++){
   double delta=1.e6,ds=1.e6;
   for(int i=l*Grid;i<24*Grid;i++){
      auto d=data1[i];auto z=get(add({dd(i,Grid),du(i+1,Grid)},d.R));
      delta=min(delta,ad(z.g.l,-d.g.h));
      ds=min(ds,ad(d.R.l,-d.L.h));
   }
   if(l==2)assert(delta>.02001);
   if(l==10)assert(delta>.23001 && ds>.00001);
   printf("from %d mean gaps increase by at least %.6f cut spacings by %.6f\n",l,delta,ds);
 }
 for(auto cut:{Bounds{20.,25.},Bounds{23.5,34.5-1.e-7},Bounds{27.55,32.36},Bounds{31.59,32.36},Bounds{24.06,24.28},Bounds{23.5,32.47}}){
    auto z=get(cut);
    printf("extra %.4f to %.4f g=[%.7f,%.7f] dr=[%.7f,%.7f] L=[%.7f,%.7f] R=[%.7f,%.7f]\n",cut.l,cut.h,z.g.l,z.g.h,z.dr.l,z.dr.h,z.L.l,z.L.h,z.R.l,z.R.h);
 }
 auto pinned=get({31.899999999,32.040000001});
 printf("pinned [31.90,32.04] g=[%.8f,%.8f] dr=[%.8f,%.8f]\n",pinned.g.l,pinned.g.h,pinned.dr.l,pinned.dr.h);
 assert(pinned.g.l>7.99001 && get({31.59,32.36}).R.l>5.80001 && pinned.g.h<8.15299 && pinned.dr.h<4.02899);
 fflush(stdout);
 auto E=get({20.,25.}),F=get({27.55,32.36}),G=get({31.59,32.36}),A=get({24.06,24.28}),B=get({23.5,32.47});
 assert(E.g.l>7.190001 && E.g.h<7.669999 && E.dr.l>3.470001 && E.dr.h<3.769999);
 assert(F.g.l>7.690001 && F.g.h<8.180000002 && F.dr.l>3.677001 && F.dr.h<4.044999);
 assert(G.g.l>7.970001 && G.g.h<8.180000002 && G.dr.l>3.819001 && G.dr.h<4.044999);
 assert(A.R.l>7.600001 && A.R.h<8.019999 && A.dr.l>3.585001 && A.dr.h<3.734999);
 assert(B.R.h<10.059999 && B.dr.l>3.47001);
 auto C=get({31.459999999,32.560000001});
 assert(C.g.l>7.85001);
 puts("Checks on closed intervals: d_r>3.47 on [23.5,32.47] and g>7.85 on [31.46,32.56]");
 

 capture(true);capture(false);
fixed();halfchecks();
terminal(31.59,32.36,39.65);terminal(31.87,32.08,39.93);
 assert((_mm_getcsr()&0xe040)==0x4000);puts("PASS directed pressure propagation");

}
