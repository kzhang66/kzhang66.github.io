#include <algorithm>
#include <cmath>
#include <cstdio>
#include <cassert>
#include <array>
using namespace std;
double sq(double x){return x*x;}
double plus(double x){return max(0.,x);}

template<class T> T ee(T x){
 assert(abs(x)<250);
 T a=x/2048,p=1+a,t=a;
 for(int j=2;j<=16;j++){t*=a/j;p+=t;}
 for(int j=0;j<11;j++)p*=p;
 return p;
}
double sn0(double x){
 double p=x,t=x;
 for(int i=1;i<=17;i++){t*=(-x*x)/((2*i)*(2*i+1));p+=t;}
 return p;
}
double cs0(double x){
 double p=1,t=1;
 for(int i=1;i<=17;i++){t*=(-x*x)/((2*i)*(2*i-1));p+=t;}
 return p;
}
double phi(double x){return .39894228040143268*ee(-.5*x*x);}
double qtab[130001];
void makeQ(){
 long double p=0;
 auto den=[](long double x){return .07978845608028653558799L*ee(-x*x/50);};
 for(int i=119999;i>=-10000;i--){
    long double a=i/2000.L;
    p+=(den(a)+4*den(a+.00025L)+den(a+.0005L))/12000;
    qtab[i+10000]=double(p);
 }
}
double f(double x){return phi(x*.2)*.2;}
double Q(double x){
 int i=int((x+5)*2000+.5);
 assert(i>=0 && i<=100000 && abs(i*.0005-(x+5))<1.e-9);
 return qtab[i];
}
double w=sqrt(2/.765);
double G(double x){
 if(x<=0)return 0;
 double l=0,r=.972;
 for(int i=0;i<30;i++){
  double y=(l+r)*.5;
  if(y+.19*w*sn0(w*y)/.08<x)l=y;else r=y;
 }
 return r+1.e-8;
}
const int V=30,NA=74,Q0=60,Q1=168,DE=-120,DH=200, NR=96,H=500,S=80;
const double h=.025,bh=.01,rs=.01,sp=.1,da=.1;
double mu[V], binp[1200][V], binh[NR][H], row[DH-DE+1][NR][S+1], law[NA][Q1+1][S+1],uprice[NA][Q1+1],pressure[NA][Q1+1],shift0[NA][Q1+1];
void build_b(){
 // Table integral int min_{t} phi(z)t²+mu phi(z-l)(1-t)²
 static double table[10001];
 for(int j=0;j<=10000;j++)table[j]=phi(j*.002);
 #pragma omp parallel for
 for(int l=0;l<1200;l++){

  for(int n=0;n<V;n++){
   double v=ee((n-21)*.35),sum=0;
   for(int i=-1500;i<3500;i++){
    int z=i*2,s=z-l*5;
    double A=table[max(abs(z),abs(z+2))],B=v*table[max(abs(s),abs(s+2))];
    sum+=A*B/(A+B);
   }
   binp[l][n]=.004*sum;
  }
 }
 for(int n=0;n<V;n++)mu[n]=ee((n-21)*.35);
 for(int k=0;k<NR;k++)for(int j=0;j<H;j++){
   double &b=binh[k][j]; b=0;
   for(int n=0;n<V;n++)b=max(b,(sq(bh*j)*binp[j+1][n])/mu[n]-(k+1)*rs/mu[n]);
 }
}
void build_row(){
 #pragma omp parallel for
 for(int t=DE;t<=DH;t++){
  double l=t*h,r=l+h;
  for(int k=0;k<NR;k++){
   double R=k*rs;
   double B[H];
   for(int j=0;j<H;j++){
    double a=j*bh,b=a+bh;
    double v=binh[k][j];
    if(b<=1.94){
      double c=cs0(w*b),C=cs0(w*a),sn=min(sn0(w*a),sn0(w*b)),Sn=a<.972 && b>.971?1:max(sn0(w*a),sn0(w*b));
      v=max(v,.35+min({(R-.35)*c,(R-.35)*C,(R+rs-.35)*c,(R+rs-.35)*C})-.08*r*(r<0?sn:Sn)/w);
    }
    v=max(v,R-.04*max(a*(2*r+a),b*(2*r+b)));
    B[j]=v;
   }
   for(int i=0;i<=S;i++){
    double x=i*sp;
    double m=.04*sq(plus(l+5-x));
    for(int j=0;j<H;j++){
      double a=l+j*bh-x,b=r+(j+1)*bh-x;
      m=min(m,B[j]+.04*sq(plus(max(a,-b))));
    }
    row[t-DE][k][i]=m;
   }
  }
 }
}
double upper(int I,int J){
 double A=4+I*da,a=A+da,q=J*h,t=q+h,r0=A+q,r=a+t;
 double L=Q(r),mn=(Q(a-4.1)-Q(a))/L;
 double b=6.74+.36*(t-3)+.025*(a-4);

 // truncated effort by stochastic order. loss left of b takes smallest q and highest r
 auto eft=[](double c,double r,int dir){
   double s=r+c;
   double all=25+sq(s)+25*f(r)/Q(r)*(r-2*s);
   double up=((25+sq(s))*Q(s)-25*s*f(s))/Q(r);
   return dir>0?up:all-up;
 };
 double eff=.04*(eft(b-q,r,-1)+eft(b-t,r0,1));
 double x[50],m[50];int n=0;
 for(double d=0;d<t-1.e-8;d+=.10){
   double e=min(t,d+.10);
   m[n]=(Q(a+d)-Q(a+e))/L;x[n++]=G(e);
 }
 double val=0;
 for(int i=150;i<1400;i++){
   double y=i*.01;
   double B=phi(plus(max(y-b,b-y-.01)));
   double P=mn*phi(y)+150*phi(y+5.59)/L;
   for(int j=0;j<n;j++)P+=m[j]*phi(y-x[j]);
   double theta=b*B/(P+B);val+=P*B/(P+B)*sq(b+((theta>2/y+1.e-7 && theta>.5000001)?0:.621));
 }
 assert(b>=6.19&&b<=7.4);
 // tails prior-bound using |h| <=2|y|+20
 auto tail=[](double d){return phi(d)*(sq(60.)/d+240./sq(d)+8/(d*d*d));};
 return eff+.01*val+tail(b-1.5)+tail(14-b)+1.e-7;
}
void build_law(){
 #pragma omp parallel for collapse(2)
 for(int I=0;I<NA;I++)for(int J=Q0;J<=Q1;J++){
  double a=4+I*da,q=J*h,r=a+q,R=r+da+h;
  // conditional density for s>=0, lower envelope at endpoint r or R (log hazard concave)
  for(int i=0;i<=S;i++){
   double s=i*sp;
   law[I][J][i]=sp*min(f(r+s)/Q(r),f(R+s)/Q(R))*(i==0?.5*(1-.023):1)*(i==S?.5:1)*(1-sq(sp)/300);
  }
  double m=(Q(a-2.5)-Q(r))/Q(r);
  pressure[I][J]=m;
  double C=0;
  for(int j=0;j<25;j++)C+=G((j+1)*.1)*(Q(a-(j+1)*.1)-Q(a-j*.1))/Q(r);
  shift0[I][J]=C/m;
  uprice[I][J]=upper(I,J);
 }
}
double fee(int I,int J,int t,int k){
 double d=(J+t)*h, D=d+.05;
 double m=pressure[I][J],A=shift0[I][J],g=G((J+1)*h);
 int n=ceil((D+A)*100+1.e-8);
 assert(n<1200);
 // integral of 2 density minimum with z>=1, omitted part ≤ mu Q(d-1)
 double P=sq(plus(d-g)),R=(k+1)*rs;
 double M=0;
 double tail=Q((d-1)*5);
 for(int j=0;j<V;j++)M=max(M,P*(binp[n][j]-mu[j]*tail)-mu[j]*R);
 return m*M;
}
double payoff(int I,int J,int t,int k){
 double sum=0;
 for(int i=0;i<=S;i++)sum+=law[I][J][i]*row[t-DE][k][i];
 return sum-.04*sq(sp)*.25;
}
void sweep(double dmin=3.2){
 constexpr int NC=7;
 struct point{double a,q,D,R,sl;};
 point p[NA][NC];
 #pragma omp parallel for schedule(dynamic)
 for(int I=0;I<NA;I++){
  for(auto &v:p[I])v.sl=999;
  for(int J=Q0;J<Q1;J++){
   double q=J*h,Q=q+h;
   double lo=.036*sq(q),hi=.16+.04*sq(Q);
   double prev=G(Q);
   for(int t=DE;t<=DH;t++){
    double D=t*h,E=D+h,d=q+D;
    if(d+.05<dmin-1.e-8)continue;
    if(d>9)continue;
    for(int k=0;k<NR;k++){
      double r=k*rs;
      double c=r+.04*sq(max(0.,max(D,-E))),C=r+rs+.04*max(sq(D),sq(E));
      if(C<lo-1.e-8||c>hi+1.e-8)continue;
      if(d>4.60001&&d-prev>4.20001&&d<8.09999&&q>2.1501&&q<4.14999&&k<32)continue;
      double y=payoff(I,J,t,k)-uprice[I][J];
      if(y>.07)continue;
      y+=fee(I,J,t,k);
      auto upd=[&](int n){if(y<p[I][n].sl)p[I][n]={4+I*da,q,D,r,y};};
      if(k>=35)upd(0);
      if(k>=32)upd(1);
      if(d-prev<=4.20001)upd(2);
      if(d<=4.60001)upd(3);
      if(d>=8.09999)upd(4);
      if(q<=2.1501)upd(5);
      if(q>=4.14999)upd(6);
    }
   }
  }
 }
 for(int j=0;j<NC;j++){
  point u={0,0,0,0,999};
  for(int i=0;i<NA;i++)if(p[i][j].sl<u.sl)u=p[i][j];
  assert(u.sl>.002);printf("%d min %.8f a %.3f q %.3f d %.3f R %.3f\n",j,u.sl,u.a,u.q,u.q+u.D,u.R);
 }
}

