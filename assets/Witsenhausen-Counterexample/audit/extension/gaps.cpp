// Independent interval version of the panel calculations in ext/gaps.py.
// Compile with -std=c++17 -O3 -ffp-contract=off -fno-fast-math.
#include "interval.hpp"
#include <vector>
I d(double x){return I(dn(x),up(x));}
I B(I v,I z){return ipos(v-sqpos(1-z*v)/(d(.734)*z));}
I Htable[20001],hphi[20001];
I envelope(I z){
 I w=ipos(z),b=(w+root(sq(w)+4))/2,a=d(.241);
 return (d(.047)*expo(a*w)+d(.006)*b*expo(b*(w-b/2)))*expo(a*(ipos(-z)+a/2))/d(.994);
}
void suffix(){
 CHECK((expo(-d(1.58)*d(3.25))).h<d(.006).l);
 CHECK((d(.074)/d(1.58)).h<d(.047).l);
 I a=d(32.47),b=d(39.76);
 CHECK((phi(a/5)*a/(a*a+25)).l>(40001*phi(b/5)/b).h);
 CHECK((d(.03832)*sq(d(7.4)-d(3.25))).l>(d(.22)+sq(d(3.25))/25).h);
 for(int top:{740,780}){
   double best=100;
   for(int i=420;i<top;i++){
    I g=frac(i,100),G=frac(i+43,100),s=0;
    for(int j=1;j<500;j++){
      I z=frac(j,100),w=frac(j+1,100);
      I v=(top==740?40000:280000)*imin(g*expo(g*(z-g/2)),G*expo(G*(z-G/2)));
      s=s+phi(w)*sq(B(g*v/(g+v),z))/100;
    }
    best=min(best,s.l);
   }
   cout<<"trace through "<<top<<" lower "<<best<<endl;CHECK(best>d(.221).h);
 }
 for(int k=-8000;k<=11500;k++){Htable[k+8000]=envelope(grid(k)); hphi[k+8000]=phi(grid(k));}
 double best[3]={1,1,1};
 for(int i=0;i<350;i++){
  bool cv=i<50;int m=i>=100?5:1;
  I t=frac(i,100),u=frac(i+1,100),loss=0,c=0,q=0;
  for(int j=-8000;j<8000;j+=m){
    I z=grid(j),y=grid(j+m),la=ipos(imax(z,-y)),ha=imax(-z,y);
    I H=imax(Htable[j+10*i+8000],Htable[j+m+10*i+8010]);
    if(m==5){
     loss=loss+hphi[8000+max(-j,j+m)]*sqpos(t-H)/200;
     continue;
    }
    I high=hphi[8000+max({0,j,-j-m})]/1000;
    I C=cv?sq(la)-1:z,D=cv?sq(ha)-1:y;
    I A=cv?2*y+imax(u*D,t*D):1+imax(y*t,y*u);
    I lo=cv?2*z+imin(u*C,t*C):1+imin(z*t,z*u);
    I P=C.l>0?imin(H,ipos(A)/C):H;
    loss=loss+high*ipos(P*(A-C*P/2));
    I r=expo(imax(y*t,y*u)+u*u/2);
    if(cv)c=imax(c,d(.11)*r*ipos(-C));
    q=q+high*r*sqpos(-lo);
  }
  if(m==5) best[2]=min(best[2],(loss-d(.22)-u*(d(12.8)-t)/25).l);
  else{
    if(!cv)c=d(.11)*expo(u*u/2-1)/t;
    I rem=(cv?I(1):t-(d(6.4)-t)/25)-loss-c-root(d(.22)*q);
    best[cv?0:1]=min(best[cv?0:1],rem.l);
  }
 }
 cout<<"half curvature, derivative margin, risk margin ";for(double v:best)cout<<v<<" ";cout<<endl;
 CHECK(best[0]>.13&&best[1]>.03&&best[2]>.03);
}
void crossing(int beg,int end,I dd,int lo,int hi,I start){
 double best=100;
 I a[501],z[501],e[501],ratio[490];
 for(int k=lo;k<hi;k++){I l=frac(k,50);ratio[k]=expo((2*start+l)*l/50)-1;}
 for(int j=1;j<beg-50;j++){a[j]=phi(frac(j+1,100))/100;z[j]=frac(j,100);}
 for(int i=beg;i<end;i++){
  I t=frac(i,100),h=frac(i+1,100),g=t-.5;
  for(int j=1;j<beg-50;j++) e[j]=expo(h*(z[j]-h/2));
  for(int k=lo;k<hi;k++){
   I s=frac(k+1,50),w=-d(.22)-(2*h*(s-dd)-t*t)/25;
   for(int j=1;j<beg-50;j++){I P=e[j]*ratio[k];w=w+a[j]*sq(B(P*g/(1+P),z[j]));}
   best=min(best,w.l);
  }
 }
 cout<<"switch "<<beg<<" to "<<end<<" margin "<<best<<endl;
 CHECK(best>d(.005).h);
}
int main(){
 CHECK(fegetround()==FE_TONEAREST&&dn(0)<0&&up(0)>0);constants();cout<<setprecision(12);
 suffix();crossing(350,550,d(3.25),162,483,d(39.76));
 crossing(550,1000,d(3.25),162,362,d(39.76));
 crossing(550,1000,4,200,408,d(40.34));
}
