// Independent check of the a>=25 extension.
#include "interval.hpp"
I mass(int start,int stop){
    I lower=0,upper=0;
    for(int j=start;j<stop;j++){
        lower=lower+phi(frac(j+1,50000));
        upper=upper+phi(frac(j,50000));
    }
    return range(lower/50000,upper/50000);
}
double minimum(double a,double b,double l,double h){
    CHECK(l<=h);
    if(a<=0)return imin((I(a)*l+b)*l,(I(a)*h+b)*h).l;
    if((2*I(a)*l+b).l>=0)return ((I(a)*l+b)*l).l;
    if((2*I(a)*h+b).h<=0)return ((I(a)*h+b)*h).l;
    return (-(I(b)*b)/(4*I(a))).l;
}
int main(){
    constants();
    cout<<setprecision(13);
    I den=mass(225000,250000),p[455];
    for(int i=0;i<455;i++)p[i]=mass(250000+100*i,250000+100*(i+1));
    I tail=mass(295500,400000)+I(0,(phi(8)/8).h);
    I survival=mass(72500,250000);
    CHECK(survival.l>grid(73).h);
    CHECK(root(grid(240)/survival).h<(grid(4200)/grid(2300)).l);
    I h[3501];
    for(int j=0;j<=3500;j++){
        I z=grid(j),H=0;
        for(int i=0;i<455;i++){
            I t=frac(i+1,500);
            H=H+t*expo(t*z)*p[i];
        }
        H=H+((z+grid(607))*expo(sq(z)/2)+grid(910)*expo(grid(910)*z))*tail;
        h[j]=H/(den*expo(-grid(460)*z-sq(grid(460))/2));
    }
    I low[30001],high[30001];
    for(int i=0;i<=30000;i++){
        int j=i-12000;
        high[i]=j>3500?I(200):h[max(j,0)];
        low[i]=j< -1450?I(-200):-grid(460)-grid(4200)/(1+grid(1300)*expo(grid(4200)*grid(j+1450)));
    }
    I C[20000],P[20000],Z[20000];
    for(int j=-10000;j<10000;j++){
        int i=j+10000;
        I z=range(grid(j),grid(j+1)),A=ipos(iabs(z));
        Z[i]=z;
        C[i]=(sq(A)-1)/2;
        P[i]=range(phi(A.h),phi(A.l))/1000;
    }
    double score=1,risk=1;
    for(int k=0;k<2550;k++){
        I d=grid(k),D=grid(k+1);
        if(k<900){
            I v=1-frac(1,100000000);
            for(int j=-10000;j<10000;j++){
                int i=j+10000;
                double L=(low[12000+k+j]-D).l,H=(high[12000+k+j+2]-d).h;
                CHECK(L<=0);
                double mn=minimum(C[i].l,(-2*Z[i]).h,L,min(0.,H));
                if(H>=0)mn=min(mn,minimum(C[i].l,(-2*Z[i]).l,0,H));
                v=v+mn*P[i];
            }
            score=min(score,v.l);
        }else{
            I v=-grid(220)-grid(40)*D*(grid(11500)-D);
            for(int j=-6000;j<4000;j++){
                v=v+P[j+10000]*sqpos(d-high[12000+k+j+2]);
            }
            risk=min(risk,v.l);
        }
    }
    cout<<"curvature lb "<<score<<" risk margin lb "<<risk<<endl;
    CHECK(score>grid(228).h && risk>grid(74).h);
}
