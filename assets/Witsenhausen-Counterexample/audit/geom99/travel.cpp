// Incoming travel exclusions. The multipliers are free *exact* binary64 numbers.
#include "interval.hpp"
I weight[20000], zcell[20000];
double interpolate(double a){
    static double m[]={1.39,1.77,2.11,2.38,2.56,2.68,2.71,2.67,2.56,2.37,2.13,1.85,1.55,1.34,.99,.75,.55,.39,.27,.18,.14};
    if (a<=1.5)return m[0];
    if (a>=5.3)return m[19]+(a-5.3)*10*(m[20]-m[19]);
    double x=(a-1.5)*5;
    int i=(int) x;
    return m[i]+(x-i)*(m[i+1]-m[i]);
}
void verify(bool near){
    double least[]={1,1},denom=10;
    for(int i=near?120:1470;i<(near?2940:5400);i++){
        int n=near?2000:1000;
        I a=frac(i,n), b=frac(i+1,n), v=range(a,b);
        double x=(i+(near?.5:0.))/n;
        I l=near?(x>1.1?2.3+.8*(x-1.1):3.28*x-.70*x*x-.27*x*x*x):interpolate(x);
        I t=near?max(0.,x>.8?1.25-1.3*x:1-.3*x-.8*x*x):max(0.,.4-.62*(x-1.5));
        CHECK(l.l>=0 && t.l>=0 && t.h<=(near?1:v.l));
        // Coefficients used on the omitted observation tails
        if (near){
            CHECK(t.h<=1 && l.h<3);
            if(i<400)CHECK(t.l>grid(907).h);
            else if(i<1000)CHECK(t.l>grid(640).h);
            else CHECK(l.l>grid(1390).h);
        }else{
            CHECK(l.l>grid(130).h && l.h<3 && t.h<.5);
            CHECK((b*t+(b*l+t)/10).h<4);
        }
        I S=0;
        // Lower exponential endpoint at left z, upper endpoint at z+.001.
        I L=expo(-10*b-sq(b)/2), U=expo(-grid(9999)*a-sq(a)/2);
        I ma=expo(a/1000),mb=expo(b/1000);
        for(int j=-10000;j<10000;j++){
            I z=zcell[j+10000], E=range(L,U);
            I d=near?E*(z-v)+l-t*z:E+l-t*z;
            denom=min(denom,d.l);
            I N=near?E*(1+v*(z-v))-t:v*(l-t*z)+t;
            CHECK(d.l>0);
            S=S+weight[j+10000]*sq(iabs(N))/d;
            L=L*(j<0?mb:ma);
            U=U*(j< -1?ma:mb);
        }
        S=S+frac(1,1000000); // analytic tail debit
        for(int variant=0;variant<2;variant++){
            I V=grid(variant?270:240), k=grid(variant?3550:4800);
            I p=grid(variant?3320:4350),q=grid(variant?2960:3340);
            I cross=near?imax(0,imin(grid(3100),(k*b-p)/(grid(650)-grid(280)*b))):I(0);
            // At and above the join v=3.4, the previous closed cell also covers v=3.4.
            for(I e:{I(0),grid(3100),near?cross:I(0)}){
                I D=grid(1500)+e;
                I target=near?imin((k+grid(280)*e)*b,p+grid(650)*e):
                     (i<3400?p+grid(650)*e:q+grid(800)*e);
                I lower=near?a+D*(1-t)+(2*a-l*V-S)/grid(80):
                     a/2+D*(1-t/a)+(sq(a)*l+2*a*t-(l+1)*V-S)/(grid(80)*v);
                least[variant]=min(least[variant],(lower-target).l);
            }
        }
    }
    cout<<(near?"near":"far")<<" denominator lb "<<denom<<" margin (.24) "<<least[0]<<" margin (.27) "<<least[1]<<endl;
    CHECK(denom>grid(near?1:100).h && least[0]>grid(near?8:45).h && least[1]>0);
}
int main(){
    constants();
    cout<<setprecision(13);
    for(int j=-10000;j<10000;j++){
        I z=range(grid(j),grid(j+1));
        zcell[j+10000]=z;
        weight[j+10000]=phi(ipos(imax(grid(j),-grid(j+1))))/1000;
    }
    verify(true);verify(false);
}
