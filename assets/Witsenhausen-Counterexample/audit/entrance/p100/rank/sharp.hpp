// Included inside wtie100. Sharper mean-risk integrals when the two adjacent cells are known.
struct Coeff {
  double al,ah,bl,bh;
};
inline double psi(double x,int k){
    if(std::abs(x)>.05)return k==1?(ex(x)-1)/x:(ex(x)-1-x)/(x*x);
    double y=1.;
    for(int i=16;i>k;i--)y=1+x*y/i;
    return k==1?y:y*.5;
}
inline Coeff coef(double a,double b){
   Coeff e={1e8,-1e8,1e8,-1e8};
   for(int j=-32;j<32;j++){
       double u=j/64.,v=(j+1)/64.;
       double l=a-.5*v,h=b-.5*u;
       double m=std::min({u*l,u*h,v*l,v*h});
       double M=std::max({u*l,u*h,v*l,v*h});
       double a0=psi(m,1),a1=psi(M,1);
       e.al=min(e.al,l*(l<0?a1:a0));e.ah=max(e.ah,h*(h<0?a0:a1));
       e.bl=min(e.bl,sq(max(0.,max(l,-h)))*psi(m,2)-.5);
       e.bh=max(e.bh,max(sq(l),sq(h))*psi(M,2)-.5);
   }
   return {e.al-.000002,e.ah+.000002,e.bl-.000002,e.bh+.000002};
}
struct Sharp {
   static constexpr int J=65,N=2*J*11+1,Z=250,I=100,L=615,H=855,K=7*Z;
   vector<double> r,hi,lo;
   Sharp(double vv) {
      for(int j=0;j<N;j++) r.push_back(ex((j-(N-1)/2)*1./J));
      hi.assign(N*(H-L),0);lo.assign(N*(H-L),0);
      vector<Coeff> a(K+1),b(6*Z+K+5*Z+1);
      for(int k=0;k<=K;k++)a[k]=coef(k*1./Z,k*1./Z);
      for(int k=0;k<int(b.size());k++)b[k]=coef((k-10*Z)*1./Z-.00601,(k-10*Z)*1./Z+.00601);
      vector<double> unit(N),up(N),lw(N);
      for(int i=L;i<H;i++){
         double l=i*1./I,h=(i+1.)/I;
         std::fill(up.begin(),up.end(),0.);std::fill(lw.begin(),lw.end(),0.);
         for(int k=0;k<=K;k++){
            double z=k*1./Z,uu=k?(.398942280401433/Z)*ex(-.5*sq(z-.5/Z))*(1.+3e-6*sq(z)):0;
            double ll=k==K?0:(.398942280401432/Z)*ex(-.5*sq(z+.5/Z))*(1.-3e-6);
            auto p=a[k],q=b[k+10*Z-int((i+.5)*Z/I+.5)];
            double lowE=ex(min(l*(z-l/2),h*(z-h/2)));
            double highE=ex((z*z-sq(max(0.,max(l-z,z-h))))/2);
            double dif=(1+(h+D)/4.2)*8*ex(-4.2*(z+1.65))/E0;
            double far=(1+(h+D)/4.2)*8*ex(4.2*(z-l-1.65))/E0;
            double dll=1/(1-.50001*vv);
            // Bound each correction by the unfavorable signed part.
            for(int j=0;j<N;j++){
                double f=lowE*r[j],e=highE*r[j];
                f=f/(1+f);e=e/(1+e);
                double s=l*f,t=h*e;
                double a0=p.al-max(p.bh*t,p.bh*s),a1=p.ah-min(p.bl*t,p.bl*s);
                double b0=q.al+min(q.bl*l*(1-e),q.bl*h*(1-f)),b1=q.ah+max(q.bh*l*(1-e),q.bh*h*(1-f));
                double la=vv*(min(a0,0.)*(1-f)+min(b0,0.)*e)*dll;
                double ha=vv*(max(a1,0.)*(1-f)+max(b1,0.)*e)*dll;
                up[j]+=uu*sq(t+ha+far);
                lw[j]+=ll*sq(max(0.,s+la-dif));
            }
         }
         for(int j=0;j<N;j++){
            hi[(i-L)*N+j]=up[j]+.000061;
            lo[(i-L)*N+j]=max(0.,lw[j]-.000001);
         }
      }
      for(int i=H-2;i>=L;i--)for(int j=0;j<N;j++){int k=(i-L)*N+j;hi[k]=max(hi[k],hi[k+N]);}
      for(int i=L+1;i<H;i++)for(int j=0;j<N;j++){int k=(i-L)*N+j;lo[k]=min(lo[k],lo[k-N]);}
   }
   Bounds risk(Bounds g,Bounds ratio,Bounds orig) const{
       int i=int(g.l*I-.00001),j=int(g.h*I+.00001);
       if(i<L||j>=H)return orig;
       int u=std::lower_bound(r.begin(),r.end(),ratio.h*1.000001)-r.begin();
       int t=int(std::lower_bound(r.begin(),r.end(),ratio.l*.999999)-r.begin())-1;
       if(u<N) orig.h=min(orig.h,hi[(i-L)*N+u]);
       if(t>=0)orig.l=max(orig.l,lo[(j-L)*N+t]);
       return orig;
   }
};

