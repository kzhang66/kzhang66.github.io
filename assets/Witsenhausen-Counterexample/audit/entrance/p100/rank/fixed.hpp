void fixed(){
 for(bool inward:{false,true}){
    double Z[]={1.4,1.6,1.8,1.95,2.05,2.15};
    double M[6]={},maxW=0,minD=100;
    for(int i=0;i<33*Grid;i++){
      Bounds c={1.*i/Grid,1.*(i+1)/Grid};
      auto a=data1[i];auto b=bval(c,a.L),q=qval(c,a.R);
      double Me=inward?b.h/(1-q.h):(1-q.l)/b.l;
      double Mr=1/(Q(up(c.h))*.999999*(inward?1-q.h:b.l));
      double W=.042*(inward?a.R.h:a.L.h),D=a.g.l-.042*(a.L.h+a.R.h);
      maxW=max(maxW,W);minD=min(minD,D);
      int j=0;
      for(double z:Z){
         auto pulse=[&](double d,double r){return (d+.43)*r*press100::ex(.5*((z+.43)*(z+.43)-(d-z)*(d-z)));};
         M[j]=max(M[j],.43+pulse(D,Me)+pulse(D+4.2,Mr));j++;
      }
    }
    printf("INWARD=%d maxW=%.4f minD=%.4f H",inward,maxW,minD);
    for(double h:M)printf(" %.6f",h);
    puts("");
 }
}

void halfchecks(){
 using press100::ex;
 double a=0.,b=-1.02*ex(-1.4*2.25)/3.7;
 constexpr double h=.0001;
 auto integral=[](double x){return .5*x*x+.46*x+.08*max(x-1.4,0.)+.35*max(x-1.6,0.)+1.03*max(x-1.8,0.);};
 for(int i=0;i<19500;i++){
    double x=i*h,y=x+h;
    auto sq=[](double x){return x*x;};
    double t=.215*.215,p=sq(sq(x))-sq(y)*(1+2*t)+sq(t)-3*t;
    if(i<11000)p=min(p,0.);
    a+=h*p*ex(integral(1.1)-integral(p>0?y:x));
    double v=x/4.2,u=sq(x*(1-v))-1.+(i>=8000?v*(1-v):0.);
    if(i<14000)b+=h*min(0.,u)*ex(2.25*(y-1.4));else b+=h*u;
 }
 double R=2.92;
 double debit=.5*press100::pi0*ex(-R*R/2)*(R+2.56+(1.28*1.28+1.25)/R);
 printf("half integral %.9g %.9g debit %.9g\n",a,b,debit);
 assert(a>.1 && b>.008 && debit<.019);
}
