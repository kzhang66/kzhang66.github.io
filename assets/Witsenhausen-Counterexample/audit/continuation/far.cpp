#include "core.hpp"
double upperH(double z){
 z=pos(z);double top=0;
 for(int i=0;i<455;i++){
    double t=(i+1)*.01;
    top+=.2*t*ee(.2*t*z)*(Q(25+t-.01)-Q(25+t));
 }
 top+=((z+.607)*ee(.5*z*z)+.91*ee(.91*z))*Q(29.55);
 return top/((Q(22.5)-Q(25))*ee(-.46*z-.46*.46/2));
}
double heights[30001],lowh[30001];
int main(){
 makeQ();
 for(int i=0;i<=30000;i++){
   double y=i*.001-12;
   heights[i]=(y>3.5?1e4:upperH(y))+1e-7;
   lowh[i]=-.46-(y< -1.45+1e-8?1e4:4.2/(1+1.30*ee(4.2*(y+1.45))))-1e-7;
 }
 double score=100,risk=100;
 #pragma omp parallel for reduction(min:score,risk)
 for(int k=0;k<2550;k++){
   double d=.001*k,D=d+.001;
   if(k<900){
     double v=1;
     for(int j=-10000;j<10000;j++){
       double z=j*.001,y=z+.001;
       double C=(sq(pos(max(z,-y)))-1)*.5;
       double w=heights[12000+k+j+2]-d,l=lowh[12000+k+j]-D;
       double mn=min(C*w*w-2*(w>=0?y:z)*w,C*l*l-2*z*l);if(w>=0)mn=min(mn,0.);
       if(C>0){
         double x=min(max(y/C,0.),max(0.,w)),t=max(min(z/C,min(0.,w)),l);
         if(w>=0)mn=min(mn,C*x*x-2*y*x);mn=min(mn,C*t*t-2*z*t);
       }
       v+=.001*mn*phi(mn>0?max(abs(z),abs(y)):pos(max(z,-y)));
     }
     score=min(score,v);
   }else{
     double v=-.22-.04*D*(11.5-D);
     for(int j=-6000;j<4000;j++){
       double z=.001*j;
       v+=.001*phi(max(abs(z),abs(z+.001)))*sq(pos(d-heights[12000+k+j+2]));
     }
     risk=min(risk,v);
   }
 }
 assert(score>.22&&risk>.07);printf("far curvature %.7f, risk %.7f\n",score,risk);
}
