#include "core.hpp"
namespace local{
double interp(double x,const double* y,int n,double x0,double dx){
 double s=(x-x0)/dx;if(s<=0)return y[0];if(s>=n-1)return y[n-1];
 int i=(int)s;
 return y[i]+(s-i)*(y[i+1]-y[i]);
}
struct box{double v,q;};
box all[]={{.22,4.55},{.2,4.95},{.16,5.45}};
void tilted(){
 double curv[9000],score[25500];
 #pragma omp parallel for schedule(dynamic,50)
 for(int k=0;k<25500;k++){
   double a=k*.0001,d=a+.0001,x=(a+d)*.5;
   if(k<9000){
      double Lv[]={1.68,1.69,1.71,1.75,1.87,2.08,2.43,3.07,4.41,6.},Tv[]={0.,0.,0.,.04,.21,.40,.64,.99,1.64,2.35};
      double l=interp(x,Lv,10,0.,.1),t=interp(x,Tv,10,0.,.1),s=0;
      for(int j=-10000;j<10000;j++){
         double z=j*.001,y=z+.001;
         double h=ee(max(-d*z,-a*z)-a*a*.5),g=ee(min(-d*y,-a*y)-d*d*.5);
         double den=(sq(pos(max(z,-y)))-1)*.5+t*z+l*g;
         assert(den>.1);
         s+=phi(pos(max(z,-y)))*max(sq(z+t-l*d*h),sq(y+t-l*a*g))/den;
      }
      double c=100;
      for(auto v:all)c=min(c,1+l*(a*a-v.v)-.08*t*(v.q-a)-.001*s);
      curv[k]=c;
   }
   score[k]=999;
   if(k<1500)continue;
   double l0[]={0.,.335,.66,.98,1.27,1.54,1.79,1.99,2.17,2.31,2.42,2.5,2.62,2.72};
   double t0[]={1.,.99,.95,.90,.82,.73,.62,.51,.38,.26,.13,.02,0.,0.};
   double l=interp(x,l0,14,0.,.1),t=interp(x,t0,14,0.,.1),m=1;
   if(x>=1.26)m=.8,l=2.30,t=0;
   if(x>=1.38)m=.6,l=1.93,t=0;
   if(x>=1.49)m=.4,l=1.60,t=.035;
   if(x>=1.62)m=.2,l=1.37,t=.1;
   if(x>=1.82)m=.1,l=1.29,t=.1;
   if(x>=2.03)m=0,l=1.26,t=pos(.12-.4*(x-2.08));
   if(x>=2.37)m=0,l=1.19,t=0;
   double U=1-m,s=0;
   for(int j=-10000;j<10000;j++){
     double z=j*.001,y=z+.001;
     double h=ee(max(d*y,a*y)-a*a*.5),g=ee(min(d*z,a*z)-d*d*.5);
     double B=U/d+m*(z-d);
     double den=(B<0?h:g)*B+l-t*y;
     assert(den>.01);
     double p=1+m*min((z-d)*a,(z-d)*d),P=1+m*max((y-a)*a,(y-a)*d);
     double u=(p<0?h:g)*p-t,v=(P>0?h:g)*P-t;
     s+=phi(pos(max(z,-y)))*max(sq(u),sq(v))/den;
   }
   double c=100;
   for(auto v:all){
      double off=a*(m+.5*U)+(a*(1+m)-(l+U/a)*v.v-.001*s)/.08;
      double demand=k<9000?max(5*d,min(3.,d/.18)):v.q;
      c=min(c,off-demand);
   }
   score[k]=c;
 }
 for(auto pair: {pair<int,int>{0,1500},{1500,9000}}){
   auto j=min_element(curv+pair.first,curv+pair.second);assert(*j>(pair.first==0?.17:.031));printf("curvature %.8f at %.5f\n",*j,.0001*(j-curv));
 }
 for(auto p: {pair<int,int>{1500,9000},{9000,25500}}){
   auto j=min_element(score+p.first,score+p.second);assert(*j>.01);printf("shift %.8f at %.5f\n",*j,.0001*(j-score));
 }
}
}
int main(){local::tilted();}
