// Checking an outer cut that can precede a center beyond 41.
struct TraceFloor {
 double risk[1601][551]={};
 double bgrid[551];
 TraceFloor(){
   for(int j=100;j<551;j++)bgrid[j]=ex0(j*.04);
   assert(is_sorted(bgrid+100,bgrid+551));
   for(int t=100;t<450;t++){
      auto z=ratd(t,100);
      double A=(wtie100::phi(ratd(t+1,100))/100).l;
      for(int i=400;i<=1200;i++){
          auto d=ratd(i,100),h=ratd(i+1,100);
          double q=md(.99449,wtie100::oddsLow(d,h,z));
          for(int j=100;j<551;j++){
             double f=md(ad(d.l,-.5),wtie100::pd(md(q,bgrid[j])));
             if(md(f,z.l)>1.00001)risk[i][j]=wtie100::addlo(risk[i][j],A,f);
          }
      }
   }
 }
 double at(int i,double b)const{
    int j=upper_bound(bgrid+100,bgrid+551,b)-bgrid-1;
    assert(j>=100 && j<551 && i>=400 && i<=1200 && bgrid[j]<=b);
    return ad(risk[i][j],-1.e-6);
 }
};
void terminal(double low,double high,double target){
 auto label=low<31.7?"[31.59,32.36] beyond 39.65":"[31.87,32.08] beyond 39.93";
 low-=1e-10;high+=1e-10;target+=1e-10;
 using namespace press100;
 const auto &a=wtie100::first();
 const auto &sharp=wtie100::sharp1();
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
       auto in=wtie100::div(pl,{ad(1,-du(1,ad(1,b.l))),au(1,-dd(1,au(1,b.h)))});
       auto P=sharp.risk(prev.g,in,a.risk(prev.g,in));
       auto R=a.risk({0,1e30},{0,du(1,b.l)});
       auto E=a.corr(c,L);
       double rowhi=(sqr(dl.h)/25+min(.30000000001,au(P.h,R.h))-E.l+1.e-6).h;
       double rowlo=(sqr(dl.l)/25+P.l-E.h-1.e-6).l;
       double dmin=max(2.5,squp(max(0.,md(ad(rowlo,-.24000000001),25)))-eps);
       double dmax=min(5.8500000001,squp(max(0.,mu(rowhi,25)))+eps);
       if(dmin>dmax)continue;
       double start=max(4.1999999999,ad(dl.l,dmin)),end=au(dl.h,dmax);
       auto tr=tau(c);Bounds va=variance(c,L),vb={0,.011};
       for(int j=int(100*start)-1;j<100*end+1;j++){
           double d0=.01*j-1.e-8,d1=.01*(j+1)+1.e-8;
           Bounds D=inter(sub({d0,d1},dl),{dmin,dmax});if(empty(D))continue;
           double V=tab.at(j,b.l);
           if(V>.24000000001 || ad(dd(md(D.l,D.l),25),V)>rowhi)continue;
           double W=min(4.699999999,ad(D.l,1.199999999));
           auto Qs=qval(c,D),q=qval(c,{W,4.700000001});
           double e0=du(25,c.l);
           double delta=au(mu(.0740000001,e0),mu(.2000000001,mu(Qs.h,e0)));
           double Fhi=(Ival(D.h)-tr.l+delta+Ival(q.h)*(2*e0+4.850000001)+eps).h;
           auto ratio=index(b.l,ad(1,-q.h));
           delta=au(delta,1.e-6);
           int l=max(0,int((d0-4.2)*500)-1),r=min(NG-1,int((d1+delta-4.2)*500)+1);
           assert(l<=r && au(d1,delta)<12.09999999);
           double g=dd(2100+l,500);assert(au(d1,delta)<ad(g,.08999));
           double x=ad(g,-1.26100001);
           double coeff=mu(mu(au(g,1.0900001),au(b.h,1)),mu(12.5,norm().h));
           double err=mu(coeff,mu(au(x,du(2,x)),expu(-md(x,x)/2)));
           double z=ad(max(4.199999999,ad(g,-.5)),-.26100001);
           double y=ad(ad(g,prev.g.l),-1.1400001);
           auto negfn=[](double v){
              assert(v>=3.);
              return mu(mu(25.01,au(mu(v,v),3)),mu(norm().h,expu(-md(v,v)/2)));
           };
           double neg=au(mu(negfn(z),au(b.h,q.h)),du(negfn(y),Q(up(c.h))));
           double w=au(.5,du(1.010000001,ad(g,-1.400000001))),tt=ad(ad(g,-w),-.00400001);
           double loss=mu(mu(coeff,1.451001),mu(expu(-md(tt,tt)/2),au(1,mu(.04410001,expu(.5*tt)))));
           for(int i=l;i<=r;i++){
             double F=ad(eval(ratio,i,va,vb,false),-au(mu(1.00001,au(err,au(loss,neg))),au(mu(.00008,au(1,ratio.root)),1e-6)));
             margin=min(margin,ad(F,-Fhi));
           }
       }
    }
 }
 printf("terminal %s margin %.9g\n",label,margin);
 assert(margin>(low<31.7?.32901:1.21001) && margin<1e20);
}
