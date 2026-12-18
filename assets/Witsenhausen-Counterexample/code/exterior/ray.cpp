// Lower bounds for the exterior allocation. Use bootstrap.py.
// All divisions of costs round toward minus infinity. Meter: 1e-23 per ray.
#ifdef NDEBUG
#error Assertions are required
#endif
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>
#include <vector>
using namespace std;
using I = int64_t;
using B = __int128_t;
constexpr I S=10000000000LL, F=10000000000000LL, U=100000000LL;
constexpr int NX=6000, D=25, M=NX/D, N=9500, NB=1000, STEP=10;
using Profile=array<I,M+1>;

I read64(I cap) {
    I x; cin>>x; assert(cin.good() && 0<=x && x<=cap); return x;
}
B readL() {
    string a; cin>>a; assert(cin.good() && !a.empty() && a.size()<=25);
    B u=0;
    for(char c:a) { assert('0'<=c && c<='9'); u=10*u+(c-'0'); }
    assert(u>0 && u<=B(400000000000LL)*F); return u;
}
// t and p have scale F. lambda has scale S. Return a lower bound
// at scale F for t p/(p + lambda t), with the denominator rounded up.
inline I harmonic(I t, B p, I lam) {
    return I(B(t)*p/(p+(B(lam)*t+S-1)/S));
}
// Compute the source-node envelope in S units. The signal and source
// coordinates here have scale 1000. The quadratic coefficient is S/(25*10^6).
Profile envelope(int v0, const vector<I>& cost, I debit) {
    Profile e;
    e.fill(1000*S);
    for(int i=0;i<int(cost.size());++i) {
        assert(0<=cost[i] && cost[i]<10000*S);
        I c=cost[i]-debit;
        for(int j=0;j<=M;++j) {
            I d=v0+i-(49400+D*j);
            e[j]=min(e[j],c+400*d*d);
        }
    }
    return e;
}
I midpoint(const Profile& e, int i) {
    int j=i/D;
    I r=2*(i%D)+1;
    // max(0,...) before division avoids dividing a negative number.
    // S * (.04 * .025^2 / 4 + .0000016) = 78500.
    return max(I(0),(2*D-r)*e[j]+r*e[j+1])/(2*D) - 78500;
}
int main() {
    const I h2=read64(4500000000LL); assert(h2>=4460000000LL);
    const I lam0=read64(7000*S);
    vector<I> lam(NB+1), f(NX), ph(12001);
    for(I& l:lam) l=read64(3*S);
    for(int i=1;i<=NB;++i) assert(lam[i]<lam[i-1] && lam[i]>0);
    for(I& p:f) p=read64(S);
    for(I& p:ph) p=read64(4*F/10);
    vector<B> L(7500);
    vector<I> H(7500), P(600);
    for(int j=0;j<7500;++j) {
        L[j]=readL(); H[j]=read64(h2);
        assert(H[j]>=3596000000LL);
    }
    for(I& p:P) { p=read64(900000*F); assert(p>0); }
    // Receiver losses. Divide first by F*U^2/S, then apply the midpoint
    // discount and bin width. The first division can only lower a term.
    const B scale=B(F)*U*U/S;
    vector<I> lowcost;
    for(int v=44490;v<=49500;++v) {
        B z=0;
        for(int j=0;j<7500;++j) {
            I t=ph[abs(38001+2*j-v)];
            I d=max(I(0),I(v)*(U/1000)-H[j]);
            z+=B(d)*d*harmonic(t,L[j],lam0);
        }
        lowcost.push_back(I((z/scale)*99992/(500*100000)));
    }
    auto low=envelope(44490,lowcost,310000);
    // Last high node (59) keeps only effort. This also covers all v>59.
    vector<vector<I>> c(NB/STEP+1,vector<I>(N+1,0));
    for(int k=0;k<=NB/STEP;++k) for(int i=0;i<N;++i) {
        I v=49500+i;
        I d=v*(U/1000)-h2;
        I z=0;
        for(int j=0;j<600;++j) {
            I t=ph[abs(47005+10*j-int(v))];
            z+=harmonic(t,P[j],lam[STEP*k]);
        }
        c[k][i]=I((B(d)*d*z/scale)*99930/(100*100000));
    }
    vector<I> lev(NX), highcost(N+1);
    vector<B> prefix(NX+1);
    for(int i=0;i<NX;++i) {
        lev[i]=max(I(0),midpoint(low,i));
        prefix[i+1]=prefix[i]+B(f[i])*lev[i];
    }
    B best=prefix[NB]; int idx=NB;
    for(int i=0;i<NB;++i) {
        int k=i/STEP;
        I a=lam[STEP*k], b=lam[STEP*(k+1)], l=lam[i];
        assert(1000*a<1022*b && b<=l && l<=a && b<a);
        for(int j=0;j<=N;++j) {
            B m=B(l-b)*c[k][j]+B(a-l)*c[k+1][j];
            highcost[j]=I(99987*m/(100000*(a-b)));
        }
        auto high=envelope(49500,highcost,620000);
        I mix=max(I(0),min(lev[i],midpoint(high,i))-5000000);
        B z=prefix[i]+B(f[i])*mix;
        for(int j=i+1;j<NX;++j) z+=B(f[j])*max(I(0),midpoint(high,j));
        if(z<best) {best=z; idx=i;}
    }
    cout<<"Tail lower bounds, rounded down in units of 1e-33.\n";
    cout<<"Split at or above 50.4: "<<I(prefix[NB]/S)<<"\n";
    cout<<"Any split: "<<I(best/S)<<" (minimizing bin "<<idx<<")\n";
    
    
}
