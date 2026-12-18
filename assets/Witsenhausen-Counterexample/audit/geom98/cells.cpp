// Outward tests for the tilted two-signal exclusion and the gradient /
// curvature bounds on an incident full or half branch.
#include "interval.hpp"
I zcell[10000],weights[10000];
void pass(int i0,int i1,int mode,int lam,int eta,int bound){
    int n=mode==0?2000:1000;
    I L=grid(lam), t=grid(eta), limit=grid(bound);
    double worst=100;
    for(int i=i0;i<i1;++i){
        I a=frac(i,n), b=frac(i+1,n), d=range(a,b);
        I l=expo(-10*b-sq(b)/2), h=expo(-grid(9998)*a-sq(a)/2);
        I ma=expo(a/500), mb=expo(b/500);
        I sum=0;
        for(int j=-5000;j<5000;j++){
            I E=range(l,h), z=zcell[j+5000], den, num;
            if(mode==0){den=E+L-t*z;num=d*E-t;}
            if(mode==1){den=E*(z-d)+L-t*z;num=E*(1+d*(z-d))-t;}
            if(mode==2){z=-z;den=(sq(z)-1)/2+t*z+L*E;num=z+t-L*d*E;}
            CHECK(den.l>(mode?1:grid(400).h));
            sum=sum+weights[j+5000]*sq(iabs(num))/den;
            l=l*(j<0?mb:ma); h=h*(j< -1?ma:mb);
        }
        sum=sum+frac(1,10000000);  // omitted tails
        I x=mode==0 ? sq(a)-grid(160)*(1+L)-grid(40)*b*(grid(8400)-b) :
            (mode==1?2*a-grid(160)*L-grid(80)*(grid(4150)-a):
            1+L*(sq(a)-grid(160))-grid(80)*t*(grid(4150)-a));
        worst=min(worst,(x-sum).l);
    }
    cout<<"mode "<<mode<<" from "<<double(i0)/n<<" to "<<double(i1)/n<<" lower "<<worst<<endl;
    CHECK(worst>limit.h);
}
int main(){
    constants(); cout<<setprecision(13);
    for(int j=-5000;j<5000;j++){
        I z=range(frac(j,500),frac(j+1,500));
        zcell[j+5000]=z; weights[j+5000]=phi(z)/500;
    }
    pass(2200,2400,0,1050,700,15); pass(2400,3200,0,1800,680,15);
    pass(520,720,1,1900,700,3);
    pass(0,270,2,2020,0,246); pass(270,350,2,2180,170,226); pass(350,520,2,2450,430,203);
}
