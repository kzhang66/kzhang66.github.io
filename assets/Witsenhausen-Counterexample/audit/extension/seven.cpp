#include "interval.hpp"
// All decimal constants with up to 15 significant digits are bracketed.
// Compile with a nearest-rounding compiler and -ffp-contract=off.
I d(double x){return I(dn(x),up(x));}
I Q(I x, bool upper=false){
 I z=x/5, t=1, s=1;
 for(int j=1;j<=(upper?6:5);j++){t=-t*(2*j-1)/sq(z);s=s+t;}
 return phi(z)*s/z;
}
const I V=d(.0008),V5=d(.00055),m=d(44.598),M=d(44.621),L=d(35.89845),U=d(35.90105);
const I q48=Q(d(48.5),true),m6=Q(d(40.37367))-q48,n5=Q(d(31.972085),true);
I B(I v,I a){return ipos(v-sqpos(1-v*a)/(d(.734)*a));}
I incumbent(I ml,I mh){
 const I u=d(44.864);
 I low=0,high=0;
 for(int j=-70000;j<70000;j++){
  I z=frac(j,10000),Z=frac(j+1,10000),y=u+z,Y=u+Z;
  I w=imax(iabs(Y-ml),iabs(y-mh)),r=ipos(mh-y),v=ipos(Y-ml);
  I p6=m6*phi(w)*expo(-V/2);
  I h6=ml-(r+d(.31))*expo(d(.23)*r+V/2)*V;
  I s=Y-L;
  I p5=n5*phi(y-U)*(1+V5*(expo(s/4)-1-s/4)*16);
  I hm=(p6*h6+p5*L)/(p6+p5)-17*phi(y-d(28.05))/(p6+d(8e-11)*phi(Y-L));
  I hp=imin(d(45.2),mh+(v+d(.31))*expo(d(.61)*v+V/2)*V);
  I excess=ipos(hp-u)+q48*d(.4)*(1+v)/p6;
  I pk=phi(ipos(imax(z,-Z)))/10000;
  low=low+pk*sqpos(u-hm);
  high=high+pk*sq(imin(excess,imax(iabs(z),iabs(Z))+root(w*w+76)));
 }
 return low+high+sq(d(49.4)-u)/25+d(2e-6);
}
void shortgap(I l,I h){
 I s=sq(l+m-d(49.4))/25;
 for(int j=-7600;j<-1200;j++){
  I z=frac(j,2000),Z=frac(j+1,2000);
  I p=2200000*expo(-h*(h/2+Z));
  s=s+phi(z)*sq(B((l-d(.61))*p/(1+p),-Z))/2000;
 }
 cout<<"short "<<l.l<<" lower "<<s.l<<endl;
 CHECK(s.l>d(.945).h);
}
void bound(I shift,I ld,int left,int right,int step,I required){
 static I ph[11602]; if(ph[3000].l==0)for(int j=3000;j<=11600;j++)ph[j]=phi(frac(j,2000));
 double best=10;
 I c=d(.61);
 for(int i=left;i<right;i+=step){
  I a=frac(i,2000),b=frac(i+step,2000),l=d(49.4)+a-M-shift,h=d(49.4)+b-m;
  I cost=a*a/25-2*ld*b/25;
  I x=13290000*expo(-h*(h/2-d(5.8))),rate=expo(-h/2000);
  I u=expo(c*(h-d(5.8))),p=expo(c/2000);
  for(int j=-11600;j<-3000;j++){
   I Z=frac(j+1,2000),w=h+Z;
   x=x*rate; u=u*p;
   I A=1+V*(u-1-c*w)/(c*c);
   I F=imin((l-V*w)*x/(1+x),((l-c)*A+c-V*w)*x/(1+x*A));
   I z=1-ld*Z;
   I val=z*sqpos(B(F,-Z)-ld/z)-ld*ld/z;
   cost=cost+val*range(ph[-j],ph[-j-1])/2000;
  }
  best=min(best,cost.l);
 }
 cout<<"delta "<<shift.l<<" lambda "<<ld.l<<" lower "<<best<<endl;
 CHECK(best>required.h);
}
int main(){
 CHECK(fegetround()==FE_TONEAREST&&dn(0)<0&&up(0)>0);constants();cout<<setprecision(13);
 I n6=Q(d(40.36966),true);
 CHECK((m6/q48).l>2210000&&(m6/Q(d(49.4),true)).l>13290000);
 CHECK((n6/Q(d(49.4))).h<13500000 && m6.l>d(3.37e-16).h && (Q(d(31.972109))-n6).l>d(8.05e-11).h);
 CHECK((1+V*(expo(d(.61)*d(8.21))-1-d(.61)*d(8.21))/sq(d(.61))).h<d(1.31).l);
 CHECK((135000000*expo(-d(8.879)*(d(8.879)/2-d(1.5)))*d(1.31)).h<d(.00083).l);
 CHECK((17*expo(-17*I(7))/Q(d(49.4))).h<d(1e-25).l);
 CHECK((1-expo(-d(49.35)*d(.2)/25)).l>d(.32).h);
 CHECK((d(.32)*expo(-d(1.52))).l>d(.069).h);
 double top=0;
 for(int i=0;i<23;i++)top=max(top,incumbent(m+grid(i),m+grid(i+1)).h);
 cout<<"incumbent upper "<<top<<endl;
 CHECK(top<d(.9408).l);
 shortgap(d(5.2),7); shortgap(7,d(7.7));shortgap(d(7.7),d(7.9)); shortgap(d(7.9),8);
 bound(d(.9),0,6390,9800,4,d(.895));bound(d(.15),0,6390,9800,4,d(.927));
 bound(d(.05),0,6390,8300,2,d(.944));bound(d(.05),I(.125),8300,9800,1,d(.9419));
}
