void fixed(){
 for(bool inward:{false,true}){
    int Z[]={140,160,180,195,205,215};
    double M[6]={},maxW=0,minD=100;
    for(int i=0;i<33*Grid;i++){
      Bounds c={dd(i,Grid),du(i+1,Grid)};
      auto a=data1[i];auto b=bval(c,a.L),q=qval(c,a.R);
      double Me=inward?du(b.h,ad(1,-q.h)):du(au(1,-q.l),b.l);
      double Mr=du(1,md(Q(up(c.h)),inward?ad(1,-q.h):b.l));
      double W=mu(.04200000001,inward?a.R.h:a.L.h);
      double D=ad(a.g.l,-mu(.04200000001,au(a.L.h,a.R.h)));
      maxW=max(maxW,W);minD=min(minD,D);
      int j=0;
      for(int k:Z){
         auto z=ratd(k,100);
         auto pulse=[&](Ival d,double r){return (d+ratd(43,100))*r*expx(.5*(sqr(z+ratd(43,100))-sqr(d-z)));};
         M[j]=max(M[j],(ratd(43,100)+pulse(D,Me)+pulse(D+ratd(42,10),Mr)).h);j++;
      }
    }
    assert(maxW<.42999 && minD>5.83001);
    assert(M[0]<.45999 && M[1]<.53999 && M[2]<.88999 && M[3]<1.91999);
    printf("INWARD=%d maxW=%.4f minD=%.4f H",inward,maxW,minD);
    for(double h:M)printf(" %.6f",h);
    puts("");
 }
}
void halfchecks(){
 double a=0.,b=(-ratd(102,100)*expx(ratd(-315,100))/ratd(37,10)).l;
 auto integral=[](Ival x){return .5*sqr(x)+ratd(46,100)*x+ratd(8,100)*imax(0.,x-ratd(14,10))+ratd(35,100)*imax(0.,x-ratd(16,10))+ratd(103,100)*imax(0.,x-ratd(18,10));};
 for(int i=0;i<19500;i++){
    Ival x=ratd(i,10000),y=ratd(i+1,10000);
    auto t=sqr(ratd(215,1000));
    double p=(sqr(sqr(x))-sqr(y)*(1+2*t)+sqr(t)-3*t).l;
    if(i<11000)p=min(p,0.);
    a=ad(a,(p*expx(integral(ratd(11,10))-integral(p>0?y:x))/10000).l);
    Ival v=x/ratd(42,10),u=sqr(x*(1-v))-1.+(i>=8000?v*(1-v):Ival(0.));
    if(i<14000)b=ad(b,(min(0.,u.l)*expx(2.25*(y-ratd(14,10)))/10000).l);
    else b=ad(b,dd(u.l,10000));
 }
 auto R=ratd(292,100);
 double debit=(.5*norm()*expx(-.5*sqr(R))*(R+ratd(256,100)+(sqr(ratd(128,100))+1.25)/R)).h;
 printf("half integral %.9g %.9g debit %.9g\n",a,b,debit);
 assert(a>.100001 && b>.008001 && debit<.018999);
}
