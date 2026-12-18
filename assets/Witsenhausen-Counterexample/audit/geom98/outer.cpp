// Outward enclosures of the comparisons at the first exterior center.
// Source points use units of 1/2000. q and D indices have step 1/40.
#include "interval.hpp"
I w, cut=grid(350), H[120001], G[169], mu[30], of[1200][30];
I f(int s){return phi(frac(s,10000))/5;}
I Q(int s){ CHECK(s>=0&&s<=90000); return H[s]; }
I sn(I x,int j=1){
    CHECK(x.h<3.15);
    I p=j?x:1,s=p;
    for(int k=1;k<=19;k++){p=-p*sq(x)/((j+2*k)*(j+2*k-1));s=s+p;}
    // Taylor degree 39, since the degree 39 cosine coefficient vanishes.
    return s+I(-0x1p-90,0x1p-90);
}
void tables(){
    constants(); w=root(2/grid(765));
    I pi=16*atan_inverse(5)-4*atan_inverse(239), v=pi/(2*w);
    CHECK(v.l>grid(971).h && v.h<grid(972).l);
    CHECK((sq(frac(315,100))).l>sq(grid(1940)*w).h);
    CHECK((sn(w*grid(720))*grid(190)*w/grid(80)+grid(720)).l>grid(4200).h);
    // Composite Simpson integral on [s/2000,60].  Remainder on a panel
    // at most 36*1.002*h^4/2880 times its integral (h=1/2000).
    I p=0;
    for(int i=119999;i>=0;i--){
        p=p+(f(i)+4*phi(frac(2*i+1,20000))/5+f(i+1))/12000;
        H[i]=p*(I(1)+I(-1.e-13,1.e-13))+I(0,(25*f(120000)/60).h);
    }
    for(int j=1;j<=168;j++){
        double l=0,r=grid(720).h;
        for(int k=0;k<30;k++){
            double m=(l+r)/2;
            I h=m+sn(w*m)*grid(190)*w/grid(80)-frac(j,40);
            if(h.h<0)l=m; else if(h.l>0)r=m;else break;
        }
        G[j]=I(r); CHECK(r-l<1e-7);
    }
    I phi_grid[10001];
    for(int j=0;j<=10000;j++)phi_grid[j]=phi(frac(j,500));
    for(int j=0;j<30;j++)mu[j]=expo(frac(7*(j-21),20));
    for(int l=0;l<1200;l++)for(int j=0;j<30;j++){
        double v=0;
        for(int z=-3000;z<7000;z+=2){
            int s=z-5*l;
            double A=phi_grid[max(abs(z),abs(z+2))].l;
            double B=dn(mu[j].l*phi_grid[max(abs(s),abs(s+2))].l);
            v=dn(v+dn(dn(A*B)/up(A+B)));
        }
        of[l][j]=dn(v/250);
    }
    double margin=100;
    for(int j=160;j<320;j++){
        I b=frac(j+1,100), t=0;
        for(int k=0;k<30;k++)
            t=imax(t,(sq(frac(j,100))*of[j+1][k]-grid(160))/mu[k]);
        margin=min(margin,(t-grid(160)-b*(grid(8400)-b)/25).l);
    }
    cout<<"binary lower margin "<<margin<<endl;CHECK(margin>grid(93).h);
}
double row[321][96][81];
void rows(){
    double binary[96][500];
    I sine[194],cosine[194];
    for(int j=0;j<194;j++){
        I a=w*frac(j,100), b=w*frac(j+1,100);
        I x=sn(a),y=sn(b);
        sine[j]=I(min(x.l,y.l),j==97?1:max(x.h,y.h));
        cosine[j]=range(sn(b,0),sn(a,0));
    }
    for(int k=0;k<96;k++)for(int j=0;j<500;j++){
        I p=0;
        for(int n=0;n<30;n++)
            p=imax(p,(sq(frac(j,100))*of[j+1][n]-frac(k+1,100))/mu[n]);
        binary[k][j]=p.l;
    }
    for(int t=-120;t<=200;t++){
        double effort[500][81];
        I D=range(frac(t,40),frac(t+1,40));
        for(int j=0;j<500;j++)for(int i=0;i<=80;i++){
            int a=5*t+2*j-20*i,b=a+7,q=max(0,max(a,-b));
            effort[j][i]=frac(q*q,1000000).l;
        }
        for(int k=0;k<96;k++){
            I V=range(frac(k,100),frac(k+1,100));
            auto &m=row[t+120][k];
            for(int i=0;i<=80;i++)m[i]=(sqpos(D+5-frac(i,10))/25).l;
            for(int j=0;j<500;j++){
                I a=frac(j,100),b=frac(j+1,100);
                double z=max(binary[k][j],(V-imax(a*(2*D+a),b*(2*D+b))/25).l);
                if(j<194)z=max(z,(cut+(V-cut)*cosine[j]-grid(80)*D*sine[j]/w).l);
                for(int i=0;i<=80;i++)m[i]=min(m[i],z+effort[j][i]);
            }
            for(double &q:m)q=dn(q);
        }
    }
    cout<<"prepared lower row bounds"<<endl;
}
#ifndef ENTRY99
double obs[169][1400],remote_obs[1400];
I tail(I d){return phi(d)*(3600/d+240/sq(d)+8/cube(d));}
void prep(){
    for(int i=150;i<1400;i++){
        I y=frac(i,100);
        for(int j=0;j<=168;j++)obs[j][i]=phi(y-G[j]).h;
        remote_obs[i]=(150*phi(y+grid(5590))).h;
    }
}
I trial(int a,int q){ // lower endpoints
    int A=a+200,t=q+50,r=A+t,r0=a+q;
    int v=13480+18*(t/50-120)+5*((A-8000)/200);
    I b=frac(v,2000); CHECK(b.l>grid(6190).h && b.h<grid(7400).l);
    auto eft=[](int c,int r,bool right){
        int j=r+c;
        I s=frac(j,2000);
        I all=25+sq(s)+25*f(r)/Q(r)*(frac(r,2000)-2*s);
        I up=((25+sq(s))*Q(j)-25*s*f(j))/Q(r);
        return right?up:all-up;
    };
    I eff=(eft(v-q,r,false)+eft(v-t,r0,true))/25;
    double mass[169]={};
    for(int l=0;l<t;l+=200){int u=min(l+200,t);mass[u/50]=((Q(A+l)-Q(A+u))/Q(r)).h;}
    double neg=((Q(A-8200)-Q(A))/Q(r)).h;
    I value=0;
    for(int i=150;i<1400;i++){
        I y=frac(i,100),B=phi(ipos(imax(y-b,b-frac(i+1,100))));
        double p=up(up(neg*obs[0][i])+up(remote_obs[i]/Q(r).l));
        for(int l=0;l<t;l+=200){
            int u=min(l+200,t)/50;
            p=up(p+up(mass[u]*obs[u][i]));
        }
        I theta=b*B.h/(I(p)+B.h);
        bool small=theta.l>(2/y).h&&theta.l>.5;
        value=value+p*I(B.h)/(I(p)+B.h)*sq(small?b:b+grid(621));
    }
    return eff+value/100+tail(b-grid(1500))+tail(14-b);
}
void test(int a,int j,double *worst){
    int q=50*j,r=a+q,R=r+250;
    I m=(Q(a-5000)-Q(r))/Q(r),beta=0,upper=trial(a,q);
    for(int s=0;s<25;s++)
        beta=beta+G[4*(s+1)]*(Q(a-200*(s+1))-Q(a-200*s));
    beta=beta/(m*Q(r));
    double law[81];
    I far=0,cone=0;
    for(int i=0;i<=80;i++){
        I p=imin(f(r+200*i)/Q(r),f(R+200*i)/Q(R))/10;
        if(i==0)p=p*grid(977)/2;
        if(i==80)p=p/2;
        law[i]=(p*(1-frac(1,30000))).l;
        I s=frac(i,10);
        far=far+law[i]*grid(36)*sqpos(grid(8300)-frac(j+1,40)-s);
        if(j==167)cone=cone+law[i]*sqpos(root(grid(36))*grid(4200)-s/5);
    }
    I debit=frac(1,10000);
    worst[0]=min(worst[0],(far-upper-debit).l);
    if(j==167)worst[1]=min(worst[1],(cone-upper-debit).l);
    for(int t=-120;t<=200;t++){
        int k0=j+t;
        if(k0+2<128 || k0>360)continue;
        I gap=frac(k0,40)-G[j+1];
        bool bad=(k0<=184 || k0>=324 || gap.l<=grid(4200).h || j<=86 || j>=166);
        int u=max(0,max(t,-t-1)),z=max(abs(t),abs(t+1));
        int n=int(ceil((100*(frac(k0+2,40)+beta)).h));CHECK(n<1200);
        I tailQ=Q(250*(k0-40)), P=sqpos(gap);
        for(int k=bad?0:32;k<96;k++){
            if(10*(400*(k+1)+z*z)<9*j*j || 400*k+u*u>6400+(j+1)*(j+1))continue;
            double score=0;
            for(int i=0;i<=80;i++)score=dn(score+dn(law[i]*row[t+120][k][i]));
            double best=(I(score)-upper-debit).l;
            if(best<grid(4).h){
                I V=frac(k+1,100);
                for(int x=0;x<30;x++){
                    I gain=m*(P*(of[n][x]-mu[x]*tailQ)-mu[x]*V);
                    best=max(best,(I(score)-upper-debit+gain).l);
                    if(best>grid(4).h)break;
                }
            }
            if(best<=grid(3).h)cerr<<"failed "<<a<<" "<<j<<" "<<t<<" "<<k<<" "<<best<<endl;
            CHECK(best>grid(3).h);
            worst[2]=min(worst[2],best);
        }
    }
}
int main(){
    cout<<setprecision(13);
    tables();rows();prep();
    double worst[3]={100,100,100};
    for(int a=8000;a<22800;a+=200)
        for(int j=60;j<168;j++)test(a,j,worst);
    for(double v:worst)CHECK(v>grid(3).h);
    cout<<"first exterior lower margins for far center, artificial cut, and bad exit ";
    for(double v:worst)cout<<v<<" ";
    cout<<endl;
}
#endif
