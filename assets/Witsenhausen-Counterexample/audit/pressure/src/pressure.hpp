#pragma once
// Pressure seen on one cut, in units of conditional mean displacement.
#include "directed.hpp"
namespace press100 {
using Box=Ival;

inline Box coeff(Box u,Box v,Box w,Box t){
   return mul(u,.5)+v*Box{-.083333333333334,.083333333333334}
      +w*Box{0,.010416666666667}+t*Box{-.001041666666667,.001041666666667};
}
// Taylor expansion at a packet mean with a single shared variance variable.

struct Packet {
   Box H[8]; double err[3],absolute[3],denhi; Box f;
};
Packet packet(Box x,double tol){
   Packet P;
   auto &H=P.H;
   Box y=widen(x,tol);H[0]={1,1};H[1]=y;
   for(int j=2;j<8;j++)H[j]=y*H[j-1]-mul(H[j-2],j-1);
   double u=mag(y);
   P.f=norm()*expx(-.5*sqr(x));
   P.denhi=au(1.,mu(.04400000001,au(au(expu(.5*u),-1.),-.5*u)));
   double E[3]={};
   for(int k=-20;k<20;k++){
     Box yr=y+Box{dd(k,40),du(k+1,40)};
     double b=expu(.5*au(mu(u,u),-sqr(yr).l));
     Box R[9]={{1,1},yr};
     for(int j=2;j<=8;j++)R[j]=yr*R[j-1]-mul(R[j-2],j-1);
     for(int j=6;j<=8;j++)E[j-6]=max(E[j-6],mu(b,mag(R[j])));
   }
   for(int j=0;j<3;j++){
      Box D=coeff(H[j+2],H[j+3],H[j+4],H[j+5]);
      P.err[j]=au(du(E[j],11520),1e-7);
      P.absolute[j]=au(mag(D),P.err[j]);
   }
   return P;
}
constexpr int NG=3950, mR=20, NR=181;

struct Entry { double lo,hi,al,ah,bl,bh,ab;};
Entry cache[NG][NR];
Box rates[NR], roots[NR];
constexpr int NAlpha=4;
struct Envelope {
    Box S[NAlpha+1]; double lip;
    Envelope(const Packet &a,const Packet &b,Box P,double cross){
       
       Box A[6],B[6];
       for(int j=2;j<6;j++){
           A[j]=a.H[j+1]*b.H[2]+a.H[j+2]*b.H[1];B[j]=P*a.H[j];
       }
       double extra=au(au(cross,mu(a.err[1],mag(b.H[2]))),au(mu(a.err[2],mag(b.H[1])),mu(a.err[0],mag(P))));
       Box d={dd(1.,max(a.denhi,b.denhi)),du(1.,.99449999999)};
       for(int r=0;r<=NAlpha;r++){
          Box U[6];
          for(int j=2;j<6;j++)U[j]=A[j]-mul(B[j],double(r)/NAlpha);
          S[r]=posp(widen(coeff(U[2],U[3],U[4],U[5]),extra),d);
       }
       lip=du(mu(mag(P),a.absolute[0]),.99449999999);
    }
    Box bound(Box q,double delta){
       double t=min(q.l,1.);
       delta=au(delta,au(q.h,-t));
       double u=t*NAlpha;int j=std::min(NAlpha-1,int(u));
       double y=u-j;
       return widen(posp(S[j],Ival(1.)-y)+mul(S[j+1],y),au(mu(lip,delta),1.e-6));
    }
};
void build(){
 for(int r=0;r<NR;r++){roots[r]=expx(ratd(r-mR,20));rates[r]=expx(ratd(r-mR,10));}
 std::vector<Packet> Z,T;
 // Keep ordinates lying within 14 units of each packet mean.
 for(int j=-700;j<=700;j++)Z.push_back(packet(ratd(j,50),1.e-10));
 for(int j=-7000;j<=7000;j++)T.push_back(packet(ratd(2*j+1,1000),.00100001));
 for(int i=0;i<NG;i++){
   auto* tab=cache[i];
   for(int j=-700;j<=700;j++){
     int k=i+2100-10*j;
     if(k< -7000 || k>=7000)continue;
     const auto &a=Z[j+700],&b=T[k+7000];
     Box P=a.H[1]*b.H[2]+a.H[2]*b.H[1];
     double cross=mu(.00550000001,au(mu(a.absolute[1],b.absolute[2]),mu(a.absolute[2],b.absolute[1])));
     Envelope A(a,b,P,cross),B(b,a,P,cross);
     double da=au(mu(.001001,au(mag(b.H[1]),.001)),1.e-7);
     Box fluct={ad(1.,-da),au(1.,mu(1.02,da))};
     P=posp(P,fluct);
     for(int r=0;r<NR;r++){
        Box pa=posp(rates[r],a.f),den=pa+b.f;
        auto scale=posp(a.f,b.f)/den;
        Box f=posp(A.bound(pa/den,.25*da),fluct);
        Box g=posp(B.bound(b.f/den,.25*da),fluct);
        auto &t=tab[r];
        auto accumulate=[&](double &lo,double &hi,Box x){
           Box y=posp(x,scale);
           lo=ad(lo,y.l);hi=au(hi,y.h);
        };
        accumulate(t.lo,t.hi,P);accumulate(t.al,t.ah,f);accumulate(t.bl,t.bh,g);
        t.ab=au(t.ab,mu(scale.h,au(mag(P),mu(.011000001,au(mag(f),mag(g))))));
     }
   }
   for(int r=0;r<NR;r++){
      auto &t=tab[r];Box f=mul(roots[r],.25);
      auto scale=[&](double &lo,double &hi){ Box y=posp({lo,hi},f);lo=y.l;hi=y.h;};
      scale(t.lo,t.hi);scale(t.al,t.ah);scale(t.bl,t.bh);t.ab=mu(t.ab,f.h);
      assert(t.ab>=0 && t.ab<1e6);
   }
 }
}
struct Ratio { double root; int k; double t;};
inline double logarithm(double a){
 int k=0;double m=std::frexp(a,&k),x=(m-1)/(m+1),s=0;
 for(int i=39;i>=1;i-=2)s=1./i+x*x*s;
 return k*.69314718055994530942+2*x*s;
}
Ratio index(double b,double j){
 assert(b>0 && j>0 && b*j>1e-8 && b*j<1e8 && b/j>.14 && b/j<7e6);
 double r=logarithm(b/j)*10.+mR;
 int k=(int)std::floor(r);assert(k>=0&&k+1<NR);return {squp(b*j),k,r-k};
}
inline double eval(Ratio e,int i,Bounds A,Bounds B,bool upper){
   auto bound=[&](const Entry &t){
     if(upper)return au(au(t.hi,mu(t.ah,t.ah>0?A.h:A.l)),au(mu(t.bh,t.bh>0?B.h:B.l),mu(.0004,t.ab)));
     return ad(ad(t.lo,md(t.al,t.al>0?A.l:A.h)),ad(md(t.bl,t.bl>0?B.l:B.h),-mu(.0004,t.ab)));
   };
   Ival a=bound(cache[i][e.k]),b=bound(cache[i][e.k+1]);
   Ival f=(1-Ival(e.t))*a+e.t*b;
   auto q=posp(f,{md(.99999999999,e.root),mu(1.00000000001,e.root)});
   return upper?q.h:q.l;
}
inline double remote(double D,double ratio){
 assert(D<30.);
 double t=au(D,1.);
 return mu(mu(8.840000001,mu(1.000000001,squp(ratio))),mu(expu(-md(D,D)/8),
     au(mu(au(mu(au(t,7),t),24),t),37)));
}
Bounds pressure(int i,Bounds b,Bounds q,double prior_gap,double next_gap,double pprev,double tail,Bounds va={0,.011},Bounds vb={0,.011}){
   double g=dd(2100+i,500);
   auto A=index(b.l,ad(1,-q.h)), B=index(b.h,au(1,-q.l));
   auto gap=[&](double a){return max(8.3999999999,ad(ad(g,max(4.1999999999,ad(a,-.5))),-.5));};
   double gapL=gap(prior_gap),gapR=gap(next_gap);
   double rh=au(au(remote(gapL,pprev),remote(ad(gapL,4.1999999999),du(1,tail))),remote(gapR,mu(b.h,q.h)));
   double w=au(.5,du(1.010000001,ad(g,-1.400000001))),t=ad(ad(g,-w),-.00400001);
   double coeff=mu(mu(au(du(2100+i,500),1.00501),au(b.h,au(1,-q.l))),mu(12.5,norm().h));
   double loss=mu(mu(coeff,1.451001),mu(expu(-md(t,t)/2),au(1,mu(.04410001,expu(.5*t)))));
   double x=ad(g,-1.2610001);
   double err=mu(coeff,mu(au(x,du(2,x)),expu(-md(x,x)/2)));
   double z=ad(min(gapL,gapR),-.1310001);
   double debit=z>=22?1.e-50:du(mu(mu(25.01,au(mu(z,z),3)),mu(norm().h,expu(-md(z,z)*.5))),tail);
   double pad=4.e-5*(1.+B.root)+4.e-7*(loss+err+debit+rh);
   return {ad(ad(ad(ad(eval(A,i,va,vb,false),-err),-loss),-debit),-pad),
           au(au(au(eval(B,i,va,vb,true),err),rh),pad)};
}
} // press100
