#include "guard.hpp"
namespace entry {
double plus(double x){return max(0.,x);}

double w=sqrt(2/.765);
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
 double L=Q(r),mn=(Q(a-4.0)-Q(a))/L;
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
   m[n]=(Q(a+d)-Q(a+e))/L;x[n++]=.042*e;
 }
 double val=0;
 for(int i=300;i<2800;i++){
   double y=i*.005;
   double B=phi(plus(max(y-b,b-y-.005)));
   double P=mn*phi(y)+150*phi(y+5.59)/L;
   for(int j=0;j<n;j++)P+=m[j]*phi(y-x[j]);
   double theta=b*B/(P+B);val+=P*B/(P+B)*sq(b+((theta>2/y+1.e-7 && theta>.5000001)?0:.176));
 }
 assert(b>=6.19&&b<=7.4);
 // tails prior-bound using |h| <=2|y|+20
 auto tail=[](double d){return phi(d)*(sq(60.)/d+240./sq(d)+8/(d*d*d));};
 return eff+.005*val+tail(b-1.5)+tail(14-b)+1.e-7;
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
  double m=(Q(a-2.7)-Q(r))/Q(r);
  pressure[I][J]=m;
  double C=0;
  for(int j=0;j<27;j++)C+=.042*((j+1)*.1)*(Q(a-(j+1)*.1)-Q(a-j*.1))/Q(r);
  shift0[I][J]=C/m;
  uprice[I][J]=upper(I,J);
 }
}
double fee(int I,int J,int t,int k){
 double d=(J+t)*h, D=d+.05;
 double m=pressure[I][J],A=shift0[I][J],g=.175;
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
void sweep(double dmin=4.60){
 constexpr int NC=7;
 struct point{double a,q,D,R,sl;};
 point p[NA][NC];
 #pragma omp parallel for schedule(dynamic)
 for(int I=0;I<NA;I++){
  for(auto &v:p[I])v.sl=999;
  for(int J=Q0;J<Q1;J++){
   double q=J*h,Q=q+h;
   double lo=.03832*sq(q),hi=.16+.04*sq(Q);
   double prev=.175;
   for(int t=DE;t<=DH;t++){
    double D=t*h,E=D+h,d=q+D;
    if(d+.05<dmin-1.e-8)continue;if(d+.05+.972<(I<12?6.134:I<25?5.8:I<40?5.6:4.6)-1e-8)continue;
    if(d>9)continue;
    for(int k=0;k<32;k++){
      double r=k*rs;
      double c=r+.04*sq(max(0.,max(D,-E))),C=r+rs+.04*max(sq(D),sq(E));
      double wd=(I<12?6.134:I<25?5.8:I<40?5.6:4.60)-d-.05; if(wd>0&&r<.34&&(.35-r-.01)*w*sn0(w*wd)>.08*E*cs0(w*wd)+1e-8)continue; // Backward ODE R(b)>=.35+(V−.35)cos(wy)−.08D sin(wy)/w
      double rb=.35-sqrt(sq(.35-r)+sq(.08*E/w));
      if(rb>.1600001&&4.1+I*da+d+.05+.972<11.4-1e-8)continue;
      if(rb>.1700001&&4.1+I*da+d+.05+.972<11.8-1e-8)continue;
      if(rb>.2200001&&4.1+I*da+d+.05+.972<12.92-1e-8)continue;
      if(C<lo-1.e-8||c>hi+1.e-8)continue;
      if(d>5.25001&&d-prev>4.20001&&d<8.09999&&q>2.4501&&q<4.14999&&k<22)continue;
      double y=payoff(I,J,t,k)-uprice[I][J];
      if(y>.07)continue;
      y+=fee(I,J,t,k);if(k>=22&&D>=1.5)y=max(y,rig::gain(4+I*da+q,D,d-min(.175,.042*Q),k,da+h));
      auto upd=[&](int n){if(y<p[I][n].sl)p[I][n]={4+I*da,q,D,r,y};};
      if(k>=24)upd(0);
      if(k>=22&&4.1+I*da+d+.05+.103*E>=12.92-1e-8)upd(1);
      if(d-prev<=4.20001)upd(2);
      if(d<=5.25001)upd(3);
      if(d>=8.09999)upd(4);
      if(q<=2.4501)upd(5);
      if(q>=4.14999)upd(6);
    }
   }
  }
 }
 for(int j=0;j<NC;j++){
  point u={0,0,0,0,999};
  for(int i=0;i<NA;i++)if(p[i][j].sl<u.sl)u=p[i][j];
  assert(u.sl>.0005);printf(" %.7g",min(.07,u.sl));
 }
 printf("\n");
}

}
