// Requires strict IEEE 754 binary64 arithmetic and normal gradual underflow.
#include <algorithm>
#include <bit>
#include <vector>
#include <cstdint>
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

inline double up(double x) {
    if(x==0) return numeric_limits<double>::denorm_min();
    return bit_cast<double>(bit_cast<uint64_t>(x)+(x>0?1:-1));
}
inline double dn(double x) {return -up(-x);}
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
    CHECK(a.l>=-320 && a.h<=320);
    if(a.h<0) return I(1)/expo(-a);
    if(a.l<0) return {dn(1/expo(-a.l).h),expo(a.h).h};
    I u=a*I(0x1p-11), s=1;
    for(int j=16;j>0;--j) s=1+s*u/j;
    s=s+I(0,0x1p-80);
    for(int j=0;j<11;++j) s=sq(s);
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
I imax(I a,I b){return {max(a.l,b.l),max(a.h,b.h)};}
I imin(I a,I b){return {min(a.l,b.l),min(a.h,b.h)};}
I range(I a,I b){return {a.l,b.h};}
I ipos(I a){return imax(0,a);}
I iabs(I a){return imax(-a,a);}
I grid(int a){return frac(a,1000);}
I root(I a){CHECK(a.l>0);return {dn(sqrt(a.l)),up(sqrt(a.h))};}
