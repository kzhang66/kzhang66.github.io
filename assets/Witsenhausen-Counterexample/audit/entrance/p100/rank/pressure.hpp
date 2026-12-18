#pragma once
// Pressure seen on one cut, in units of conditional mean displacement.
namespace press100 {
constexpr double pi0=.398942280401432678;
inline double ex(double x){
   x*=1./2048; double y=1.;
   for(int k=16;k>0;--k)y=1.+y*x/k;
   for(int k=0;k<11;k++)y*=y;
   return y;
}
struct Box { double l,h; };
inline Box operator*(Box a,Box b){
  double p=a.l*b.l,q=a.l*b.h,r=a.h*b.l,t=a.h*b.h;
  return {std::min(std::min(p,q),std::min(r,t)), std::max(std::max(p,q),std::max(r,t))};
}
inline Box operator-(Box a, Box b){return {a.l-b.h,a.h-b.l};}
inline Box operator+(Box a, Box b){return {a.l+b.l,a.h+b.h};}
inline Box widen(Box a,double d){return {a.l-d,a.h+d};}
inline Box mul(Box a,double d){return {a.l*d,a.h*d};}
// Taylor expansion at a packet mean with a single shared variance variable.
constexpr double vtop=.011, width=.5;
struct Packet {
   Box H[8]; double err[3],absolute[3],denhi,f;
};
Packet packet(double x,double tol){
   Packet P;
   auto &H=P.H;
   Box y={x-tol,x+tol};H[0]={1,1};H[1]=y;
   for(int j=2;j<8;j++)H[j]=y*H[j-1]-mul(H[j-2],j-1);
   double u=std::abs(x)+tol,w=width;
   P.f=pi0*ex(-.5*x*x);
   P.denhi=1.+4*vtop*(ex(.5*u)-1-.5*u)+1.e-8;
   double E[3]={};
   for(int k=-20;k<20;k++){
     Box yr={x-tol+w*k/20,x+tol+w*(k+1)/20};
     double lo=std::max(0.,std::max(yr.l,-yr.h));
     double b=ex((u*u-lo*lo)*.5)*(1.+1.e-8);
     Box R[9]={{1,1},yr};
     for(int j=2;j<=8;j++)R[j]=yr*R[j-1]-mul(R[j-2],j-1);
     for(int j=6;j<=8;j++)E[j-6]=std::max(E[j-6],b*std::max(-R[j].l,R[j].h));
   }
   for(int j=0;j<3;j++){
      Box D=mul(H[j+2],.5)+H[j+3]*Box{-w/6,w/6}+H[j+4]*Box{0,w*w/24}+H[j+5]*Box{-w*w*w/120,w*w*w/120};
      P.err[j]=w*w*w*w/720*E[j]+1e-7;
      P.absolute[j]=std::max(-D.l,D.h)+P.err[j];
   }
   return P;
}
constexpr int NG=3950, mR=20, NR=181;
constexpr double step=.002;
struct Entry { double lo,hi,al,ah,bl,bh,ab;};
Entry cache[NG][NR];
double rates[NR], roots[NR];
inline double mag(Box a){return std::max(-a.l,a.h);}
constexpr int NAlpha=4;
struct Envelope {
    Box S[NAlpha+1]; double lip;
    Envelope(const Packet &a,const Packet &b,Box P,double cross){
       double w=width;
       Box A[6],B[6];
       for(int j=2;j<6;j++){
           A[j]=a.H[j+1]*b.H[2]+a.H[j+2]*b.H[1];B[j]=P*a.H[j];
       }
       double extra=cross+a.err[1]*mag(b.H[2])+a.err[2]*mag(b.H[1])+a.err[0]*mag(P);
       Box div={1./std::max(a.denhi,b.denhi),1./.9945};
       for(int r=0;r<=NAlpha;r++){
          Box U[6];
          for(int j=2;j<6;j++)U[j]=A[j]-mul(B[j],double(r)/NAlpha);
          Box D=mul(U[2],.5)+U[3]*Box{-w/6,w/6}+U[4]*Box{0,w*w/24}+U[5]*Box{-w*w*w/120,w*w*w/120};
          S[r]=widen(D,extra)*div;
       }
       lip=mag(P)*a.absolute[0]/.9945;
    }
    Box bound(double t,double delta){
       double u=t*NAlpha;int j=std::min(NAlpha-1,int(u));
       double y=u-j;
       return widen(mul(S[j],1.-y)+mul(S[j+1],y),lip*delta+1.e-6);
    }
};
void build(){
 for(int r=0;r<NR;r++){roots[r]=ex(.05*(r-mR));rates[r]=roots[r]*roots[r];}
 std::vector<Packet> Z,T;
 // Keep ordinates lying within 14 units of each packet mean.
 for(int j=-700;j<=700;j++)Z.push_back(packet(.02*j,1.e-10));
 for(int j=-7000;j<=7000;j++)T.push_back(packet(.002*j+.001,.0010000001));
 for(int i=0;i<NG;i++){
   auto* tab=cache[i];
   for(int j=-700;j<=700;j++){
     int k=i+2100-10*j;
     if(k< -7000 || k>=7000)continue;
     const auto &a=Z[j+700],&b=T[k+7000];
     Box P=a.H[1]*b.H[2]+a.H[2]*b.H[1];
     double cross=.0055*(a.absolute[1]*b.absolute[2]+a.absolute[2]*b.absolute[1]);
     Envelope A(a,b,P,cross),B(b,a,P,cross);
     double da=.001001*(mag(b.H[1])+.001)+1.e-7;
     Box fluct={1.-da,1.+1.02*da};
     P=P*fluct;
     for(int r=0;r<NR;r++){
        double inv=1./(rates[r]*a.f+b.f),weight=a.f*b.f*inv;
        Box f=A.bound(rates[r]*a.f*inv,.25*da)*fluct;
        Box g=B.bound(b.f*inv,.25*da)*fluct;
        auto &t=tab[r];
        t.lo+=weight*P.l;t.hi+=weight*P.h;
        t.al+=weight*f.l;t.ah+=weight*f.h;
        t.bl+=weight*g.l;t.bh+=weight*g.h;
        t.ab+=weight*(mag(P)+vtop*(mag(f)+mag(g)));
     }
   }
   for(int r=0;r<NR;r++){
      auto &t=tab[r];double a=roots[r]*.25;
      t.lo*=a;t.hi*=a;t.al*=a;t.ah*=a;t.bl*=a;t.bh*=a;t.ab*=a;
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
 assert(b/j>.14 && b/j<7e6);
 double r=logarithm(b/j)*10.+mR;
 int k=(int)std::floor(r);return {std::sqrt(b*j),k,r-k};
}
inline double eval(Ratio e,int i,Bounds A,Bounds B,bool upper){
   auto bound=[&](Entry t){
     if(upper)return t.hi+t.ah*(t.ah>0?A.h:A.l)+t.bh*(t.bh>0?B.h:B.l)+.0004*t.ab;
     return t.lo+t.al*(t.al>0?A.l:A.h)+t.bl*(t.bl>0?B.l:B.h)-.0004*t.ab;
   };
   return ((1-e.t)*bound(cache[i][e.k])+e.t*bound(cache[i][e.k+1]))*e.root;
}
inline double remote(double D,double ratio){
 if(D>=30.)return 1e-23;
 double t=D+1;return 8.84*std::sqrt(ratio)*ex(-D*D/8)*(((t+7)*t+24)*t+37);
}
Bounds pressure(int i,Bounds b,Bounds q,double prior_gap,double next_gap,double pprev,double tail,Bounds va={0,.011},Bounds vb={0,.011}){
   // gap in [4.2+.002*i,4.202+.002*i].
   double g=4.2+step*i;
   auto A=index(b.l,1-q.h), B=index(b.h,1-q.l);
   double gapL=std::max(8.4,g+std::max(4.2,prior_gap-.5)-.5);
   double gapR=std::max(8.4,g+std::max(4.2,next_gap-.5)-.5);
   double rh=remote(gapL,pprev)+remote(gapL+4.2,1/tail)+remote(gapR,b.h*q.h);
   double w=.5+1.01/(g-1.4),t=g-w-.004;
   // Include the loss of the positive contribution on the outer strips.
   double loss=(g+1.005)*1.451/.08*(b.h+1.-q.l)*pi0*ex(-t*t/2)*(1+.0441*ex(t*.5));
   double x=g-1.261;
   double err=(g+1.005)*(b.h+1.-q.l)/.08*(x+2/x)*pi0*ex(-x*x/2);
   double z=std::min(gapL,gapR)-.131;
   double debit=z>=22?1.e-50:25.01*(z*z+3)*pi0*ex(-z*z*.5)/tail;
   double pad=1.e-5*(1.+B.root)+1.e-7*(loss+err+debit+rh);
   return {eval(A,i,va,vb,false)-err-loss-debit-pad,
           eval(B,i,va,vb,true)+err+rh+pad};
}
} // press100
