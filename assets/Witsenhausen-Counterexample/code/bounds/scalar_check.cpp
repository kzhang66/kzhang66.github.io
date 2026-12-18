// Check the scalar inequalities for the lower bound, including every entry
// of gridrisk.txt.  Run in the directory with that file.
// g++ -std=c++17 -O3 -fno-fast-math -ffp-contract=off scalar_check.cpp -o scalar_check
// Requires strict IEEE 754 binary64 arithmetic and normal gradual underflow.
#include <algorithm>
#include <array>
#include <cmath>
#include <cstdlib>
#include <fstream>
#include <iomanip>
#include <iostream>
#include <limits>
#include <cfenv>
#include <cfloat>
using namespace std;
static_assert(numeric_limits<double>::is_iec559 && numeric_limits<double>::digits==53 && FLT_EVAL_METHOD==0);
#ifdef __FAST_MATH__
#error Strict IEEE arithmetic required.
#endif
#define CHECK(test) do { if(!(test)){ cerr << "Failure on line " << __LINE__ << ": " << #test << endl; exit(1); } } while(false)

inline double dn(double x) {return nextafter(x,-INFINITY);}
inline double up(double x) {return nextafter(x, INFINITY);}
struct I {
    double l,h;
    I(double x=0): l(x), h(x) {}
    I(double a,double b):l(a),h(b){}
};
I frac(int64_t a,int64_t b) { // integer arguments below 2^53
    double r=double(a)/double(b);
    return a==0 ? I(0) : I(dn(r),up(r));
}
I operator+(I a,I b) {return {dn(a.l+b.l),up(a.h+b.h)};}
I operator-(I a,I b) {return {dn(a.l-b.h),up(a.h-b.l)};}
I operator-(I a) {return {-a.h,-a.l};}
I operator*(I a,I b) {
    if(a.l>=0 && b.l>=0) return {dn(a.l*b.l),up(a.h*b.h)};
    auto v=minmax({a.l*b.l,a.l*b.h,a.h*b.l,a.h*b.h});
    return {dn(v.first),up(v.second)};
}
I operator/(I a,I b) {
    CHECK(b.l>0);
    if(a.l>=0) return {dn(a.l/b.h),up(a.h/b.l)};
    return a*I(dn(1/b.h),up(1/b.l));
}
I sq(I a) {return a*a;}
I cube(I a) {return sq(a)*a;}
I sqpos(I a) {return sq(I(max(0.,a.l),max(0.,a.h)));}

// Taylor remainder at 0 <= u <= 5/32 is at most 2*(5/32)^17/17! < 2^-80.
I expo(I a) {
    CHECK(a.l>=-80 && a.h<=80);
    if(a.h<0) return I(1)/expo(-a);
    if(a.l<0) return {dn(1/expo(-a.l).h),expo(a.h).h};
    I u=a*I(0x1p-9), s=1;
    for(int j=16;j>0;--j) s=1+s*u/j;
    s=s+I(0,0x1p-80);
    for(int j=0;j<9;++j) s=sq(s);
    return s;
}
I phi0(frac(39894228040143LL,100000000000000LL).l,
       frac(39894228040144LL,100000000000000LL).h);
I atan_inverse(int k){
    // Alternating series enclosed by 14 and 15 terms.
    I u=frac(1,k), t=u, s=0;
    for(int j=0;j<14;++j){ s=s+t/(2*j+1); t=-t*sq(u); }
    return {s.l,(s+t/29).h};
}
void constants(){
    I pi=16*atan_inverse(5)-4*atan_inverse(239);
    CHECK((2*pi*sq(phi0.l)).h<1 && (2*pi*sq(phi0.h)).l>1);
    CHECK((sq(pi)*frac(765,1000)/8).h < sq(frac(972,1000)).l); // pi/(2 omega)
    CHECK((sq(pi)*frac(765,1000)/2).l > sq(frac(19,10)).h);    // pi/omega
}
I phi(I x){return phi0*expo(-sq(x)/2);}

void ode(){
    I t=frac(765,1000), c=frac(11,10), a=1-t/2;
    I mass=0, integral=0;
    for(int j=0;j<110000;j++){
        I z=frac(j,100000), b=frac(j+1,100000), p=phi(z);
        mass=mass+p;
        integral=integral+sq(b)*p/(a+t*sq(z)/2);
    }
    I tail=I(.5)-mass/100000;
    CHECK(tail.l>0 && (c*tail).l>(a*phi(c)).h);
    I value=t-2*sq(t)*(integral/100000+sq(phi(c))/(tail+t*c*phi(c)/2));
    CHECK(value.l>frac(35040,100000).h);
    cout<<"ODE lower "<<value.l<<endl;
}

