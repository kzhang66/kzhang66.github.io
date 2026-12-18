// Independent interval checks for the three near-choice rectangles.
#include "interval.hpp"
I weight[20000],zgrid[20000],cgrid[20000];
double interpolate(double x,const double* y,int n){
    if(x>=.1*(n-1))return y[n-1];
    int i=(int)(x*10);
    return y[i]+(x*10-i)*(y[i+1]-y[i]);
}
I V[]={grid(220),grid(200),grid(160)},Q[]={grid(4550),grid(4950),grid(5450)};
int main(){
    constants();
    for(int j=-10000;j<10000;j++){
        I z=range(grid(j),grid(j+1));
        zgrid[j+10000]=z;
        I a=ipos(imax(grid(j),-grid(j+1)));
        weight[j+10000]=phi(a)/1000;
        cgrid[j+10000]=(sq(a)-1)/2;
    }
    cout<<setprecision(13);
    double lv[]={1.68,1.69,1.71,1.75,1.87,2.08,2.43,3.07,4.41,6.},tv[]={0.,0.,0.,.04,.21,.40,.64,.99,1.64,2.35};
    double l0[]={0.,.335,.66,.98,1.27,1.54,1.79,1.99,2.17,2.31,2.42,2.5,2.62,2.72};
    double t0[]={1.,.99,.95,.90,.82,.73,.62,.51,.38,.26,.13,.02,0.,0.};
    double bounds[4]={100,100,100,100},dens[2]={100,100};
    for(int j=0;j<25500;j++){
        I a=frac(j,10000),d=frac(j+1,10000),e=range(a,d);
        double x=(j+.5)*.0001;
        I ma=expo(a/1000),md=expo(d/1000);
        if(j<9000){
            I l=interpolate(x,lv,10),t=interpolate(x,tv,10);
            CHECK(l.l>0 && t.l>=0 && l.h<=6 && t.h<=2.35);
            if(j<1500)CHECK(t.h==0);
            I L=expo(-10*d-sq(d)/2),U=expo(-grid(9999)*a-sq(a)/2);
            I S=0;
            for(int k=-10000;k<10000;k++){
                int i=9999-k;
                I z=zgrid[i],E=range(L,U);
                I den=cgrid[i]+t*z+l*E;
                dens[0]=min(dens[0],den.l);
                S=S+weight[i]*sq(iabs(z+t-l*e*E))/den;
                L=L*(k<0?md:ma);U=U*(k< -1?ma:md);
            }
            for(int n=0;n<3;n++){
                I lower=1+l*(sq(a)-V[n])-grid(80)*t*(Q[n]-a)-S-frac(1,100000000);
                double& b=bounds[j<1500?0:1];b=min(b,lower.l);
            }
        }
        if(j>=1500){
            I l=interpolate(x,l0,14),t=interpolate(x,t0,14),m=1;
            if(x>=1.26)m=grid(800),l=2.30,t=0;
            if(x>=1.38)m=grid(600),l=1.93,t=0;
            if(x>=1.49)m=grid(400),l=1.60,t=.035;
            if(x>=1.62)m=grid(200),l=1.37,t=.1;
            if(x>=1.82)m=grid(100),l=1.29,t=.1;
            if(x>=2.03)m=0,l=1.26,t=max(0.,.12-.4*(x-2.08));
            if(x>=2.37)m=0,l=1.19,t=0;
            CHECK(l.l>0&&t.l>=0&&t.h<=1&&m.l>=0&&m.h<=1);
            I L=expo(-10*d-sq(d)/2),U=expo(-grid(9999)*a-sq(a)/2);
            I S=0,un=1-m;
            for(int k=-10000;k<10000;k++){
                int i=k+10000;
                I z=zgrid[i],E=range(L,U);
                I den=(un/e+m*(z-e))*E+l-t*z;
                dens[1]=min(dens[1],den.l);
                I num=E*(1+m*e*(z-e))-t;
                S=S+weight[i]*sq(iabs(num))/den;
                L=L*(k<0?md:ma);U=U*(k< -1?ma:md);
            }
            for(int n=0;n<3;n++){
                I lower=a*(m+un/2)+(a*(1+m)-(l+un/a)*V[n]-S-frac(1,100000000))/grid(80);
                I demand=j<9000?imax(5*d,imin(3,d/grid(180))):Q[n];
                double& b=bounds[j<9000?2:3]; b=min(b,(lower-demand).l);
            }
        }
        if(j%3000==2999||j==25499){
            cout<<"through "<<j+1<<" cells, lower bounds ";
            for(double b:bounds)cout<<b<<" ";
            cout<<endl;
        }
    }
    cout<<"denominator lb "<<dens[0]<<" "<<dens[1]<<endl;
    CHECK(dens[0]>grid(100).h && dens[1]>grid(10).h);
    CHECK(bounds[0]>frac(1728,10000).h && bounds[1]>frac(316,10000).h);
    CHECK(bounds[2]>frac(207,10000).h && bounds[3]>frac(134,10000).h);
}
