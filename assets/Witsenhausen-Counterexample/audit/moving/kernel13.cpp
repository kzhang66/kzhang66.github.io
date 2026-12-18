#include <cfenv>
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
#include <cmath>
#include <iostream>
#include <fstream>
#include <iomanip>
#include <cassert>
#include <array>
#include <algorithm>
using namespace std;
#ifdef NARROW
constexpr const char* arc="../ext/extarc.txt";
constexpr double phaseScale=.004, halfSpan=.002;
#else
constexpr const char* arc="../extrapolate/wide13.txt";
constexpr double phaseScale=.16, halfSpan=.12;
#endif
constexpr int n=13,m=n*(n+1)/2, NQ=48, NN=NQ+2;
constexpr double F=1e-12;
inline double sq(double t){return t*t;}
struct pol{
 double a=0,b[n]={},c[m]={},r=0,w=0,z=0;
 pol(double t=0):a(t){}
 double dev() const {return w+z+r;}
 double mag() const {return abs(a)+dev();}
 void sum(){
  w=z=0;
  for(double s:b)w+=abs(s);
  for(double s:c)z+=abs(s);
 }
 void err(double d){r+=F*(d+r)+pad;}
 void plus(const pol&x,double sign){
  double M=mag()+x.mag();
  a+=sign*x.a;
  for(int i=0;i<n;i++)b[i]+=sign*x.b[i];
  for(int i=0;i<m;i++)c[i]+=sign*x.c[i];
  w=(w+x.w)*(1+2e-15)+pad;z=(z+x.z)*(1+2e-15)+pad;r+=x.r;err(M);
 }
 void add(const pol&x){plus(x,1);}
};
pol operator+(pol x,const pol&y){x.plus(y,1);x.sum();return x;}
pol operator-(pol x,const pol&y){x.plus(y,-1);x.sum();return x;}
pol operator*(const pol&x,double a){
 pol t;
 t.a=x.a*a;
 for(int i=0;i<n;i++)t.b[i]=x.b[i]*a;
 for(int i=0;i<m;i++)t.c[i]=x.c[i]*a;
 t.w=x.w*abs(a)*(1+2e-15)+pad;t.z=x.z*abs(a)*(1+2e-15)+pad;t.r=x.r*abs(a);t.err(x.mag()*abs(a));return t;
}
pol operator*(const pol&x,const pol&y){
 pol t;
 t.a=x.a*y.a;
 for(int i=0;i<n;i++)t.b[i]=x.b[i]*y.a+x.a*y.b[i];
 for(int i=0;i<m;i++)t.c[i]=x.c[i]*y.a+x.a*y.c[i];
 int h=0;
 for(int i=0;i<n;i++){
  t.c[h++]+=x.b[i]*y.b[i];
  for(int j=i+1;j<n;j++)t.c[h++]+=x.b[i]*y.b[j]+x.b[j]*y.b[i];
 }
 t.r=x.r*y.mag()+(abs(x.a)+x.w+x.z)*y.r+x.w*y.z+x.z*(y.w+y.z);
 t.sum();t.err(x.mag()*y.mag());return t;
}
pol divi(const pol&x,const pol&y,double pl=0){
 pol t;
 t.a=x.a/y.a;
 for(int i=0;i<n;i++)t.b[i]=(x.b[i]-t.a*y.b[i])/y.a;
 int h=0;
 for(int i=0;i<n;i++){
  t.c[h]=(x.c[h]-t.a*y.c[h]-t.b[i]*y.b[i])/y.a;h++;
  for(int j=i+1;j<n;j++){
    t.c[h]=(x.c[h]-t.a*y.c[h]-t.b[i]*y.b[j]-t.b[j]*y.b[i])/y.a;h++;
  }
 }
 t.sum();
 assert(y.a>1e-125 && y.mag()<1e50);
 double den=max(pl,-(y.dev()-y.a));
 if(den<=.001*y.a){cerr<<"Den "<<y.a<<" "<<y.w<<" "<<y.z<<" "<<y.r<<endl;abort();}
 t.r=(x.r+t.mag()*y.r+t.w*y.z+t.z*(y.w+y.z)+F*(x.mag()+t.mag()*y.mag())+pad)/den;
 t.err(t.mag());return t;
}
double ex(double t){
 double p=1+t/16/2048;for(int j=15;j>=1;j--)p=1+t/2048*p/j;
 for(int j=0;j<11;j++)p*=p;return p;
}
pol gexp(pol d){
 pol t; t.a=1;assert(abs(d.a)<480);
 for(int i=0;i<n;i++)t.b[i]=d.b[i];
 int h=0;
 for(int i=0;i<n;i++){
  t.c[h]=d.c[h]+.5*d.b[i]*d.b[i];h++;
  for(int j=i+1;j<n;j++){t.c[h]=d.c[h]+d.b[i]*d.b[j];h++;}
 }
 t.sum();
 double S=d.dev();assert(S<50);
 t.r=d.r+.5*(d.z+d.r)*(S+d.w)+(1+1e-9)*ex(S)*S*S*S/6;
 t.r+=1e-9*t.mag()+pad;
 return t*(.398942280401432678*ex(d.a));
}
pol gauss(const pol&x){return gexp(x*x*(-.5));}
pol var(int k,double r){pol t;t.b[k]=r;t.w=r;return t;}
pol WW[13][NN],Lx[13][NN],pc[157],q[13],V[14],x[13][NN],wt[13][NN],u[13][NN],u0[13][NN];
double Q[13][11],f[11],nodes[48],weights[48];int C[11];
pol pu(int i,pol z){
 pol d=1,b=z,s=pc[14+i*11]+pc[15+i*11]*z;
 for(int j=2;j<11;j++){pol a=z*b*2-d;d=b;b=a;s=s+pc[14+i*11+j]*a;}
 return s;
}
double rad[14];
double theta=0,width=.025;
pol S;
void init(double delta){
 double d=3.29462462351828166;
 pol phase=var(11,width);
 S=phase+theta;
 for(int j=0;j<NQ;j++){nodes[j]=src_rule[2*j];weights[j]=src_rule[2*j+1];}
 for(int i=0;i<13;i++)for(int j=0;j<11;j++)Q[i][j]=src_lift[11*i+j];
 pol zph=S*(1/phaseScale),prev=zph,cur=1;
 for(int i=0;i<=20;i++){
  for(int j=0;j<157;j++){
   double x=src_arc[i*157+j]; pc[j]=pc[j]+cur*x;
  }
  pol next=cur*zph*2-prev;prev=cur;cur=next;
 }
 
 double ra[]={.45,.35,.16,.10,.08,.065,.08,.10,.16,.35,.45};
 for(int k=0;k<11;k++){
  int h=C[k]=1+k+(k>=6);f[k]=sqrt(.3989422804014327*ex(-sq(pc[h].a)/50)/5);assert(f[k]>1.7e-8);
  rad[h]=delta*ra[k]+1e-10;
  V[h]=var(k,rad[h]);
  for(int i=0;i<13;i++)q[i]=q[i]+V[h]*Q[i][k];
 }
 for(int i=0;i<13;i++){
  assert(q[i].mag()<.28);
  pol L=pc[i+1]-pc[i];
  pol l=L+V[i+1]-V[i];
  for(int j=0;j<NN;j++){
   double z=j<NQ?nodes[j]:j==NQ?-1:1;
   double a=(1-z)/2,b=(1+z)/2;
   pol d=V[i]*a+V[i+1]*b,dd=var(12,rad[i]*a+rad[i+1]*b);
   x[i][j]=pc[i]+L*b+d;
   Lx[i][j]=x[i][j]*x[i][j]*(-.02); WW[i][j]=j<NQ?l*(weights[j]*.1):pol(.2);
   wt[i][j]=j<NQ?gauss(x[i][j]*.2)*l*(weights[j]/10):0;
   u[i][j]=pu(i,divi(d*2,L)+z)+q[i]-S;
   u0[i][j]=j<NQ?pu(i,divi(dd*2,L)+z)+q[i]-S:u[i][j];
  }
 }
}
constexpr int b=11;
typedef array<pol,b> Vec;
struct Likel{
 pol A,D,E,R;
};
pol g0[13][NN]; Vec G[13][NN];pol fc[b];
pol mids[13],edge[14];
void build(){
 pol probs[13];double mu[13];
 for(int i=0;i<13;i++){
  double a=0;
  for(int j=0;j<NQ;j++)probs[i].add(wt[i][j]),a+=wt[i][j].a*u[i][j].a;
  mu[i]=a/probs[i].a;
 }
 for(int i=1;i<13;i++){
  double l=mu[i]-mu[i-1];double t=log(probs[i-1].a/probs[i].a)/l;
  double y=.5*(mu[i]+mu[i-1])+t;
  pol b[2];
  for(int k=0;k<2;k++){
   int h=i-1+k;
   for(int j=0;j<NQ;j++)b[k].add(wt[h][j]*gauss(y-u[h][j]));
  }
  for(int j=0;j<n;j++)edge[i].b[j]=(b[0].b[j]/b[0].a-b[1].b[j]/b[1].a)/l;
  edge[i].sum();mids[i].a=y;
  assert(edge[i].mag()<.43);
  if(i>1){assert((edge[i]-edge[i-1]).mag()<.34);assert(y-mids[i-1].a>6);}

 }
}
void move(double y,pol& sh,pol& der){
 sh=edge[1];der=1;
 for(int i=1;i<12;i++){
  double t=y-.5*(mids[i].a+mids[i+1].a);
  assert(abs(t)<120);double sig=1/(1+ex(-2*t));
  sh=sh+(edge[i+1]-edge[i])*sig;
  der=der+(edge[i+1]-edge[i])*(2*sig*(1-sig));
 }
 sh.r+=1e-9;der.r+=1e-9;
}
void loop(int h){
 for(int k=0;k<b;k++)fc[k]=gauss((pc[C[k]]+V[C[k]])*.2)*.2;
 for(int jy=-57*h;jy<=57*h;jy++){
  double y=double(jy)/h;
  pol sh,der;move(y,sh,der);
  int lo=13,hi=-1;
  for(int i=0;i<13;i++)if(abs(y-u[i][NQ/2].a)<27.6)lo=min(lo,i),hi=i;
  assert(lo<=hi);pol A[13],D[13],p,e0;double pl=0;
  Likel R[13][NN];
  double best=-1; int a=-1;
  for(int i=lo;i<=hi;i++){
   double v=0;
   for(int j=0;j<NQ;j++)v+=wt[i][j].a*ex(-sq(y-u[i][j].a)*.5);
   if(v>best)best=v,a=i;
  }
  assert(best>0&&a>=lo&&a<=hi);pol T;
  for(int j=0;j<NQ;j++){
    double z=y-u[a][j].a;
    T.add((Lx[a][j]+(u[a][j]-sh)*z)*(wt[a][j].a*ex(-z*z*.5)/best));
  }
  T.a=0;T.r=0;for(double &x:T.c)x=0;T.sum();assert(T.mag()<30);

  for(int i=lo;i<=hi;i++)for(int j=0;j<NN;j++){
   auto &r=R[i][j]; r.R=(y+sh)-u[i][j];r.A=WW[i][j]*gexp(r.R*r.R*(-.5)+Lx[i][j]-T);
   if(j<NQ){pl=-((-pl)+min(0.,r.A.dev()-r.A.a));pol f=r.A;p.add(f);e0.add(f*r.R);}
  }
  p.sum();e0.sum();
  pol h0=divi(e0,p,pl);
  for(int i=lo;i<=hi;i++){
   for(int j=0;j<NN;j++){
    auto &r=R[i][j];pol e=h0-r.R;
    if(j<NQ){
      pol ai=(e*r.R+1)*r.A;D[i].add(ai);
      pol z=(y+sh)-u0[i][j];r.D=((h0-z)*z+1)*gauss(z);
    }else{
      r.D=r.A*e;g0[i][j].add((e*r.R*.5+1)*e*gauss(r.R)*der);
    }
   }
   D[i].sum();
  }
  Vec B;
  for(int k=0;k<b;k++){
    int i=C[k]-1;
    if(lo<=i+1&&i<=hi)B[k]=(R[i][NQ+1].D-R[i+1][NQ].D);
  }
  for(int i=lo;i<=hi;i++){
   for(int k=0;k<b;k++){
     pol H=B[k];
     for(int t=lo;t<=hi;t++)if(i!=t)H.add(D[t]*(Q[t][k]-Q[i][k]));
     H.sum();H=divi(H,p,pl)*der;
     for(int j=0;j<NN;j++)G[i][j][k].add((j<NQ?R[i][j].D:gauss(R[i][j].R)*(h0-R[i][j].R))*H);
   }
  }
 }
}
void check(int h){
 pol J[b][b]; double PS[b]={};
 double U[b][b]={},R[b][b]={},L[b][b]={},A[b][b]={},B[b][b]={};double maxg=0;
 for(int i=0;i<13;i++)for(int j=0;j<NN;j++){
   double g[b],r[b];
   for(int k=0;k<b;k++){
     pol a=j<NQ?pol(1):u[i][j]-x[i][j]+S;
     G[i][j][k].sum();
     pol z=(a*(.04*Q[i][k])-G[i][j][k]*(1./h))*(1/f[k]);
     g[k]=z.a;r[k]=z.dev()+6.e-7;
   }
   if(j<NQ){
    double w=wt[i][j].a,dw=wt[i][j].dev();
    for(int l=0;l<b;l++)for(int k=0;k<b;k++){
     double a=Q[i][l]/f[l];
     double wga=w*g[k]*a;
     R[l][k]+=1e-12*(abs(U[l][k])+abs(wga))+pad;
     U[l][k]+=wga;
     R[l][k]+=(w*r[k]+dw*(abs(g[k])+r[k]))*(abs(Q[i][l])/f[l]);
     L[l][k]+=(w+dw)*(abs(g[l])+r[l])*(abs(g[k])+r[k]);
    }
   }else{
     int a=j==NQ?i:i+1;
     if(a<1||a==7||a>12)continue;
     int l=a-1-(a>7);
     g0[i][j].sum();pol s=(u[i][j]-x[i][j]+S)*.04;
     g[l]-=s.a/f[l];r[l]+=s.dev()/f[l];
     double bg=(s+g0[i][j]*(1./h)).mag()+6.e-7;
     maxg=max(maxg,bg);
     r[l]+=.065*bg/f[l];
     for(int k=0;k<b;k++){
       pol z=(s*Q[i][k]-G[i][j][k]*(1./h)-(k==l?s:pol(0)))*((j==NQ?-1:1)/f[k]);
       z.r+=6.e-7;J[l][k].add(z);
       if(l==k)PS[l]+=bg*.060/f[l];
       
     }
   }
 }
 for(int l=0;l<b;l++)for(int k=0;k<b;k++){
  auto &a=J[l][k];a.sum();if(l==k)a.r+=PS[l];
  double w=rad[C[l]]+1.34*width+1.e-7;
  double lo=(1-1.e-8)*f[l]*f[l]*ex(-(abs(pc[C[l]].a)+w*.5)*w/25)/f[l];
  double hi=(1+1.e-8)*f[l]*f[l]*ex(abs(pc[C[l]].a)*w/25)/f[l];
  if(l==k){double dl=-(a.dev()-a.a); assert(dl>0);
    U[l][k]=-((-U[l][k])+(-lo)*dl);}
  else R[l][k]+=hi*a.mag();
 }
 double gr=0;
 double Z[b][b],v[b];
 for(int i=0;i<b;i++){
  v[i]=1;
  for(int j=0;j<b;j++){
   double a=.5*(U[i][j]+U[j][i]);
   assert(abs(a)+R[i][j]<3. && L[i][j]<.10);
   Z[i][j]=(i==j?a:-abs(a))-.5*(R[i][j]+R[j][i])-(L[i][j]/.032);
  }
 }
 for(int t=0;t<50;t++)for(int i=0;i<b;i++){
   double z=.01;for(int j=0;j<b;j++)if(i!=j)z-=Z[i][j]*v[j];
   v[i]=max(.25,min(4.,z/(Z[i][i]-(i==0||i==10?.05:.015))));
 }
 double inner=1,outer=1;
 for(int i=0;i<b;i++){
  double z=0;for(int j=0;j<b;j++)z+=Z[i][j]*v[j]/v[i];
  if(i==0||i==10)outer=min(outer,z);else inner=min(inner,z);
 }
 double q2=0;
 for(int i=0;i<13;i++)for(int j=0;j<NQ;j++)for(int k=0;k<b;k++)q2+=wt[i][j].mag()*sq(abs(Q[i][k])/f[k]);
 finish();
 cout<<setprecision(17);
 for(int i=0;i<b;i++)cout<<pc[C[i]].a<<" "<<f[i]<<endl;
 for(int i=0;i<(b==8?12:13);i++){for(int j=0;j<b;j++)cout<<Q[i][j]<<" ";cout<<endl;}
 for(int i=0;i<b;i++){
   cout<<v[i];
   for(int j=0;j<b;j++)cout<<" "<<U[i][j]<<" "<<R[i][j]<<" "<<L[i][j];
   cout<<endl;
 }
 cout<<q2<<" "<<theta<<" "<<inner<<" "<<outer<<" "<<maxg<<" "<<sqrt(q2)<<endl;
}
int main(int argc,char**argv){
 assert(argc>=3);
 int k=atoi(argv[1]);int h=argc>3?atoi(argv[3]):116;
 int panels=atoi(argv[2]);width=halfSpan/panels+1e-10;theta=(k+.5)*2*halfSpan/panels-halfSpan;
 start(); init(1);build();loop(h);check(h);
}
