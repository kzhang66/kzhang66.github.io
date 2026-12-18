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
#include "tie100.hpp"
constexpr double eps=1.e-7;
inline Bounds add(Bounds a,Bounds b){return {a.l+b.l-eps,a.h+b.h+eps};}
inline Bounds sub(Bounds a,Bounds b){return {a.l-b.h-eps,a.h-b.l+eps};}
inline Bounds posmul(Bounds a,Bounds b){return {a.l*b.l-eps,a.h*b.h+eps};}
inline Bounds half(Bounds a){return {.5*a.l,.5*a.h};}
inline Bounds inter(Bounds a,Bounds b){return {max(a.l,b.l),min(a.h,b.h)};}
inline Bounds hull(Bounds a,Bounds b){return {min(a.l,b.l),max(a.h,b.h)};}
inline bool empty(Bounds a){return a.h<a.l;}
constexpr int QK=1000,QMAX=48;
double probs[QMAX*QK+1],excess[QMAX*QK+1];
void buildsource(){
 double sum=0;
 for(int i=75000;i>=0;i--){
    auto f=[](double x){return press100::ex(-x*x/50.);};
    double x=i*.001;
    sum+=.001*(f(x)+4*f(x+.0005)+f(x+.001))/6.;
    if(i<=QMAX*QK){probs[i]=sum*(press100::pi0/5);excess[i]=25*f(x)/sum-x;}
 }
}
int down(double x){return int(floor(x*QK-1e-6));}
int up(double x){return int(ceil(x*QK+1e-6));}
double Q(int k){assert(abs(k)<=QMAX*QK);return (k<0?1-probs[-k]:probs[k]);}
double exc(int k){assert(k<=QMAX*QK); return k<0 ? 25*(press100::pi0/5)/Q(k)-double(k)/QK : excess[k];}
Bounds tau(Bounds c){return {exc(up(c.h))-1.e-6,exc(max(down(c.l),0))+1.e-6};}
Bounds bval(Bounds c,Bounds L){
 auto fn=[](int k,int i){return Q(k-i)/Q(k)-1;};
 return {max(0.,fn(down(c.l),down(L.l))*.9999999-1.e-9),fn(up(c.h),up(L.h))*1.0000001+1.e-9};
}
Bounds qval(Bounds c,Bounds R){
 auto fn=[](int k,int i){return Q(k+i)/Q(k);};
 return {fn(up(c.h),up(R.h))*.9999999,fn(down(c.l),down(R.l))*1.0000001};
}
double packetvar(int c,int L){
 int l=c-L;
 auto f=[](int i){return press100::pi0/5*press100::ex((i*.001)*(-i*.001)/50);};
 double a=f(l),b=f(c),p=l+c<0?Q(-c)-Q(-l):Q(l)-Q(c);
 double mu=25*(a-b)/p;
 return 25+.025*(l*a-c*b)/p-mu*mu;
}
Bounds variance(Bounds c,Bounds L){
 int a=down(c.l),b=up(c.h),l=down(L.l),r=up(L.h);
 int m=clamp(r/2,a,b);
 double lo=min(packetvar(a,l),packetvar(b,l)),hi=max(packetvar(m,r),packetvar(min(m+1,b),r));
 return {max(0.,(lo-.003)*.021*.021),min(.011,(hi+.003)*.042*.042)};
}
constexpr int Grid=80,N=34*Grid+Grid/2;
constexpr Bounds baseL{2.05,6.01},baseR{1.9,6.32},basegap{4.2,12.1},basewidth{4.2,11.86};
struct Data{Bounds g,e,dl,dr,L,R;};
Data base={basegap,{-2.2,2.2},baseL,baseR,basewidth,basewidth};
Data vac={{1e20,-1e20},{1e20,-1e20},{1e20,-1e20},{1e20,-1e20},{1e20,-1e20},{1e20,-1e20}};
Data combine(Data a,Data b){return {hull(a.g,b.g),hull(a.e,b.e),hull(a.dl,b.dl),hull(a.dr,b.dr),hull(a.L,b.L),hull(a.R,b.R)};}
Data flip(Data a){return {a.g,{-a.e.h,-a.e.l},a.dr,a.dl,a.R,a.L};}
Data data1[N],next1[N];
Data get(Bounds c){
 int l=int(floor(c.l*Grid-eps)),h=int(floor(c.h*Grid+eps));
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
 Bounds qp={1/(1+b.h)-1e-13,1/(1+b.l)+1e-13};
 Bounds bn={1/q.h-1.-1e-9,1/q.l-1.+1e-9};
 bool full=c.h<=21;
 auto qn=full?qval(cn,nxt.R):Bounds{0,1};
 auto gn=full?nxt.g:Bounds{0,1e30};
 auto tau0=tau(c);
 // Terminal bound at t>=8.4. Upper addition ≤2*(25/8.4)+sqrt(6).
 Bounds source;
 if(full){
   // t-m3 is dl at the next-next cut, not dr at the next cut.
   auto n2=get(add(cn,nxt.R));
   Bounds rem=posmul(qn,add(n2.dl,{1.90,14.6}));
   source=sub(posmul(q,add(gn,rem)),tau0);
 } else source=sub(posmul(q,add(nxt.dl,{1.90,14.6})),tau0);
 double prior=bp.h*(1.+b.h),tail=Q(up(c.h))*.9999999;
 Bounds va=variance(c,m.L),vb=variance({-c.h,-c.l},m.R);
 Data out=vac;
 for(int i=max(0,int(floor((m.g.l-4.2)*500-1e-6)));i<=min(press100::NG-1,int(floor((m.g.h-4.2)*500+1e-6)));i++){
    Bounds g=inter(m.g,{4.2+.002*i-1.e-9,4.202+.002*i+1.e-9});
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
       Bounds ee={e.l+j*(e.h-e.l)/T-1.e-9,e.l+(j+1)*(e.h-e.l)/T+1.e-9};
       Bounds pl=inter(dl,add(h,ee)),pr=inter(dr,sub(h,ee));
       auto U=inter(L,add(prev.dr,pl)),V=inter(R,add(nxt.dl,pr));
       if(empty(U)||empty(V)||empty(pl)||empty(pr))continue;
       auto C=bval(c,U),D=qval(c,V);
       auto press=press100::pressure(i,C,D,prev.g.l,gn.l,prior,tail,va,vb);
       Bounds tailpiece=add(nxt.dl,{1.90,14.6});
       if(full){
          auto n2=get(add(cn,nxt.R));
          Bounds rem=add(n2.dl,{1.90,14.6});
          if(c.h<=10){
             auto q2=qval(add(cn,nxt.R),n2.R);
             rem=add(n2.g,posmul(q2,{3.90,21.}));
          }
          tailpiece=add(gn,posmul(qn,rem));
       }
       auto score=sub(add(pr,posmul(D,tailpiece)),tau0);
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
 press100::build();buildsource();
 for(int i=0;i<N;i++){
   data1[i]=base;
   if(i<6.45*Grid)data1[i]={{5.843,7.572},{-.535,.535},{2.52,4.325},{2.52,4.325},{5.15,8.3},{5.15,8.3}};
 }
 for(int k=0;k<17;k++){
   for(int i=0;i<N;i++){
     next1[i]=step({i*1./Grid,(i+1.)/Grid},data1[i],k);
     if(empty(next1[i].g)){printf("empty k=%d c=%.2f\n",k,i*1./Grid);exit(1);}
   }
   copy(next1,next1+N,data1);
   if(k==0||k==2||k==9||k==16){
   printf("iteration %d\n",k);
   for(int i=0;i<N;i+=(k==16?Grid:5*Grid)){
     auto d=data1[i];
     printf("c=%5.2f g=[%.3f %.3f] e=[%6.3f %6.3f] dl=[%.3f %.3f] dr=[%.3f %.3f] L=[%.3f %.3f] R=[%.3f %.3f]\n",i*1./Grid,d.g.l,d.g.h,d.e.l,d.e.h,d.dl.l,d.dl.h,d.dr.l,d.dr.h,d.L.l,d.L.h,d.R.l,d.R.h);
   }}
 }
 for(int j=0;j<7;j++){
    int l=j*5*Grid,h=min(N,l+5*Grid);
    Data d=vac;
    for(int i=l;i<h;i++)d=combine(d,data1[i]);
    printf("REGION %.1f-%.1f g=[%.7f %.7f] e=[%.7f %.7f] dl=[%.7f %.7f] dr=[%.7f %.7f] L=[%.7f %.7f] R=[%.7f %.7f]\n",1.*l/Grid,1.*h/Grid,d.g.l,d.g.h,d.e.l,d.e.h,d.dl.l,d.dl.h,d.dr.l,d.dr.h,d.L.l,d.L.h,d.R.l,d.R.h);
 }
 for(int l=0;l<12;l++){
   double delta=1.e6,ds=1.e6;
   for(int i=l*Grid;i<24*Grid;i++){
      auto d=data1[i];auto z=get(add({i*1./Grid,(i+1.)/Grid},d.R));
      delta=min(delta,z.g.l-d.g.h);
      ds=min(ds,d.R.l-d.L.h);
   }
   printf("from %d mean gaps increase by at least %.6f cut spacings by %.6f\n",l,delta,ds);
 }
 for(auto cut:{Bounds{20.,25.},Bounds{23.5,34.5-1.e-7},Bounds{27.55,32.36},Bounds{31.59,32.36},Bounds{24.06,24.28},Bounds{23.5,32.47}}){
    auto z=get(cut);
    printf("extra %.4f to %.4f g=[%.7f,%.7f] dr=[%.7f,%.7f] L=[%.7f,%.7f] R=[%.7f,%.7f]\n",cut.l,cut.h,z.g.l,z.g.h,z.dr.l,z.dr.h,z.L.l,z.L.h,z.R.l,z.R.h);
 }
 auto pinned=get({31.90,32.04});
 printf("pinned [31.90,32.04] g=[%.8f,%.8f] dr=[%.8f,%.8f]\n",pinned.g.l,pinned.g.h,pinned.dr.l,pinned.dr.h);
 assert(pinned.g.l>7.99 && get({31.59,32.36}).R.l>5.8 && pinned.g.h<8.153 && pinned.dr.h<4.029);
 capture(true);capture(false);
fixed();halfchecks();
terminal(31.59,32.36,39.65);terminal(31.87,32.08,39.93);

}
