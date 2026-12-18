#pragma once
#include <algorithm>
#include <cmath>
#include <cstdio>
#include <cassert>
#include <array>
using namespace std;
double sq(double x){return x*x;}
double pos(double x){return max(0.,x);}
template<class T>T ee(T x){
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
double qtab[160001];
void makeQ(){
 long double p=0;
 auto den=[](long double x){return .07978845608028653558799L*ee(-x*x/50);};
 for(int i=149999;i>=-10000;i--){
    long double a=i/2000.L;
    p+=(den(a)+4*den(a+.00025L)+den(a+.0005L))/12000;
    qtab[i+10000]=double(p);
 }
}
double f(double x){return phi(x*.2)*.2;}
double Q(double x){
 int i=int((x+5)*2000+.5);
 assert(i>=0 && i<=146000 && abs(i*.0005-(x+5))<1.e-9);
 return qtab[i];
}
constexpr int N=1000, step=5, H=40, NV=145, G0=35,G1=105;
constexpr double dz=.005,dt=.025,dv=.01,dg=.1;
double w[2*N],we[2*N],lambda[G1+1][H+1],pen[G1+1][NV][H+1];
double E[H+1][2*N];
void build_price(){
   // z=-5 to 5
 for(int i=0;i<2*N;i++){
   double z=(i-N)*dz;
   w[i]=dz*phi(max(abs(z),abs(z+dz)));
   we[i]=dz*phi(pos(max(z,-z-dz)));
   for(int j=1;j<=H;j++){
     double t=j*dt;
     E[j][i]=ee(t*(z+dz)-.5*t*t);
   }
 }
 #pragma omp parallel for schedule(dynamic)
 for(int l=G0;l<=G1;l++){ if(l>56&&l%2==1)continue;
   double g=l*dg;
   double lift[2*N+1];
   for(int i=0;i<=2*N;i++)lift[i]=ee(-i*dz*g);
   for(int j=1;j<=H;j++)lambda[l][j]=ee(-(1.9+.13*(g-4))*dt*j);
   // Upper bound pG at z0, node i at z0. Integral up to z0 in [−5,z0].
   // For x=z0−j*dz: pG(x)/(1+p(x)) >= g*p0/(p0+exp(-g*(z0−x))).
   double P[NV][2*N];
   for(auto &a:P)fill(a,a+2*N,1e4);
   for(int i=300;i<=840;i+=step){
     // solve for p directly tabulated at exp(.025 k) in [.00005, 3]
     int n=0;
     for(int j=-400;j<=44;j++){
       double p=ee(.025*j),v=0;
       for(int b=0;b<i;b++){
         double y=g*p/(p+lift[i-b-1]),a=(N-b-1)*dz;y=pos(y-sq(pos(1-a*y))/(.734*a));v+=w[b]*y*y;
       }
       while(n<NV && v>(n+1)*dv+1e-7)P[n++][i]=p*g;
       if(n==NV)break;
     }
   }
   for(int n=0;n<NV;n++){
     bool valid=false;
     for(int i=0;i<2*N;i++){
       if(!valid && P[n][i]<100.)valid=true;
       else if(valid)P[n][i]=min(P[n][i],P[n][i-1]*lift[1]);
       else P[n][i]=1.e100;
     }
     for(int j=1;j<=H;j++){
        double t=dt*j,ll=lambda[l][j];
        double sum=1.e-6*t;
        for(int i=0;i<2*N;i++){
          double h=E[j][i],U=P[n][i];
          double M=U*(2*t+t*t/g)+pos(1/ll-1/h)*U*U;
          if(h<ll-1.e-5)M=min(M,ll*h*t*t/(ll-h));
          sum+=we[i]*M;
        }
        pen[l][n][j]=sum;
     }
   }
 }
}
constexpr int HMAX=800,NS=320,ND=240;
constexpr double de=.01,ds=.05,dD=.025;
double binh[NV][HMAX],row[ND][NV][NS+1],tilt[NV][HMAX];
void build_bin(){
 static double table[10001];
 for(int j=0;j<=10000;j++)table[j]=phi(j*.002);
 #pragma omp parallel for
 for(int l=0;l<HMAX;l++){
   for(int n=-38;n<=8;n++){
     double v=ee(n*.35),sum=0;
     for(int i=-1500;i<3500;i++){
       int z=i*2,s=z-(l+1)*5;
       double A=table[max(abs(z),abs(z+2))],B=v*table[max(abs(s),abs(s+2))];
       sum+=A*B/(A+B);
     }
     for(int k=0;k<NV;k++)binh[k][l]=max(binh[k][l],(sq(l*de)*.004*sum-(k+1)*dv)/(v));
   }
 }
}
void build_row(bool improved=false){
 #pragma omp parallel for schedule(dynamic)
 for(int t=0;t<ND;t++){
  double D=t*dD;
  for(int k=0;k<NV;k++){
    double V=(k+1)*dv;
    double B[HMAX];
    for(int j=0;j<HMAX;j++){
      double a=j*de;
      B[j]=max(0.,binh[k][j]+.04*a*(2*D+a)-V);
      if(a<=1.93){
        double b=a+de,w=sqrt(2/.765),c=cs0(w*a),C=cs0(w*b);
        if(improved&&V<=.27000001&&D>=1.89&&D<5.89){
          double upper=.096*(D+dD),lo=pos(a-upper),X=min(.971,lo);
          double r=.35-(.35-V+.00384*sq(D+dD))*cs0(w*X);
          B[j]=max(B[j],r-V+.04*a*(2*D+a));
        }
        double rb=(.35-V)*(V<.35?1-c:1-C)+.08*D*(a-sn0(w*a)/w)+.04*a*a;
        B[j]=max(B[j],rb);
      }
    }
    for(int i=0;i<=NS;i++){
       double x=i*ds,L=0;
       for(int j=0;j<HMAX;j++)L=max(L,.08*(j+1)*de*x-B[j]);
       L=max(L,V+.04*sq(D-x)-.04*sq(pos(D+8-x)));
       if(improved&&V<=.27000001&&D>=1.89&&D<5.89&&x<=D)L=min(L,.04*.087*x*x);
       row[t][k][i]=L;
    }
  }
 }
}

double mdl[184][ND][NV];
void build_mdl(){
 // source r from 6 through 51.75. Add tail rectangular upper limit after s=16.
 #pragma omp parallel for schedule(dynamic)
 for(int j=0;j<184;j++){
   double r=6+j*.25,p=Q(r);
   double H[NS+1];
   for(int i=0;i<=NS;i++){
     double x=r+i*ds;
     auto right=[&](double u){return (25*(f(u)-f(u+ds))-u*(Q(u)-Q(u+ds)))/(p*ds);};
     H[i]=(i==0?0:right(x-ds))+(i==NS?0:(Q(x)-Q(x+ds))/p-right(x));
   }
   for(int t=0;t<ND;t++)for(int n=0;n<NV;n++){
     double z=0;for(int i=0;i<=NS;i++)z+=H[i]*row[t][n][i];
     double x=r+ds*NS;
     mdl[j][t][n]=z+((n+1)*dv*Q(x)+.04*((25+r*r)*Q(x)+25*f(x)*(x-2*r)))/p;
   }
 }
}
double relgain(double r,double D,double jump,int n,double width){
 int l=min(G1,(int)floor((jump+1e-9)/dg));if(l<G0)return -999.; if(l>56&&l%2==1)l--;
 int J=(int)floor((r-6+1e-9)*4),t=(int)floor((D+1e-9)/dD);
 assert(J>=0&&J<184&&t>=0&&t<ND);
 // r is the lower corner of a+q. The two summands vary independently.
 double R=r+width;
 double M=25*f(R)/Q(R)-R,best=-1e6;
 for(int j=1;j<=H;j++){
     double h=j*dt;if(pen[l][n][j]>2.)continue;
     best=max(best,(1-lambda[l][j])*dv*n-pen[l][n][j]-.08*h*((t+1)*dD-M)-.04*h*h);
 }
 return best-mdl[J][t][n];
}
