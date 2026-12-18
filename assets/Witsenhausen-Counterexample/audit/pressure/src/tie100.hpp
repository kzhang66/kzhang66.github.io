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
inline double ex(double x){return ex0(x);}
inline double pd(double x){return dd(x,au(1,x));}
inline double pu(double x){return min(1.,du(x,ad(1,x)));}
inline double addhi(double x,double w,double y){return au(x,mu(w,mu(y,y)));}
inline double addlo(double x,double w,double y){return ad(x,md(w,md(y,y)));}
inline Ival phi(Ival x){return norm()*expx(-sqr(x)*.5);}
inline Ival mass(Ival z,int I){
    auto y=phi(z)/I;
    return {md(y.l,.99999699),mu(y.h,au(1.,mu(.00000301,sqr(z+ratd(1,2*I)).h)))};
}
const Ival G0d{4.199999999999,4.200000000001},rbase{1.649999999999,1.650000000001},E0d{.994899999999,.994900000001};
inline double oddsLow(Ival l,Ival h,Ival z){return expd(min((l*(z-l*.5)).l,(h*(z-h*.5)).l));}
inline double oddsHigh(Ival l,Ival h,Ival z){return expu(.5*(sqr(z)-sqr(imax(0.,imax(l-z,z-h)))).h);}
inline Ival remote(Ival h,Ival y){return (1+(h+.5)/G0d)*8*expx(G0d*y)/E0d;}
constexpr int IG=100, G0=420,G1=1260, IB=100,B0=-1800,B1=1800;
constexpr int IZ=200, Z1=8*IZ;
inline double sq(double x){return x*x;}
constexpr double D=.50,V=.0102, E0=.9949;
inline double Fhi(Ival t){return (1+ratd(408,10000)*(expx(.5*t)-1-.5*t)).h;}
inline double whi(Ival t){return min(.5,(ratd(102,10000)*(.25+2*(expx(.5*imax(t,0))-1))/E0d).h);}
struct Table {
    vector<double> rat,hi,lo,absent;
    static constexpr int I=200,N=48*I;
    Table(){

        const int n=B1+1-B0;
        for(int j=B0;j<=B1;j++)rat.push_back(ex(j*1./IB));
        assert(std::is_sorted(rat.begin(),rat.end()));
        hi.assign(n*(G1-G0),0.);lo.assign(n*(G1-G0),0.);absent.assign(n,0.);
        vector<double> a(n),b(n);
        for(int i=G0;i<G1;i++){
            Ival l=ratd(i,IG),h=ratd(i+1,IG);
            std::fill(a.begin(),a.end(),0.);std::fill(b.begin(),b.end(),0.);
            for(int k=0;k<=Z1;k++){
                Ival z=ratd(k,IZ),h2=ratd(1,2*IZ);
                double fa=k?mass(z-h2,IZ).h:0, fb=k<Z1?mass(z+h2,IZ).l:0;
                double self=whi(z),other=ad(l.l,-whi(h-z));
                double pl=dd(md(oddsLow(l,h,z),E0d.l),Fhi(z));
                double upper=du(mu(oddsHigh(l,h,z),Fhi(imax(h-z,z-l))),E0d.l);
                double opp=au(remote(h,-z-rbase).h,whi(0));
                double inc=(h+whi(z-l)+remote(h,z-l-rbase)-self).h;
                assert(inc>0 && other>0);
                if(k<2*i+330){
                    for(int j=0;j<n;j++){
                        double tl=md(pl,rat[j]),tu=mu(upper,rat[j]);
                        a[j]=addhi(a[j],fa,au(self,mu(inc,pu(tu))));
                        b[j]=addlo(b[j],fb,max(0.,ad(md(other,pd(tl)),-opp)));
                    }
                }else{
                    for(int j=0;j<n;j++)a[j]=addhi(a[j],fa,(2*z+11).h);
                }
                if(i==G0){
                    double t=(imax(l,z+1)*expx(.5*(sqr(z)-sqr(imax(0,l-z))))/E0d).h;
                    for(int j=0;j<n;j++)absent[j]=addhi(absent[j],fa,min((2*z+11).h,au(self,mu(t,rat[j]))));
                }
            }
            // negative part on this half, roundoff, outer tail
            for(int j=0;j<n;j++){
                hi[(i-G0)*n+j]=min(.30000000001,a[j]+.000072);
                lo[(i-G0)*n+j]=max(0.,ad(b[j],-.000004));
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
    double M(double x,double len,bool upward)const{
        int j=int(std::floor(x*I+(upward?1.00001:-.00001)));
        int r=int(std::floor(len*I+(upward?1.00001:-.00001)));
        assert(r>3*I);
        auto h=mean_end(5*j,5*r);
        return upward?h.h:h.l;
    }
    Bounds risk(Bounds g,Bounds ratio)const{
        int n=B1+1-B0;
        int j=std::lower_bound(rat.begin(),rat.end(),ratio.h*1.000001)-rat.begin();
        int m=int(std::lower_bound(rat.begin(),rat.end(),ratio.l*.999999)-rat.begin())-1;
        if(g.l<4.19||g.h>13)return {0.,j==n?.30000000001:min(.30000000001,absent[j]+.000069)};
        int l=max(G0,int(g.l*IG-.00001)),h=int(g.h*IG+.00001);
        assert(l<G1);
        return {m<0||h>=G1?0.:lo[(h-G0)*n+m],j==n?.30000000001:hi[(l-G0)*n+j]};
    }
    Bounds corr(Bounds c,Bounds L)const{
        double x=M(c.l,L.l,false),y=M(c.h,L.h,true);
        assert(x>0 && y>=x);
        return {md(.00083999999999,md(x,x)),
            au(mu(.00168000000001,mu(y,y)),mu(.00084000000001,min(5.75,du(mu(L.h,L.h),12.))))};
    }
};
#include "sharp.hpp"
inline const Table &first(){static const Table a;return a;}
inline const Sharp &sharp1(){static const Sharp t(.0102);return t;}
inline const Sharp &sharp2(){static const Sharp t(.0065);return t;}
inline const Sharp &sharp3(){static const Sharp t(.0039);return t;}
inline Bounds div(Bounds u,Bounds v){
    return {v.h<=0?0.:dd(max(0.,u.l),v.h),v.l<=0?1.e35:du(max(0.,u.h),v.l)};
}
inline Bounds comp(Bounds v){return {ad(1.,-v.h),au(1.,-v.l)};}
}
inline Bounds tie100(Bounds c,Bounds g,Bounds b,Bounds q,Bounds gp,Bounds bp,Bounds qp,Bounds gn,Bounds bn,Bounds qn,Bounds L,Bounds R,Bounds va={0,.011},Bounds vb={0,.011},bool sharp=false){
    using namespace wtie100;
    const auto &a=first();
    auto p=a.risk(gp,div(bp,comp(qp))),i=a.risk(g,div(comp(q),b)),j=a.risk(g,div(b,comp(q)));
    Bounds next=gn.l<4.19?div(q,comp(q)):div(comp(qn),bn);
    auto k=a.risk(gn,next),u=a.corr(c,L),v=a.corr({-c.h,-c.l},R);
    if(sharp){
      const auto &t1=sharp1(),&t2=sharp2(),&t3=sharp3();
      const auto &t=max(va.h,vb.h)>.006499?t1:max(va.h,vb.h)>.003899?t2:t3;
      p=t1.risk(gp,div(bp,comp(qp)),p);k=t1.risk(gn,next,k);
      i=t.risk(g,div(comp(q),b),i);j=t.risk(g,div(b,comp(q)),j);
    }
    double l=ad(ad(ad(ad(j.l,k.l),-min(.30000000001,au(p.h,i.h))),-v.h),u.l)-.000004;
    double h=au(au(au(au(min(.30000000001,au(j.h,k.h)),-p.l),-i.l),-v.l),u.h)+.000004;
    auto E=Ival(l,h)/(ratd(8,100)*Ival(g.l,g.h));
    return {E.l,E.h};
}