// Positive series for F2(u), exp(u) F2(-u) and the reflection of F1.
// 0 <= u <= 14. Both omitted tails are bounded by
// 90 * 14^70 / 72! < 2^-65. Values at y=i/5000.
constexpr int R=70000;
double F[2*R+1], G[2*R+1];   // upper F1, lower F2
void make_F(){
    for(int i=0;i<=R;i++){
        I u=frac(i,5000), t=I(.5), g=0, h=0;
        for(int k=0;k<70;++k) {
            g=g+t;
            h=h+(k+1)*t;
            t=t*u/(k+3);
        }
        g=g+I(0,0x1p-65); h=h+I(0,0x1p-65);
        I f=1+u*g, e=1+u*f;
        F[R+i]=f.h; G[R+i]=g.l;
        F[R-i]=(f/e).h; G[R-i]=(h/e).l;
    }
}
int fl(int x,int b) {return x>=0 ? x/b : -((-x+b-1)/b);}
int weight100(int x,int y){ // w(x/y) for x/y >= 0
    return 5*x>=14*y ? 100 : 5*x>=13*y ? 95 : 5*x>=12*y ? 76 :
           4*x>=9*y ? 52 : x>=2*y ? 27 : 10;
}

// Upper bound on the concave maximum. No accuracy is needed from the
// bisection choosing a point of tangency. The tangent is checked separately.
I need(int j, I W){
    I d=frac(j,2000), b=frac(4,1000000)*sq(d);
    I B=frac(4,100)-frac(38425,1000000)-frac(3,1000)*W;
    double cap=j ? min(37.,frac(6900,j).h) : 37.;
    CHECK(B.l>0 && (frac(8,100)-2*B*37).h<0);
    double lo=0, hi=cap;
    for(int k=0;k<45;++k){
        double t=(lo+hi)/2;
        if(.08-2*B.l*t-4*b.l*t*t*t>0) lo=t; else hi=t;
    }
    I t=lo, grad=frac(8,100)-2*B*t-4*b*cube(t);
    I v=frac(8,100)*t-frac(4,100)-B*sq(t)-b*sq(sq(t));
    return v+grad*(I(0,cap)-t);
}
void projection(){
    make_F();
    constexpr int n=12000;
    struct Data{ double w, den0, ph, base, num; };
    static Data cell[n];
    for(int i=-6000;i<6000;++i){
        int z=i<0?-i-1:i;
        I w=frac(weight100(z,500),100);
        cell[i+6000]={w.h,(1-w).l,(phi(frac(z,500))/500).h,0,0};
    }
    I W[]={0,frac(1,100),frac(2,100),frac(4,100),frac(6,100),frac(8,100),
           frac(10,100),frac(12,100),frac(14,100),frac(16,100)};
    I q[34];
    for(int k=0;k<=33;k++) q[k]=frac(k,10);
    const I goal=frac(1,100000); // slack to certify
    double worst=1;
    for(int j=0;j<1920;j++){
        I d2(frac(j*j,4000000).l,frac((j+1)*(j+1),4000000).h);
        for(int i=-6000;i<6000;++i){
            // x=z-d/2, y=d*x. x endpoints in units of 1/4000.
            int l=8*i-j-1, r=l+9;
            int L=R+fl(min(j*l,(j+1)*l),1600), H=R-fl(-max(j*r,(j+1)*r),1600);
            CHECK(L>=0 && H<=2*R && L<=H);
            int64_t mn=max({0,l,-r}), mx=max(-l,r);
            auto& c=cell[i+6000];
            c.base=(frac(mn*mn,16000000)*G[L]-.5).l;
            c.num=(frac(mx*mx,16000000)*sq(F[H])*c.ph).h;
            if(c.w<1) c.num=up(c.num*d2.h);
        }
        I rhs[10];
        for(int b=0;b<10;++b) rhs[b]=need(j,W[b]);
        bool good[9]={};
        int todo=9;
        for(int k=0;k<=33 && todo;k++){
            double loss=0; bool ok=true;
            for(const auto& c: cell){
                double a=dn(c.base-up(q[k].h*c.w));
                double den=c.w>=1 ? a : dn(c.den0+dn(a*(a>=0?d2.l:d2.h)));
                if(!(den>frac(1,10000).h)){ok=false; break;}
                loss=up(loss+up(c.num/den));
            }
            if(!ok) continue;
            // The two omitted |z|>12 tails total less than 1e-15.
            I cq=I(1)-loss-frac(1,1000000000000000LL);
            for(int b=0;b<9;b++) if(!good[b]){
                double s=min((cq+q[k]*W[b]-rhs[b]).l,(cq+q[k]*W[b+1]-rhs[b+1]).l);
                if(s>goal.h){good[b]=true;--todo;worst=min(worst,s);}
            }
        }
        if(todo) cerr<<"d cell "<<j<<endl;
        CHECK(!todo);
    }
    cout<<"Tilted projection slack "<<worst<<endl;
}

