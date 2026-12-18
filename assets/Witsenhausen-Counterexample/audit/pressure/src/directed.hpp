#pragma once
#include <cfenv>
#include <xmmintrin.h>
// Directed interval primitives. Explicit scalar SSE2 instructions.
inline double au(double a,double b){asm volatile("addsd %1,%0":"+x"(a):"x"(b));return a;}
inline double mu(double a,double b){asm volatile("mulsd %1,%0":"+x"(a):"x"(b));return a;}
inline double du(double a,double b){asm volatile("divsd %1,%0":"+x"(a):"x"(b));return a;}
inline double squp(double x){double y;asm volatile("sqrtsd %1,%0":"=x"(y):"x"(x));return y;}
inline double ad(double a,double b){return -au(-a,-b);}
inline double md(double a,double b){return -mu(-a,b);}
inline double dd(double a,double b){return -du(-a,b);}
#if defined(NDEBUG) || defined(__FAST_MATH__)
#error "Need assertions and strict arithmetic"
#endif
void setup(){
 static_assert(sizeof(double)==8&&__DBL_MANT_DIG__==53,"binary64 required");
 assert(std::fesetround(FE_UPWARD)==0);
 assert((_mm_getcsr()&0xe040)==0x4000);
 assert(au(1,1e-18)>1 && ad(1,1e-18)==1 && dd(1,3)<du(1,3));
}
struct Ival{
 double l,h;
 Ival(double v=0):l(v),h(v){}
 Ival(double a,double b):l(a),h(b){}
};
inline Ival operator+(Ival a,Ival b){return {ad(a.l,b.l),au(a.h,b.h)};}
inline Ival operator-(Ival a,Ival b){return {ad(a.l,-b.h),au(a.h,-b.l)};}
inline Ival operator-(Ival a){return {-a.h,-a.l};}
inline Ival operator*(Ival a,Ival b){
 return {min(min(md(a.l,b.l),md(a.l,b.h)),min(md(a.h,b.l),md(a.h,b.h))),
         max(max(mu(a.l,b.l),mu(a.l,b.h)),max(mu(a.h,b.l),mu(a.h,b.h)))};
}
inline Ival operator/(Ival a,Ival b){
 assert(b.l>0);return {dd(a.l,a.l>=0?b.h:b.l),du(a.h,a.h>=0?b.l:b.h)};
}
inline Ival ratd(int a,int b){return {dd(a,b),du(a,b)};}
inline Ival widen(Ival x,double w){return {ad(x.l,-w),au(x.h,w)};}
inline Ival mul(Ival x,double a){return {md(x.l,a),mu(x.h,a)};}
inline Ival posp(Ival x,Ival a){return {md(x.l,x.l<0?a.h:a.l),mu(x.h,x.h>0?a.h:a.l)};}
inline double mag(Ival x){return max(-x.l,x.h);}
inline Ival hullx(Ival a,Ival b){return {min(a.l,b.l),max(a.h,b.h)};}
inline Ival sqr(Ival a){double m=max(0.,max(a.l,-a.h));return {md(m,m),mu(mag(a),mag(a))};}
inline Ival norm(){return {.3989422804014325,.3989422804014329};}
// Absolute input <256. Univariate scaled polynomial, rigorously padded in proof.
inline double ex0(double x){
 assert(std::abs(x)<256);
 x*=1./2048;double y=1;
 for(int k=16;k>0;--k)y=1.+y*x/k;
 for(int k=0;k<11;k++)y*=y;
 return y;
}
inline double expu(double x){return mu(ex0(x),1.0000000001);}
inline double expd(double x){return md(ex0(x),.9999999999);}
inline Ival expx(Ival x){return {expd(x.l),expu(x.h)};}
inline Ival minmax(Ival a,Ival b){return {min(a.l,b.l),min(a.h,b.h)};}
inline Ival imax(Ival a,Ival b){return {max(a.l,b.l),max(a.h,b.h)};}
// Initialize MXCSR before any dynamically initialized interval constants.
__attribute__((constructor(101))) static void round_before_initialization(){setup();}
