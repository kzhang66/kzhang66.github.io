#pragma once
#include <vector>
#include <algorithm>
#include <cmath>
#include <cassert>
// Include after struct Bounds {double l,h;};
namespace wtie100 {
using std::min;
using std::max;
using std::vector;
constexpr double slope_lo=.021, slope_hi=.042;
// e^x for |x|<240. Safety margins in the tables and queries.
inline double ex(double x){
    x/=2048.; double y=1.;
    for(int i=16;i>=1;--i)y=1+x*y/i;
    for(int i=0;i<11;i++)y*=y;
    return y;
}
constexpr int IG=100, G0=420,G1=1260, IB=100,B0=-1800,B1=1800;
constexpr int IZ=200, Z1=8*IZ;
inline double sq(double x){return x*x;}
constexpr double D=.50,V=.0102, E0=.9949;
inline double Fhi(double t){return 1+V*(ex(D*t)-1-D*t)/(D*D);}
inline double whi(double t){return min(D, V*(D*.5+(ex(D*max(0.,t))-1)/D)/E0);}
struct Table {
    vector<double> rat,hi,lo,absent,den,tails;
    static constexpr int I=200,N=48*I;
    Table(){
        den.resize(N+1);tails.resize(N+1);
        for(int j=0;j<=N;j++)den[j]=ex(-sq(j*1./I)/50.);
        // Integrate from t to 75.
        double s=0;
        for(int j=75*I-1;j>=0;--j){
            double t=j*1./I;
            s+=(ex(-sq(t)/50.)+4*ex(-sq(t+.5/I)/50.)+ex(-sq(t+1./I)/50.))/(6*I);
            if(j<=N)tails[j]=s;
        }
        const int n=B1+1-B0;
        for(int j=B0;j<=B1;j++)rat.push_back(ex(j*1./IB));
        hi.assign(n*(G1-G0),0.);lo.assign(n*(G1-G0),0.);absent.assign(n,0.);
        vector<double> a(n),b(n);
        for(int i=G0;i<G1;i++){
            double l=i*1./IG,h=(i+1.)/IG;
            std::fill(a.begin(),a.end(),0.);std::fill(b.begin(),b.end(),0.);
            for(int k=0;k<=Z1;k++){
                double z=k*1./IZ;
                double fa=(k>0?.398942280401433*ex(-.5*sq(z-.5/IZ))/IZ*(1+3e-6*sq(z)):0.);
                double fb=(k<Z1?.398942280401432*ex(-.5*sq(z+.5/IZ))/IZ*(1-3e-6):0.);
                double self=whi(z),tmin=min(l*(z-l/2),h*(z-h/2));
                double pl=ex(tmin)*E0/Fhi(z);
                double other=l-whi(h-z);
                double opp=(1+(h+D)/4.2)*8*ex(-4.2*(z+1.65))/E0+whi(0);
                // lower H_+ >= max(0, other*pi - opp)
                double tmax=.5*(z*z-sq(max(0.,max(l-z,z-h))));
                double pu=ex(tmax)*Fhi(max(h-z,z-l))/E0;
                double inc=h+whi(z-l)+(1+(h+D)/4.2)*8*ex(4.2*(z-l-1.65))/E0-self;
                if(z<=l+1.65-1.e-9){
                    for(int j=0;j<n;j++){
                        double tl=pl*rat[j],tu=pu*rat[j];
                        a[j]+=fa*sq(self+inc*(tu/(1.+tu)));
                        b[j]+=fb*sq(max(0.,other*(tl/(1.+tl))-opp));
                    }
                } else {
                    for(int j=0;j<n;j++)a[j]+=fa*sq(2*z+11);
                }
                if(i==G0){
                    double t=(max(l,z+1.))*ex(.5*(sq(z)-sq(max(0.,l-z))))/E0;
                    for(int j=0;j<n;j++)absent[j]+=fa*sq(min(2*z+11,self+t*rat[j]));
                }
            }
            // negative part on this half, roundoff, outer tail
            for(int j=0;j<n;j++){
                hi[(i-G0)*n+j]=min(.30,a[j]+.000069);
                lo[(i-G0)*n+j]=max(0.,b[j]-.000001);
            }
        }
        // monotone envelopes in g
        for(int i=G1-2;i>=G0;i--)for(int j=0;j<n;j++){
            int k=(i-G0)*n+j;hi[k]=max(hi[k],hi[k+n]);
        }
        for(int i=G0+1;i<G1;i++)for(int j=0;j<n;j++){
            int k=(i-G0)*n+j;lo[k]=min(lo[k],lo[k-n]);
        }
    }
    double Q(int i)const{return i>=0?tails.at(i):2*tails[0]-tails.at(-i);}
    double M(double x,double len,bool up)const{
        int j=int(std::floor(x*I+(up?1.00001:-.00001)));
        int r=int(std::floor(len*I+(up?1.00001:-.00001)));
        assert(r>3*I);
        return j*1./I-25*(den.at(std::abs(j-r))-den.at(std::abs(j)))/(j>=0?Q(j-r)-Q(j):Q(-j)-Q(r-j))+(up?.000001:-.000001);
    }
    Bounds risk(Bounds g,Bounds ratio)const{
        int n=B1+1-B0;
        int j=std::lower_bound(rat.begin(),rat.end(),ratio.h*1.000001)-rat.begin();
        int m=int(std::lower_bound(rat.begin(),rat.end(),ratio.l*.999999)-rat.begin())-1;
        if(g.l<4.19||g.h>13)return {0.,j==n?.30:min(.30,absent[j]+.000069)};
        int l=max(G0,int(g.l*IG-.00001)),h=int(g.h*IG+.00001);
        assert(l<G1);
        return {m<0||h>=G1?0.:lo[(h-G0)*n+m],j==n?.30:hi[(l-G0)*n+j]};
    }
    Bounds corr(Bounds c,Bounds L)const{
        double mu=M(c.l,L.l,false),mu1=M(c.h,L.h,true);
        return {.04*slope_lo*sq(mu),
            .04*(slope_hi*sq(mu1)+(slope_hi-slope_lo)*min(5.75,sq(L.h)/12.))};
    }
};
#include "sharp.hpp"
inline Bounds div(Bounds u,Bounds v){
    return {v.h<=0?0.:max(0.,u.l)/v.h,v.l<=0?1.e35:max(0.,u.h)/v.l};
}
inline Bounds comp(Bounds v){return {1.-v.h-1e-13,1.-v.l+1e-13};}
}
inline Bounds tie100(Bounds c,Bounds g,Bounds b,Bounds q,Bounds gp,Bounds bp,Bounds qp,Bounds gn,Bounds bn,Bounds qn,Bounds L,Bounds R,Bounds va={0,.011},Bounds vb={0,.011},bool sharp=false){
    using namespace wtie100;
    static const Table a;
    auto p=a.risk(gp,div(bp,comp(qp))),i=a.risk(g,div(comp(q),b)),j=a.risk(g,div(b,comp(q)));
    Bounds next=gn.l<4.19?div(q,comp(q)):div(comp(qn),bn);
    auto k=a.risk(gn,next),u=a.corr(c,L),v=a.corr({-c.h,-c.l},R);
    if(sharp){
      static const Sharp t1(.0102),t2(.0065),t3(.0039);
      const auto &t=max(va.h,vb.h)>.006499?t1:max(va.h,vb.h)>.003899?t2:t3;
      p=t1.risk(gp,div(bp,comp(qp)),p);k=t1.risk(gn,next,k);
      i=t.risk(g,div(comp(q),b),i);j=t.risk(g,div(b,comp(q)),j);
    }
    double l=j.l+k.l-min(.30,p.h+i.h)-v.h+u.l-.000001;
    double h=min(.30,j.h+k.h)-p.l-i.l-v.l+u.h+.000001;
    return {l/(.08*(l>0?g.h:g.l)),h/(.08*(h>0?g.l:g.h))};
}