// Unweighted separation integral with masses lambda and 1.
// The two exponentials progress by fixed ratios on each half mesh.
double sep(I a,I b,I lambda,int n,const double *v){
    I m1=sq(a)*expo(-sq(a)/8), m2=sq(b)*expo(-sq(b)/8);
    double rp=expo(b*3/n).h, rm=expo(-a*3/n).h;
    double p=1,m=1, f=0,g=0, sum=0;
    for(int i=0;i<=n;++i){
        double f1=up(up(p+up(lambda.h*m))*v[i]);
        double g1=up(up(m+up(lambda.h*p))*v[i]);
        if(i) sum=dn(sum+dn(dn(2/up(f+f1))+dn(2/up(g+g1))));
        p=up(p*rp); m=up(m*rm); f=f1; g=g1;
    }
    return (phi0*lambda*min(m1.l,m2.l)*sum*frac(6,n)).l;
}
void binary(const char* file) {
    ifstream in(file); CHECK(in.good());
    double v[901];
    auto init=[&](int n){ for(int i=0;i<=n;i++) v[i]=expo(sq(frac(6*i,n))/2).h; };
    init(500);
    double m[3]={10,10,10};
    int64_t t;
    for(int j=0;j<8200;++j){
        double x=sep(frac(j,1000),frac(j+1,1000),1,500,v);
        CHECK(in>>t); CHECK(t>=0 && t<=100000000);
        // Every integral is nonnegative, including the first cell.
        CHECK(t==0 || frac(t,100000000).h<=x);
        if(j>=1900 && j<3550) m[0]=min(m[0],x);
        if(j>=3550 && j<4000) m[1]=min(m[1],x);
        if(j>=3550 && j<4600) m[2]=min(m[2],x);
    }
    in>>ws; CHECK(in.eof());
    CHECK(m[0]>frac(715,1000).h && m[1]>frac(548,1000).h && m[2]>frac(344,1000).h);
    cout<<"Verified 8200 grid entries. Separation "<<m[0]<<' '<<m[1]<<' '<<m[2]<<endl;
    init(900);
    double worst=10;
    for(int j=2292;j<8000;++j){
        I a=frac(j,2000), b=frac(j+1,2000);
        I lambda=frac(j<2600?180:j<3200?225:j<6980?370:245,100);
        I target=frac(45,100)-frac(4,100)*sqpos(frac(2729,1000)-b);
        I slack=I(sep(a,b,lambda,900,v))-lambda*frac(16,100)-target;
        worst=min(worst,slack.l);
    }
    CHECK(worst>frac(87,100000).h);
    cout<<"High barrier slack "<<worst<<endl;
}
void mixed(){
    const int n=512;
    double worst=10;
    for(int j=4000;j<5200;j++){
        I a=frac(j,1000), b=frac(j+1,1000), g=frac(2*j+1,2000);
        I e[n+1];
        for(int i=0;i<=n;i++) e[i]=expo(sq(frac(i,n)*g)/2);
        I left=cube(a/g), right=cube(b/g), sum=0;
        for(int i=0;i<n;i++){
            I w=frac(weight100(i*j,n*1000),100);
            I A=(e[i]+e[i+1])/2/w;
            I B=(e[n-i]+e[n-i-1])/2;
            I scale=right/expo((sq(b)-sq(g))*sq(frac(max(i+1,n-i),n))/2);
            sum=sum+I(min(left.l,scale.l))/(A+20*B);
        }
        I val=sum*cube(g)*phi0/n-frac(45,2000);
        worst=min(worst,val.l);
    }
    CHECK(worst>frac(1530,100000).h);
    cout<<"Mixed restricted comparison after subtraction "<<worst<<endl;
}
int main(int argc,char**argv){
    CHECK(fegetround()==FE_TONEAREST && dn(0)<0 && up(0)>0);
    cout<<setprecision(14);
    constants(); ode();
    binary(argc>1?argv[1]:"gridrisk.txt"); mixed(); projection();
    cout<<"All scalar inequalities verified."<<endl;
}