void initial(){
 // Outer source coverage when the new center b has risk < .16
 double next=100;
 for(int j=320;j<560;j++){
   double best=0;
   for(int i=0;i<V;i++)best=max(best,(sq(.01*j)*binp[j+1][i]-.16)/mu[i]);
   next=min(next,(best-.16+.04*sq(.01*j))/(.08*(.01*j+.01)));
 }
 printf("early coverage %.8f\n",next);
 assert(next>2.297);
 double m=100;
 for(int j=160;j<320;j++){
   double best=-100;
   for(int i=0;i<V;i++)best=max(best,(sq(.01*j)*binp[j+1][i]-.16)/mu[i]);
   double b=.01*(j+1);
   m=min(m,best-.16-.04*b*(8.4-b));
 }
 printf("early binary margin %.8f\n",m);
 assert(m>.01);
 double lo=100;
 for(int j=2200;j<3200;j++){
   double d=j*.0005,b=d+.0005,l=j<2400?1.05:1.8,t=j<2400?.70:.68,s=0;
   for(int i=-5000;i<5000;i++){
      double z=i*.002,y=z+.002;
      double h=ee(max(d*y,b*y)-d*d*.5),g=ee(min(d*z,b*z)-b*b*.5);
      double den=g+l-t*y;
      assert(den>.4);
      s+=phi(plus(max(z,-y)))*max(sq(d*g-t),sq(b*h-t))/den;
   }
   lo=min(lo,d*d-.16*l-.002*s-.16-.04*b*(8.4-b)-1.e-7);
 }
 printf("early tilted margin %.8f\n",lo);
 assert(lo>.005);
}
int main(){
 makeQ();
 build_b();initial();
 build_row();
 build_law();
for(int i=0;i<NA;i++){double trial=upper(i,167);double l=.036*4.2*4.2;double g=0;for(int s=0;s<=S;s++)g+=law[i][167][s]*sq(plus(sqrt(l)-.2*sp*s));assert(g-trial>.01);}
 for(double gap : {8.30}){
 double best=100; int A=0,J=0;
 for(int i=0;i<NA;i++)for(int j=Q0;j<Q1;j++){
  double val=-uprice[i][j]-.00011;
  for(int s=0;s<=S;s++)val+=law[i][j][s]*.036*sq(plus(gap-(j+1)*h-sp*s));
  if(val<best)best=val,A=i,J=j;
 }
 assert(best>.012);printf("g %.2f slack %.6f a %.2f t %.3f\n",gap,best,A*.1+4,J*h);}
 sweep();
}
