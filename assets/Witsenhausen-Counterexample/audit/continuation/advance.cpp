#include "core.hpp"
namespace moveon{
constexpr double da=.25,h=.025;
double trial[3][256][240],conelow[200][1000];
double fastpha[20000];double upper(double a,double q,double L,double b,double R){
 double r=a+q;
 double tail=Q(r),mn=(Q(a-L)*1.001-Q(a))/tail;
 auto eft=[](double c,double r,int dir){
   double s=r+c;
   double all=25+sq(s)+25*f(r)/Q(r)*(r-2*s);
   double up=((25+sq(s))*Q(s)-25*s*f(s))/Q(r);
   return dir>0?up:all-up;
 };
 double eff=.04*(eft(b-q+h,r,-1)+eft(b-q,r-da-h,1));
 double x[64],m[64];int n=0;
 for(double d=0;d<q-1.e-8;d+=.25){
   double e=min(q,d+.25);
   m[n]=(Q(a+d)-Q(a+e))/tail;x[n++]=.20*e;
 }
 double val=0;
 for(int i=150;i<1800;i++){
   double y=i*.01;
   double B=phi(pos(max(y-b,b-y-.01)));
   double P=mn*phi(y);
   for(int j=0;j<n;j++)P+=m[j]*fastpha[int((y-x[j])*1000+.5)];
   double theta=b*B/(P+B);val+=P*B/(P+B)*sq(b+((theta>max(2/y,.61)+1e-6)?0.:R));
 }
 auto err=[](double d){return phi(d)*(sq(120.)/d+480./sq(d)+8/(d*d*d));};
 return eff+.01*val+err(b-1.5)+err(18-b)+1.e-7;
}
void maketrial(){for(int i=0;i<20000;i++)fastpha[i]=phi(i*.001);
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
 #pragma omp parallel for schedule(dynamic)
 for(int i=0;i<184;i++)for(int j=0;j<1000;j++){
   double r=6+da*i,c=.002*j,m=0;
   for(int k=0;k<800;k++){
      double x=(k+1)*.01;
      m+=.01*f(r+x)*sq(pos(sqrt(c)-.2*x));
   }
   conelow[i][j]=m/Q(r);
 }
}
double low(double r,double c){return conelow[(int)floor((r-6+1e-9)*4)][(int)floor((c+1e-9)*500)];}

constexpr int Nlog=240;
double M[241],prs[Nlog+1][520],fee[Nlog+1][520][6];
void press(){
 for(int j=0;j<=Nlog;j++)M[j]=ee(.1*j);
 #pragma omp parallel for schedule(dynamic)
 for(int j=0;j<=Nlog;j++)for(int i=100;i<500;i++){
   double d=i*h,B=d+.05,g=d-.275-.2*5.75;
   // trace risk lower y in [1,d−.8], z in [1−d,-.8] use p>=M*exp(-Bz-B²/2)
   double X=0;
   for(double z=-.81;z>=max(-6.,1.275-d)+1.e-7;z-=.01){
     double p=M[j]*ee(-B*(z+.01+B*.5));
     double A=-z-.01,Y=g*p/(1+p);X+=.01*phi(z)*sq(pos(Y-sq(pos(1-A*Y))/(.734*A))/g);
   }
   prs[j][i]=X;
   for(double z=-.01;z>=max(-6.,1.275-d)+1.e-7;z-=.01){
     double p=M[j]*ee(-B*(z+.01+B*.5));
     double w=.01*phi(z);
     for(int l=0;l<6;l++){
       double ll=.0625*(1<<l);
       fee[j][i][l]+=w*ll*p/(p+ll);
     }
   }
 }
}
double eftmin(double D,double r){
 auto eft=[](double c,double r,int dir){
   double s=r+c;
   double all=25+sq(s)+25*f(r)/Q(r)*(r-2*s);
   double up=((25+sq(s))*Q(s)-25*s*f(s))/Q(r);
   return dir>0?up:all-up;
 };
 return .04*(eft(D,r,-1)+eft(D+h,r+da+h,1));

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
     int m=0;while(m<Nlog&&M[m+1]*1.0000001<Q(a-L)/Q(r)-1.0000001)m++;
     for(int u=101;u<490;u++){
       double d=u*h,D=d-q,g=d-(t<3.00001?.18:.2)*t,c=.04*sq(pos(max(D,-D-h))),C=.04*max(sq(D),sq(D+h));
       if(c>limit+1.e-8)continue;
       int U=u+(im==0?(a<20?10:(a<25?6:8)):im==1?5:7);
       double lower=max(.032*q*q-C,prs[m][U]*g*g);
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
         y+=lowret(m,U,g,V+.01);
         if(y>.01)continue;
         if(D>=0&&D<5.99&&k<NV&&g>=3.5)y=max(y,relgain(r,D,g,k,da+h));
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
