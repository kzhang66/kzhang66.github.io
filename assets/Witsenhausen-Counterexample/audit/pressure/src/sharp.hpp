// Included inside wtie100. Sharper mean-risk integrals when the two adjacent cells are known.
struct Coeff {
  double al,ah,bl,bh;
};
inline Ival psi(Ival x,int k){
    assert(mag(x)<6);
    Ival p=1;
    for(int i=38;i>k;i--)p=1+x*p/i;
    return widen(k==1?p:.5*p,1e-11);
}
inline Coeff coef(double a,double b){
    Coeff e={1e8,-1e8,1e8,-1e8};
    for(int j=-32;j<32;j++){
        Ival w={j/64.,(j+1)/64.},t=Ival(a,b)-.5*w,tt=w*t;
        auto p=t*Ival{psi(tt.l,1).l,psi(tt.h,1).h};
        auto q=sqr(t)*Ival{psi(tt.l,2).l,psi(tt.h,2).h}-.5;
        e.al=min(e.al,p.l);e.ah=max(e.ah,p.h);
        e.bl=min(e.bl,q.l);e.bh=max(e.bh,q.h);
    }
    return {e.al-.000002,e.ah+.000002,e.bl-.000002,e.bh+.000002};
}
struct Sharp {
   static constexpr int J=65,N=2*J*11+1,Z=250,I=100,L=615,H=855,K=7*Z;
   vector<double> r,hi,lo;
   Sharp(double vv) {

      for(int j=0;j<N;j++) r.push_back(ex((j-(N-1)/2)*1./J));
      assert(std::is_sorted(r.begin(),r.end()));
      hi.assign(N*(H-L),0);lo.assign(N*(H-L),0);
      vector<Coeff> a(K+1),b(6*Z+K+5*Z+1);
      for(int k=0;k<=K;k++)a[k]=coef(dd(k,Z),du(k,Z));
      for(int k=0;k<int(b.size());k++)b[k]=coef((k-10*Z)*1./Z-.00601,(k-10*Z)*1./Z+.00601);
      vector<double> up(N),lw(N);
      for(int i=L;i<H;i++){
         Ival l=ratd(i,I),h=ratd(i+1,I);
         std::fill(up.begin(),up.end(),0.);std::fill(lw.begin(),lw.end(),0.);
         for(int k=0;k<=K;k++){
            Ival z=ratd(k,Z),h2=ratd(1,2*Z);
            double uu=k?mass(z-h2,Z).h:0,ll=k==K?0:mass(z+h2,Z).l;
            int ix=((2*i+1)*Z+I)/(2*I);
            assert(abs(2*I*ix-(2*i+1)*Z)==50);
            auto p=a[k],q=b[k+10*Z-ix];
            double lowE=oddsLow(l,h,z),highE=oddsHigh(l,h,z);
            double dif=remote(h,-z-rbase).h,far=remote(h,z-l-rbase).h;
            double v=au(vv,1e-13),gain=du(v,ad(1,-.5*v));
            for(int j=0;j<N;j++){
                double f=pd(md(lowE,r[j])),e=pu(mu(highE,r[j]));
                double s=md(l.l,f),t=mu(h.h,e);
                double r1=md(l.l,ad(1.,-e)),r2=mu(h.h,au(1.,-f));
                double a0=ad(p.al,-mu(p.bh,p.bh<0?s:t)),a1=au(p.ah,-md(p.bl,p.bl<0?t:s));
                double b0=ad(q.al,md(q.bl,q.bl<0?r2:r1)),b1=au(q.ah,mu(q.bh,q.bh<0?r1:r2));
                double la=md(gain,ad(md(min(a0,0.),au(1.,-f)),md(min(b0,0.),e)));
                double ha=mu(gain,au(mu(max(a1,0.),au(1.,-f)),mu(max(b1,0.),e)));
                up[j]=addhi(up[j],uu,au(au(t,ha),far));
                lw[j]=addlo(lw[j],ll,max(0.,ad(ad(s,la),-dif)));
            }
         }
         for(int j=0;j<N;j++){
            hi[(i-L)*N+j]=up[j]+.000064;
            lo[(i-L)*N+j]=max(0.,ad(lw[j],-.000004));
         }
      }
      for(int i=H-2;i>=L;i--)for(int j=0;j<N;j++){int k=(i-L)*N+j;hi[k]=max(hi[k],hi[k+N]);}
      for(int i=L+1;i<H;i++)for(int j=0;j<N;j++){int k=(i-L)*N+j;lo[k]=min(lo[k],lo[k-N]);}
   }
   Bounds risk(Bounds g,Bounds ratio,Bounds orig) const{
       if(g.l<6.14 || g.h>8.56)return orig;
       int i=int(g.l*I-.00001),j=int(g.h*I+.00001);
       if(i<L||j>=H)return orig;
       int u=std::lower_bound(r.begin(),r.end(),ratio.h*1.000001)-r.begin();
       int t=int(std::lower_bound(r.begin(),r.end(),ratio.l*.999999)-r.begin())-1;
       if(u<N) orig.h=min(orig.h,hi[(i-L)*N+u]);
       if(t>=0)orig.l=max(orig.l,lo[(j-L)*N+t]);
       return orig;
   }
};

