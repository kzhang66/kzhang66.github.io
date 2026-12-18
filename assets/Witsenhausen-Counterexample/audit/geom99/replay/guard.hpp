#pragma once
#include <bits/stdc++.h>
#include "core.hpp"
namespace rig {
#include "../interval.hpp"
I tails[150001],dens[150001];
I source(int n){return phi(frac(n,20000))/5;}
I qval(int n){CHECK(0<=n && n<=150000);return tails[n];}
void cdf(){
    constants();
    for(int i=0;i<=150000;i++)dens[i]=source(2*i);
    I v(0,(phi(15)/15).h);
    tails[150000]=v;
    for(int i=149999;i>=0;i--){
        I panel=(dens[i]+4*source(2*i+1)+dens[i+1])/12000;
        double err=(dens[i]*frac(1,100000000000000LL)).h;
        v=v+panel+I(-err,err);
        tails[i]=v;
    }
}
I sine(I x){
    CHECK(iabs(x).h<4); I t=x,s=x;
    for(int i=1;i<=18;i++){t=-t*sq(x)/((2*i)*(2*i+1));s=s+t;}
    return s+I(-1.e-18,1.e-18);
}
I cosine(I x){
    CHECK(iabs(x).h<4); I t=1,s=1;
    for(int i=1;i<=18;i++){t=-t*sq(x)/((2*i)*(2*i-1));s=s+t;}
    return s+I(-1.e-18,1.e-18);
}
constexpr int NP=145;
void price(){
    static I W[2000],w_hi[2000],hl[41][2000],A[2000],R[2000];
    for(int i=0;i<2000;i++){
        I z=frac(i-1000,200),y=frac(i-999,200);
        W[i]=phi(imax(iabs(z),iabs(y)))/200;
        w_hi[i]=phi(ipos(imax(z,-y)))/200;
        A[i]=-y;
        if(i<840)R[i]=1/(grid(734)*A[i]);
        for(int j=1;j<=40;j++){
            I t=frac(j,40);
            hl[j][i]=expo(t*y-sq(t)/2);
        }
    }
    for(int l=35;l<=104;l++){
        if(l>56&&l%2)continue;
        I g=frac(l,10),lift[841];
        for(int i=0;i<=840;i++)lift[i]=expo(-i*g/200);
        static double bound[NP][2000];
        for(auto& line:bound)fill(line,line+2000,1.e100);
        for(int i=300;i<=840;i+=5){
            int n=0;
            for(int j=-400;j<=44 && n<NP;j++){
                double p=ee(.025*j),dummy=0;
                for(int k=0;k<i;k++){
                    double y=g.l*p/(p+lift[i-k-1].h);
                    double x=pos(y-::sq(pos(1-A[k].l*y))*R[k].h);
                    dummy+=W[k].l*x*x;
                }
                if(dummy<=(n+1)*.01)continue;
                I s=0;
                for(int k=0;k<i;k++){
                    I y=g*p/(p+lift[i-k-1]);
                    s=s+W[k]*sqpos(y-sqpos(1-A[k]*y)*R[k]);
                }
                while(n<NP && s.l>frac(n+1,100).h)bound[n++][i]=(g*p).h;
            }
        }
        for(int n=0;n<NP;n++){
            double u=1.e100;
            for(int i=0;i<2000;i++){
                u=min(bound[n][i],u>1.e99?u:up(u*lift[1].h));bound[n][i]=u;
            }
            for(int j=1;j<=40;j++){
                I t=frac(j,40);
                double ll=ee(-(1.9+.13*(l*.1-4))*.025*j);
                CHECK(ll>1./16 && ll<1);
                ::lambda[l][j]=ll;
                double sum=(frac(1,1000000)*t).h;
                I c=2*t+sq(t)/g,ratio=1/I(ll),d=ll*sq(t);
                for(int i=0;i<2000;i++){
                    double h=hl[j][i].h,u=bound[n][i],m=1e100;
                    if(u<1e99){
                        double mult=max(0.,up(ratio.h-dn(1/h)));
                        m=up(up(c.h*u)+up(mult*up(u*u)));
                    }
                    if(h<ll)m=min(m,up(up(d.h*h)/dn(ll-h)));
                    if(m>=1.e90){sum=3;break;}
                    sum=up(sum+up(w_hi[i].h*m));
                    if(sum>2)break;
                }
                pen[l][n][j]=sum;
            }
        }
    }
    cerr<<"price checked"<<endl;
}
void binary(){
    double table[10001];
    for(int j=0;j<=10000;j++)table[j]=phi(frac(j,500)).l;
    for(int l=0;l<800;l++)for(int n=-38;n<=8;n++){
        double v=ee(n*.35),sum=0;
        for(int i=-1500;i<3500;i++){
            int z=i*2,s=z-(l+1)*5;
            double x=table[max(abs(z),abs(z+2))],y=v*table[max(abs(s),abs(s+2))];
            sum+=x*y/(x+y);
        }
        I x=sq(frac(l,100))*frac(4,1000)*sum*(1-frac(1,10000000000LL));
        for(int k=0;k<NV;k++)::binh[k][l]=max(::binh[k][l],((x-frac(k+1,100))/v).l);
    }
    cerr<<"binary checked"<<endl;
}
using ll=long long;
void maximize(const ll* B,double* output,int a,int b,int l,int r){
    if(a>b)return;
    int i=(a+b)/2,jmax=l;
    ll high=LLONG_MIN;
    for(int j=l;j<=r;j++){
        ll value=(j+1)*i*40000LL-B[j];
        if(value>high){high=value;jmax=j;}
    }
    output[i]=frac(max(0LL,high),1000000000).h;
    maximize(B,output,a,i-1,l,jmax);
    maximize(B,output,i+1,b,jmax,r);
}
void saved(bool improved=false){
    I w=root(2/grid(765)),cosv[195],sinv[195];
    for(int i=0;i<=194;i++){cosv[i]=cosine(w*frac(i,100));sinv[i]=sine(w*frac(i,100));}
    for(int t=0;t<240;t++){
        I D=frac(t,40),d=frac(t+1,40),cm[194];
        for(int j=0;j<194;j++)cm[j]=cosine(w*imin(grid(971),ipos(frac(j,100)-grid(96)*d)));
        for(int k=0;k<145;k++){
            I V=frac(k+1,100);ll B[800];
            bool extra=improved && k<=26 && t>=76 && t<=235;
            for(int j=0;j<800;j++){
                I x=frac(j,100);
                I b=imax(0,::binh[k][j]+grid(40)*x*(2*D+x)-V);
                if(j<194){
                    I rhs=(grid(350)-V)*(1-(k<34?cosv[j]:cosv[j+1]))+
                        grid(80)*D*(x-sinv[j]/w)+grid(40)*sq(x);
                    b=imax(b,rhs);
                    if(extra){
                        I y=grid(350)-(grid(350)-V+frac(384,100000)*sq(d))*cm[j];
                        b=imax(b,y-V+grid(40)*x*(2*D+x));
                    }
                }
                B[j]=max(0LL,ll(floor((b*1000000000).l)));
                CHECK(B[j]>=0 && B[j]<1000000000000LL);
            }
            auto out=::row[t][k];
            maximize(B,out,0,320,0,799);
            for(int i=0;i<=320;i++){
                I s=frac(i,20);
                out[i]=max(out[i],(V+grid(40)*sq(D-s)-grid(40)*sqpos(D+8-s)).h);
                if(extra&&2*i<=t)out[i]=min(out[i],(grid(40)*grid(87)*sq(s)).h);
                CHECK(out[i]>=0 && out[i]<30);
            }
        }
    }
    for(int j=0;j<184;j++){
        int r=12000+500*j;
        I p=qval(r);double weights[321];
        auto right=[&](int u){return (25*(dens[u]-dens[u+100])-frac(u,2000)*(qval(u)-qval(u+100)))/(p*frac(1,20));};
        for(int i=0;i<=320;i++){
            int x=r+i*100;
            weights[i]=((i?right(x-100):I(0))+(i==320?I(0):(qval(x)-qval(x+100))/p-right(x))).h;
            CHECK(weights[i]>=0);
        }
        int x=r+32000;
        I R=frac(r,2000),X=frac(x,2000);
        for(int n=0;n<145;n++){
            I tail=(frac(n+1,100)*qval(x)+grid(40)*((25+sq(R))*qval(x)+25*dens[x]*(X-2*R)))/p;
            for(int t=0;t<240;t++){
                double s=0;
                for(int i=0;i<=320;i++)s+=weights[i]*::row[t][n][i];
                ::mdl[j][t][n]=(s*(1+frac(1,10000000000LL))+tail+frac(1,1000000000000LL)).h;
            }
        }
    }
    cerr<<"saved prices checked "<<improved<<endl;
}
double gain(double r,double D,double jump,int n,double width){
    int l=min(104,int(floor((jump+1.e-9)*10)));
    if(l<35||n>=NP)return -999;
    if(l>56&&l%2)l--;
    int j=int(floor((r-6+1.e-9)*4)),t=int(floor((D+1.e-9)*40));
    int x=int(round((r+width)*2000));
    CHECK(j>=0&&j<184&&t>=0&&t<240&&abs(x*.0005-r-width)<1.e-8);
    I M=25*dens[x]/qval(x)-frac(x,2000);
    double value=-1e6;
    for(int i=1;i<=40;i++){
        if(pen[l][n][i]>2.)continue;
        I h=frac(i,40);
        I lower=(I(1)-::lambda[l][i])*frac(n,100)-pen[l][n][i]
             -grid(80)*h*(frac(t+1,40)-M)-grid(40)*sq(h)-::mdl[j][t][n];
        value=max(value,lower.l);
    }
    return value;
}
}
