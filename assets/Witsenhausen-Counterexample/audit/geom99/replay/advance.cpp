#include "guard.hpp"
namespace moveon{
constexpr double da=.25,h=.025;
double trial[3][256][240],conelow[200][1000];
double fastpha[20000];
int units(double x){
 int i=int(round(2000*x));
 CHECK(abs(x-.0005*i)<1.e-8 && i>=0 && i<=150000);
 return i;
}
using Box=rig::I;
Box prob(double x){return rig::qval(units(x));}
Box effort(double c,double r,bool upper){
 int i=units(r),j=units(r+c);
 Box a=rig::frac(i,2000),b=rig::frac(j,2000);
 Box all=25+rig::sq(b)+25*rig::dens[i]/rig::qval(i)*(a-2*b);
 Box part=((25+rig::sq(b))*rig::qval(j)-25*b*rig::dens[j])/rig::qval(i);
 return upper?part:all-part;
}
double upper(double a,double q,double L,double b,double R){
 double r=a+q;
 Box den=prob(r),mn=(prob(a-L)*rig::grid(1001)-prob(a))/den;
 Box eff=rig::grid(40)*(effort(b-q+h,r,false)+effort(b-q,r-da-h,true));
 int x[64],n=0;double m[64];
 for(double d=0;d<q-1.e-8;d+=.25){
   double e=min(q,d+.25);
   m[n]=((prob(a+d)-prob(a+e))/den).h;x[n++]=int(round(200*e));
 }
 int u=int(round(b*1000));
 Box val=0,b0=rig::grid(u),R0=rig::grid(round(1000*R));
 for(int i=150;i<1800;i++){
   double B=fastpha[max({0,i*10-u,u-10-i*10})];
   double p=mn.h*fastpha[i*10];
   for(int j=0;j<n;j++)p+=m[j]*fastpha[i*10-x[j]];
   // An enlarged positive sum, treated as a fixed exact binary64 coefficient.
   double P=rig::up(p*1.000000001);
   Box total=Box(P)+B,theta=b0*B/total;
   bool drop=theta.l>rig::imax(rig::frac(200,i),rig::grid(610)).h;
   val=val+Box(P)*B/total*rig::sq(b0+(drop?Box(0):R0));
 }
 auto err=[](Box d){return rig::phi(d)*(14400/d+480/rig::sq(d)+8/rig::cube(d));};
 return (eff+val/100+err(b0-1.5)+err(18-b0)+rig::frac(1,10000000)).h;
}
void maketrial(){for(int i=0;i<20000;i++)fastpha[i]=rig::phi(rig::grid(i)).h;
 #pragma omp parallel for schedule(dynamic)
 for(int I=0;I<124;I++)for(int J=48;J<230;J++){
   double a=10+(I+1)*da,q=(J+1)*h,L=a<=20?4.78:a<=26?5.1:a<=34?5.65:6.1;
   
   double b=7.26+.06*(a-10)+.32*(q-4);
   trial[0][I][J]=upper(a,q,L,b,.46);
   if(a<=20){
     trial[1][I][J]=upper(a,q,2.7,b-.25,.26);
     trial[2][I][J]=upper(a,q,3.65,b-.15,.35);
   }
 }
 for(int j=0;j<1000;j++){
   Box v=j?rig::root(rig::frac(j,500)):Box(0);
   double cost[800];
   for(int k=0;k<800;k++)cost[k]=(rig::sqpos(v-rig::frac(k+1,500))/100).l;
   for(int i=0;i<184;i++){
      int r=12000+500*i;
      double sum=0;
      for(int k=0;k<800;k++)sum+=rig::dens[r+20*(k+1)].l*cost[k];
      conelow[i][j]=(sum*(1-rig::frac(1,1000000000))/rig::qval(r)).l;
   }
 }
}
double low(double r,double c){
 int i=(int)floor((r-6+1.e-9)*4),j=(int)floor((c+1.e-9)*500);
 CHECK(i>=0 && i<184 && j>=0 && j<1000);
 // The cone is one-Lipschitz in c, accounting for the cell-index slack.
 return conelow[i][j]-1.e-8;
}
constexpr int Nlog=240;
double M[241],prs[Nlog+1][520],fee[Nlog+1][520][6];
void press(){
 Box normal[601];
 for(int k=1;k<=600;k++)normal[k]=rig::phi(rig::frac(k,100))/100;
 for(int j=0;j<=Nlog;j++)M[j]=ee(.1*j);
 for(int i=100;i<500;i++){
   Box d=rig::frac(i,40),B=d+rig::grid(50),g=d-rig::grid(1425);
   Box factor=rig::expo(-rig::sq(B)/2),step=rig::expo(B/100);
   for(int j=0;j<=Nlog;j++){
     Box X=0,F[6]={},p=factor*M[j];
     for(int k=1;k<=600 && 10*k<25*i-1275;k++){
       if(k>=81){
         Box A=rig::frac(k-1,100),Y=g*p/(1+p);
         Box ratio=rig::ipos(Y-rig::sqpos(1-A*Y)/(rig::grid(734)*A))/g;
         X=X+normal[k]*rig::sq(ratio);
       }
       for(int l=0;l<6;l++){
         double w=.0625*(1<<l);
         F[l]=F[l]+normal[k]*w*p/(p+w);
       }
       p=p*step;
     }
     prs[j][i]=max(0.,X.l);
     for(int l=0;l<6;l++)fee[j][i][l]=F[l].l;
   }
 }
}
double eftmin(double D,double r){
 return (rig::grid(40)*(effort(D,r,false)+effort(D+h,r+da+h,true))).l;
}
double lowret(int m,int i,double g,double v){
 double b=0;
 for(int l=0;l<6;l++)b=max(b,g*g*fee[m][i][l]-.0625*(1<<l)*v);
 return b;
}
void cones(){
  double best=100;
  for(int i=0;i<124;i++){
    double a=10+i*da;
    double rho[]={.20,.16,0.,0.},cut[]={4.55,4.95,5.45,5.75};
    for(int j=(a<25?0:3);j<=(a<25?2:3);j++){
      double q=cut[j],c=.032*q*q+rho[j];
      for(int m=0;m<=(a<20?2:0);m++){
        double val=low(a+q,c)-trial[m][i][int(q*40+.5)-1];
        best=min(best,val);
      }
    }
  }
  printf("artificial margin %.7f\n",best);assert(best>.08);
}
double lo[144],hi[144],lr[144],hr[144];
void sweep(bool improved=true){
 struct bad{double a,q,D,V,sl;int im;};constexpr int NN=8;
 bad best[144][NN];
 #pragma omp parallel for schedule(dynamic)
 for(int I=0;I<124;I++){
   lo[I]=lr[I]=1e3;hi[I]=hr[I]=-1e3;for(auto &el:best[I])el={0,0,0,0,99,0};
   double a=10+I*da;
   for(int im=0;im<=(a<20?2:0);im++){
   double L=im==0?(a<20?3.65:a<25?1.9:2.5):im==1?1.9:2.7;
   for(int J=48;J<230;J++){
     double q=J*h,t=q+h,r=a+q;
     double v=trial[im][I][J],rho=a<11.25?.16:a<11.75?.17:.22;
     if(a<25){
       if(q>4.54999)rho=min(rho,.20);
       if(q>4.94999)rho=.16;
       if(q>5.44999)break;
     }
     double mh=.22+.04*t*t;
     double limit=min(mh,rho+.04*t*t);
     if(low(r,.032*q*q)>v+.0002)break;
     double cap=(prob(a-L)/prob(r)-1).l;CHECK(cap>=1);int m=0;while(m<Nlog&&M[m+1]<=cap)m++;
     for(int u=101;u<490;u++){
       double d=u*h,D=d-q,g=d-(t<3.00001?.18:.2)*t,c=.04*sq(pos(max(D,-D-h))),C=.04*max(sq(D),sq(D+h));
       if(c>limit+1.e-8)continue;
       int U=u+(im==0?(a<20?10:(a<25?6:8)):im==1?5:7);
       double lower=max(.032*q*q-C,prs[m][U]*g*g)-1.e-10;
       if(d+.05<7.99){
         double BL=100;
         for(int i=int(d*100+1.e-8);i<=int((d+.05)*100+1.e-8);i++)BL=min(BL,binh[(int)(rho*100+1e-7)-1][i]);
         lower=max(lower,BL);
       }
       
       if(lower+c>limit+1.e-8||low(r,lower+c)>v+.0002)continue;
       double e=D>=0?eftmin(D,r):0;
       for(int k=int(max(0.,lower*100-1.e-7));k<160&&c+k*.01<=limit+1.e-7;k++){
         double V=k*.01;

         double y=low(r,V+c)-v;
         if(y>.005)break;
         if(D>=0&&D<5.99&&k<NV){
            int j=int(floor((r-6+1e-8)/da));
            y=max(y,e+V-mdl[j][u-J][k]-v);
         }
         y+=lowret(m,U,g,V+.01)-1.e-8;
         if(y>.01)continue;
         if(D>=0&&D<5.99&&k<NV&&g>=3.5)y=max(y,rig::gain(r,D,g,k,da+h));
         if(improved && y<=.0001){
           lo[I]=min(lo[I],r+D);hi[I]=max(hi[I],r+.275+1.08*(D+h));
           lr[I]=min(lr[I],r);hr[I]=max(hr[I],r+.275);
         }
         auto upd=[&](int j){if(y<best[I][j].sl)best[I][j]={a,q,D,V,y,im};};
         if(g<=4.20001)upd(0);
         if(q<=2.301)upd(1);
         if(D<1.89999)upd(2);
         if(D>=5.849999)upd(3);
         if(k>=(improved?22:27))upd(4);
         if(k>=(improved?24:27))upd(5);
         if(improved&&D<2.499999&&r+D+.81>=25)upd(6);
         if(improved&&D+h>=(r+D<20?4.78:r+D<26?5.1:r+D<34?5.65:6.1)/1.08-1e-8)upd(7);
       }
     }
   }
 }
 }
 for(int j=0;j<NN;j++){
   bad B={0,0,0,0,100};for(int i=0;i<124;i++){if(best[i][j].sl<B.sl)B=best[i][j];}
   assert(B.sl>.0005);printf(" %.7g",min(.005,B.sl));
 }
 printf("\n");
}

void tally(){
 const double init[][2]={{10.134,19.7},{13.748,19.7},{10.134,15.53}};
 for(int c=0;c<3;c++){
   double l=init[c][0],h0=init[c][1];
   for(int n=3;n<=8;n++){
     if(l>41)break;
     double L=1000,U=-1000,S=1000,V=-1000;
     for(int i=0;i<124;i++)if(10+.25*i<=h0+.00001&&10+.25*(i+1)>=l-.00001){
       L=min(L,lo[i]);U=max(U,hi[i]);S=min(S,lr[i]);V=max(V,hr[i]);
     }
     if(L>U)break;
     printf("range %d step %d next %.6f .. %.6f exit %.6f .. %.6f\n",c,n,L,U,S,V);
     if(n<=4){assert(U<38.50&&V<33.71);}
     if(n==8){assert(L>47.51&&S>43.66);}
     if(c==1&&n==7){assert(L>44.83&&S>41.06);}
     if(c==2&&n==5)assert(V<39.19);
     l=L;h0=U;
   }
 }
}
}
