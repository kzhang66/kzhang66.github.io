// Checking an outer cut that can precede a center beyond 41.
struct TraceFloor {
 double risk[1601][551]={};
 TraceFloor(){
   using namespace press100;
   double bgrid[551];for(int j=100;j<551;j++)bgrid[j]=ex(j*.04);
   for(int t=100;t<450;t++){
      double z=.01*t,A=.01*pi0*ex(-.5*(z+.01)*(z+.01));
      for(int i=400;i<=1200;i++){
          double d=.01*i,h=d+.01;
          double q=.99449*ex(min(d*(z-d/2),h*(z-h/2)));
          for(int j=100;j<551;j++){
             double r=q*bgrid[j],f=(d-.5)*r/(1+r);
             if(f*z>1.00001)risk[i][j]+=A*f*f;
          }
      }
   }
 }
 double at(int i,double b)const{
    int j=int(press100::logarithm(b)*25-1.e-5);
    assert(j>=100 && j<551 && i>=400 && i<=1200);
    return risk[i][j]-1.e-6;
 }
};
void terminal(double low,double high,double target){
 using namespace press100;
 static const wtie100::Table a;
 static const wtie100::Sharp sharp(.0102);
 static const TraceFloor tab;
 double margin=1.e30;
 for(int k=int(low*100)-1;k<=int(high*100)+1;k++){
    Bounds p=inter({.01*k-eps,.01*(k+1)+eps},{low,high});
    if(empty(p))continue;
    auto prev=get(p);auto pl=bval(p,prev.L);
    for(int t=3730;t<4000;t++){
       Bounds c={.01*t-eps,.01*(t+1)+eps};
       if(c.l>target)break;
       auto L=inter(sub(c,p),prev.R);
       auto dl=inter(sub(L,prev.dr),baseL);
       if(empty(dl)||empty(L))continue;
       auto b=bval(c,L);
       auto in=wtie100::div(pl,{1-1./(1+b.l)-eps,1-1./(1+b.h)+eps});
       auto P=sharp.risk(prev.g,in,a.risk(prev.g,in));
       auto R=a.risk({0,1e30},{0,1./b.l});
       auto E=a.corr(c,L);
       double rowhi=.04*dl.h*dl.h+min(.30,P.h+R.h)-E.l+1.e-6;
       double rowlo=.04*dl.l*dl.l+P.l-E.h-1.e-6;
       double dmin=max(2.5,sqrt(max(0.,(rowlo-.24)/.04))-eps);
       double dmax=min(5.85,sqrt(max(0.,rowhi/.04))+eps);
       if(dmin>dmax)continue;
       double start=max(4.2,dl.l+dmin),end=dl.h+dmax;
       auto tr=tau(c);Bounds va=variance(c,L),vb={0,.011};
       for(int j=int(100*start)-1;j<100*end+1;j++){
           double d0=.01*j-1.e-8,d1=.01*(j+1)+1.e-8;
           Bounds D=inter(sub({d0,d1},dl),{dmin,dmax});if(empty(D))continue;
           double V=tab.at(j,b.l);if(V>.24 || .04*D.l*D.l+V>rowhi)continue;
           double W=min(4.7,D.l+1.2);
           auto Qs=qval(c,{D.l,D.h}),q=qval(c,{W,4.7});
           double e0=25/c.l;
           double Fhi=D.h-tr.l+.074*e0+.20*Qs.h*e0+q.h*(2*e0+2.4+2.45)+eps;
           
           auto ratio=index(b.l,1-q.h);
           double delta=.074*e0+.20*Qs.h*e0+1.e-6;
           int l=max(0,int((d0-4.2)*500)-1),r=min(NG-1,int((d1+delta-4.2)*500)+1);
           assert(l<=r && d1+delta<12.1);
           double g=4.2+l*.002;
           double x=g-1.261;
           double err=(g+.09+1.)*(b.h+1.)/.08*(x+2/x)*pi0*ex(-x*x/2);
           double z=max(4.2,g-.5)-.261;
           double neg=25.01*(z*z+3)*pi0*ex(-z*z*.5)*(b.h+q.h);
           double y=g+prev.g.l-1.-.14;
           neg+=25.01*(y*y+3)*pi0*ex(-y*y*.5)/Q(up(c.h));
           double w=.5+1.01/(g-1.4),tt=g-w-.004;
           double loss=(g+.09+1.)*1.451/.08*(b.h+1.)*pi0*ex(-tt*tt/2)*(1+.0441*ex(tt*.5));
           for(int i=l;i<=r;i++){
             double F=eval(ratio,i,va,vb,false)-1.00001*(err+loss+neg)-.00002*(1+ratio.root)-1e-6;
             margin=min(margin,F-Fhi);
           }
       }
    }
 }
 printf("terminal [%.3f,%.3f] above %.4f margin %.7g\n",low,high,target,margin);
 assert(margin>.0001);
}
