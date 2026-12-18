// Directed calculations on the whole phase range. Run from audit/extension.
#include "interval.hpp"
#include <vector>
I d(double x){return x==0?I(0):I(dn(x),up(x));}
const int N=500000;
I tail[N+1];
I mass(int a,int b){
 CHECK(-N<=a&&b<=N&&b-a>30000);
 if(a>=0)return tail[a]-tail[b];
 if(b<=0)return tail[-b]-tail[-a];
 return 2*tail[0]-tail[-a]-tail[b];
}
I c[14],u[13],A[21][157],W[13],r[14],G[13],O[13][12],lift[13][11];
int Z[12]={140,165,170,175,180,185,190,195,200,210,220,230};
double peak[2],gmin=100;
I eval(int col,I t){
 I p=0,q=0;
 for(int i=20;i>0;i--){I l=A[i][col]+2*t*p-q;q=p;p=l;}
 return A[0][col]+t*p-q;
}
void read(const char *path,int n){
 ifstream s(path);string w;
 for(int i=0;i<=20;i++)for(int j=0;j<12*n+1;j++){
   CHECK(s>>w); A[i][j]=d(stod(w))/I(8e20);
 }
 CHECK(!(s>>w));
}
void panel(int n,int mode){
 int a[14],b[14];
 I lo[13],hi[13],step=n==12?d(.0045):d(.0002);
 for(int i=0;i<=n;i++){
   I span=step+(mode==0&&(i==1||i==12)?I(0):r[i]);
   a[i]=int(floor(((c[i]-span)*10000).l));
   b[i]=int(ceil(((c[i]+span)*10000).h));
 }
 for(int i=0;i<n;i++){
   lo[i]=mass(b[i],a[i+1])*d(.999999);
   hi[i]=mass(a[i],b[i+1])*d(1.000001);
   if(i==n-1)continue;
   if(n==12){
     G[i]=u[i+1]-u[i]-d(.0027)-d(1.14);
     if(i==0||i==10||i==1||i==9){
       I tr=u[i+1]-u[i]-d(.0027)-d(.96);
       G[i]=imin(d(6.78),tr);
       if(i==0||i==10){
         int j=i==0?2:10,k=i==0?0:11;
         I cc=iabs(c[j]),bb=cc+r[j]+step;
         CHECK((cc-r[j]-step).l>d(23.5).h&&bb.h<d(34.5).l);
         I gap=iabs(u[k])-d(.0046)-bb-d(4.15)-d(.42);
         G[i]=imin(imin(gap,d(7.35)),tr);
         I off=iabs(u[i==0?1:10])-cc;
         CHECK((off-d(.0091)).l>d(3.738).h&&(off+d(.0091)).h<d(4.046).l);
       }
     }
   }else{
     G[i]=u[i+1]-u[i]-d(.0002)-d(1.14);
     if(i==0||i==11){
       CHECK((u[i+1]-u[i]).l>d(8.65).h); G[i]=d(mode==0?7.51:7.40);
     }
     if(i==1||i==10){
       CHECK((u[i+1]-u[i]).l>d(8.07).h);G[i]=d(7.40);
     }
   }
   gmin=min(gmin,G[i].l);
 }
 for(int i=0;i<n;i++){
   I odds[12]={},hp[2]={W[i],W[i]};
   for(int j=0;j<n;j++)if(i!=j){
     I h=0;for(int k=min(i,j);k<max(i,j);k++)h=h+G[k];
     h=imin(h,18);
     I m=hi[j]/lo[i];
     if((i==0&&j==1)||(i==12&&j==11)){
       if(mode==1)h=d(7.80);
       if(mode==2)m=imin(m,280100);
     }
     for(int k=0;k<12;k++){
       I z=frac(Z[k],100),v=m*expo((sq(z+W[i])-sq(h-z))/2);
       odds[k]=odds[k]+v;
       if(k<2)hp[k]=hp[k]+(h+W[i])*v;
     }
   }
   for(int k=0;k<2;k++)peak[k]=max(peak[k],hp[k].h);
   for(int k=0;k<12;k++)O[i][k]=imax(O[i][k],odds[k]);
 }
}
void family(int n,const char *file){
 read(file,n);cout<<file<<endl;
 double r1[]={0,0,.43,.31,.23,.16,0,.16,.23,.31,.43,0,0};
 double r2[]={0,.45,.35,.16,.16,.16,.16,0,.16,.16,.16,.35,.45,0};
 for(int i=0;i<=n;i++)r[i]=d(n==12?r1[i]:r2[i]);
 for(int i=0;i<n;i++){
   W[i]=d(n==13&&(i==0||i==12)?.52:.42);
   for(auto &o:O[i])o=0;
 }
 if(n==13){
  ifstream in("phase/lift13.txt");
  for(auto &row:lift)for(auto &v:row){double z;CHECK(in>>z);v=d(z);}
  for(int j=0;j<12;j++){I sum=0;for(int k=0;k<11;k++)sum=sum+r[k+(k>=6?2:1)]*iabs(lift[j+1][k]-lift[j][k]);CHECK(sum.h<d(.29).l);}
 }
 int m=n==12?512:1024;
 for(int k=0;k<m;k++){
   I v=n==12?d(3.356)*frac(2*k+1,m)/d(3.29462462351828166)-1:frac(3*(2*k+1-m),4*m);
   for(int i=0;i<=n;i++)c[i]=eval(i,v);
   for(int i=0;i<n;i++){
    u[i]=eval(n+1+11*i,v);
    if(n==13||i>0&&i<11)CHECK((c[i+1]-c[i]).l>d(n==13?6.58:6.10).h);
   }
   if(n==12)panel(n,-1);
   else{
     for(int j:{2,11})CHECK(iabs(c[j]).l>d(31.824).h&&iabs(c[j]).h<d(32.1195).l);
     for(int j:{1,12})CHECK(iabs(c[j]).l>d(40.212).h&&iabs(c[j]).h<d(40.531).l);
     for(int j:{0,12})CHECK(iabs(u[j]).l>d(44.56).h);
     for(int mode=0;mode<3;mode++)panel(n,mode);
   }
 }
 double low=100;
 for(int i=0;i<n;i++){
  I w=sq(W[i]),a=w/4,S=0;
  for(int j=0,k=0;j<11500;j++){
   if(j>=50*Z[k])k++;
   I t=frac(j,5000),T=frac(j+1,5000);
   I p=sq(sq(t))-(1+2*a)*sq(T)+sq(a)-3*a;
   S=S+(imin(0,p)*expo(-sq(t)/2)+ipos(p)*expo(-sq(T)*(.5+w/8))/(1+O[i][k]))/5000;
  }
  low=min(low,S.l);
 }
 cout<<"gap floor "<<gmin<<" height ceilings "<<peak[0]<<' '<<peak[1]<<" paired lower "<<low<<endl;
 CHECK(low>d(.10).h&&peak[0]<d(.84).l&&peak[1]<d(3.10).l&&gmin>d(5.39).h);
}
int main(){
 CHECK(fegetround()==FE_TONEAREST&&dn(0)<0&&up(0)>0);constants();cout<<setprecision(12);
 I b=d(3.1),l=d(5.39),F=-d(1.02)*expo(-b*d(1.4))/4;
 for(int j=0;j<8250;j++){
  I t=frac(j,5000),T=frac(j+1,5000),x=t/l;
  I p=sq(t*(1-x))-1+(j>=4000?x*(1-x):I(0));
  if(j>=7000)CHECK(p.l>0);
  F=F+(j>=7000?p:imin(0,p)*expo(b*(T-d(1.4))))/5000;
 }
 cout<<"different cells "<<F.l<<endl;CHECK(F.l>d(.01).h);
 for(int j=N-1;j>=0;j--)tail[j]=tail[j+1]+expo(-sq(frac(2*j+1,20000))/50);
 family(12,"phase/arc.txt");family(13,"extrapolate/wide13.txt");family(13,"ext/extarc.txt");
}
