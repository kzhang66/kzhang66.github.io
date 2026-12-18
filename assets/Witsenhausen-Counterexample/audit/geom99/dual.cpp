// Posterior majorant and curvature proof in the incoming-switch lemma.
#include "interval.hpp"
#include <vector>
using vec=vector<double>;
using arrayI=vector<I>;

arrayI tailgrid(int r){
    arrayI Q(25001,0),p(282,0);
    for(int j=24999;j>=0;j--)Q[j]=Q[j+1]+phi(frac(r+j,5000))/5;
    // Mills bound at r/1000 +25. Units below are .001.
    I v=frac(r+25000,5000);
    CHECK((1000*phi(v)/v).h<frac(2,100000).l);
    I prev=1;
    for(int j=1;j<=280;j++){
        // A deterministic upper endpoint on the survival probability.
        double b=((Q[25*j]+frac(2,100000))/Q[1]).h;
        CHECK(b<prev.l);
        p[j]=prev-b;
        prev=b;
    }
    p[281]=prev;
    return p;
}
// The heuristic below only selects a trial c. The full sign check follows.
double choose(double z,const vec& cap,const vector<bool>& far,const arrayI& p){
    double lo=0,hi=12;
    for(int k=0;k<17;k++){
        double m=(lo+hi)/2,d=(z+m+sqrt((z-m)*(z-m)+4))/2;
        auto val=[&](double x){return (x-m)*exp(x*(z-x/2));};
        double u=val(max(3.4,d)),w=-m,sum=0;
        for(int j=1;j<=281;j++){
            w=max(w,val(min(d,cap[j])));
            if(far[j])w=max(w,u);
            sum+=p[j].h*w;
        }
        if(sum>0)lo=m;else hi=m;
    }
    return hi+.0001;
}
double worst=-100;
vec heights(int d,bool weak,const arrayI& p){
    I e=frac(min(d,45)-15,10);
    I k=grid(weak?3550:4800)+grid(280)*e;
    I v=grid(weak?3320:4350)+grid(650)*e;
    I w=grid(weak?2960:3340)+grid(800)*e;
    vec cap(282,50),h(301);
    vector<bool> far(282,true);
    CHECK(v.h<7 && w.h<7);
    for(int j=1;j<=280;j++){
        I s=frac(j,40);
        if(s.h<v.l)cap[j]=imax(grid(60),s/k).h;
        far[j]=(s.h>=w.l);
    }
    for(int i=0;i<=300;i++){
        I z=frac(i,100);
        double c=choose(z.h,cap,far,p);
        CHECK(0<=c && c<13);
        I dstar=(z+c+root(sq(z-c)+4))/2;
        CHECK(dstar.h<50);
        auto val=[&](I x){return (x-c)*expo(x*(z-x/2));};
        I u=val(imax(grid(3400),dstar)),maxval=-c,sum=0;
        for(int j=1;j<=281;j++){
            maxval=imax(maxval,val(imin(dstar,cap[j])));
            if(far[j])maxval=imax(maxval,u);
            sum=sum+p[j]*maxval;
        }
        CHECK(sum.h < -frac(1,1000000).h);
        worst=max(worst,sum.h);
        h[i]=c;
    }
    return h;
}
struct Cell{
    I z,weight;
    double radius;
    int idx;
} zgrid[10000];
void setup(){
    for(int j=-5000;j<5000;j++){
        I l=frac(j,500),r=frac(j+1,500),z=range(l,r);
        I weight=phi(ipos(imax(l,-r)))/500;
        // C++ integer division truncates toward zero.
        int idx=j<0?0:j/5+1;
        zgrid[5000+j]={z,weight,(2*iabs(z)+18).h,idx};
    }
}
// Any nonnegative compact affine interpolant is admissible.
vec beta(double t,double g,double eta){
    vec y(10001,0);
    for(int j=499;j>=-1775;j--){
        double z=j*.002,H=exp(z*t-.5*t*t);
        double c=H*(-2*(z-t)-t*((z-t)*(z-t)-1))-2*eta;
        y[j+5000]=max(0.,y[j+5001]+.002*(c-(z+g)*y[j+5001]));
    }
    for(int j=-2099;j< -1775;j++)y[j+5000]=(j+2100)*y[3225]/325.;
    for(double& a:y){
        a=round(a*1e9)*1e-9;
        CHECK(a>=0 && a<=100);
    }
    CHECK(y[2900]==0 && y[5500]==0);
    return y;
}
// Lower bound min_{0<=x<=h} (a*x+b)*x. a,b,h are exact binary64.
inline double minimum(double a,double b,double h){
    if(a<=0)return min(0.,dn(dn(dn(a*h)+b)*h));
    if(b>=0)return 0;
    if(up(2*up(a*h))<=-b)return dn(dn(dn(a*h)+b)*h);
    return dn(-up(b*b)/(4*a));
}
struct Row{
    I D;
    vec H;
    double cumul=0, least=10;
    bool done=false;
};
void sweep(int n,I g,I V,I lambda,I eta,vector<Row>& rows,vec& best){
    I t=range(grid(n),grid(n+1));
    vec y=beta((n+.5)*.001,g.h,eta.h);
    I L=expo(I(-10)*t.h-I(.5)*sq(t.h)),U=expo(-frac(4999,500)*t.l-I(.5)*sq(t.l));
    I m0=expo(I(t.l)/500),m1=expo(I(t.h)/500);
    vec sum(rows.size(),0);
    double common=0;
    for(int i=0;i<10000;i++){
        Cell cell=zgrid[i];
        I z=cell.z,R=z-t,S=range(L,U);
        I b=range(min(y[i],y[i+1]),max(y[i],y[i+1]));
        I slope=500*(I(y[i+1])-y[i]);
        I q=(sq(iabs(R))-1)/2;
        I A=S*q+lambda+eta*z-b;
        I B=-2*(S*R+t*(S*q)+eta)+slope-(z+g)*b;
        double a=A.l,w=B.l;
        double neg=minimum(a,-B.h,cell.radius);
        double h=cell.idx>300?cell.radius:13.;
        double pos=minimum(a,w,h);
        // If the largest permitted positive interval already gives no worse
        // a minimum, the negative side is sufficient for every active D cell.
        if(cell.idx>300 || pos>=neg){
            common=dn(common+dn(cell.weight.h*min(neg,pos)));
        }else{
            for(size_t j=0;j<rows.size();++j)if(!rows[j].done){
                double zmin=min(neg,minimum(a,w,rows[j].H[cell.idx]));
                sum[j]=dn(sum[j]+dn(cell.weight.h*zmin));
            }
        }
        L=L*(i<5000?m1:m0);
        U=U*(i<4999?m0:m1);
    }
    for(size_t j=0;j<rows.size();++j)if(!rows[j].done){
        I B=1-V*lambda+grid(80)*eta*rows[j].D+common+sum[j]-frac(1,100000);
        best[j]=max(best[j],B.l);
    }
}
void run(int r,int gap,int target,int maximum,bool weak){
    I g=grid(gap),V=grid(weak?270:240);
    auto p=tailgrid(r);
    worst=-100;
    vector<Row> rows;
    vec h;
    for(int d=weak?19:15;d<(weak?59:61);d++){
        if(d<=45)h=heights(d,weak,p);
        rows.push_back({range(frac(d,10),frac(d+1,10)),h});
    }
    cout<<"r "<<r<<" g "<<gap<<" V "<<V.h<<" height test ub "<<worst<<endl;
    double least=1;
    int last=0;
    for(int n=0;n<maximum;n++){
        int active=0;
        vec best(rows.size(),-1.e6);
        sweep(n,g,V,grid(600),0,rows,best);
        sweep(n,g,V,grid(620),grid(830)*grid(n)-grid(50),rows,best);
        sweep(n,g,V,grid(560),grid(1300)*grid(n)-grid(80),rows,best);
        for(size_t j=0;j<rows.size();j++)if(!rows[j].done){
            Row& d=rows[j];
            d.least=min(d.least,best[j]);
            least=min(least,d.least);
            d.cumul=(I(d.cumul)+I(best[j])/1000).l;
            if(d.cumul>(grid(40)*d.D+frac(1,100000)).h){
                last=n+1; d.done=true;
            }else ++active;
        }
        if(!active)break;
    }
    cout<<"through "<<last<<" curvature lb "<<least<<" slope ub "<<(grid(40)/(grid(40)+least)).h<<endl;
    CHECK((grid(40)/(grid(40)+least)).h<grid(target).l);
    CHECK(least>frac(r<10000?3943:(weak?4208:5084),10000).h);
    for(Row& d:rows)CHECK(d.done);
}
int main(){
    constants();setup();
    cout<<setprecision(13);
    CHECK((grid(100)*phi(frac(721,50))/5).l>expo(-109).h);
    run(6400,5000,93,483,false);
    run(12400,4200,74,396,false);
    run(12400,4200,87,444,true);
}
