#define ENTRY99
#include "outer.cpp"
namespace first {
double obs[169][2800],remote_obs[2800];
I tail(I d){return phi(d)*(3600/d+240/sq(d)+8/cube(d));}
void prep(){
    for(int i=300;i<2800;i++){
        I y=frac(i,200);
        for(int j=0;j<=168;j++)obs[j][i]=phi(y-(frac(j,40)*grid(42))).h;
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
    double neg=((Q(A-8000)-Q(A))/Q(r)).h;
    I value=0;
    for(int i=300;i<2800;i++){
        I y=frac(i,200),B=phi(ipos(imax(y-b,b-frac(i+1,200))));
        double p=up(up(neg*obs[0][i])+up(remote_obs[i]/Q(r).l));
        for(int l=0;l<t;l+=200){
            int u=min(l+200,t)/50;
            p=up(p+up(mass[u]*obs[u][i]));
        }
        I theta=b*B.h/(I(p)+B.h);
        bool small=theta.l>(2/y).h&&theta.l>.5;
        value=value+p*I(B.h)/(I(p)+B.h)*sq(small?b:b+grid(176));
    }
    return eff+value/200+tail(b-grid(1500))+tail(14-b);
}
ofstream hard("hard.tsv");
void test(int a,int j,double *worst){
    int q=50*j,r=a+q,R=r+250;
    I m=(Q(a-5400)-Q(r))/Q(r),beta=0,upper=trial(a,q);
    for(int s=0;s<27;s++)
        beta=beta+(frac(s+1,10)*grid(42))*(Q(a-200*(s+1))-Q(a-200*s));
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

        int minGap=(a<10400?6134:a<13000?5800:a<16000?5600:4600);
        int wd=minGap-25*(k0+2);
        if(k0+2<184 || wd>972 || k0>326 || t+1<=0)continue;
        I gap=frac(k0,40)-imin(grid(175),frac(j+1,40)*grid(42));
        bool bad=(k0<=210 || k0>=324 || gap.l<=grid(4200).h || j<=98 || j>=166);
        int u=t,z=t+1;
        int n=int(ceil((100*(frac(k0+2,40)+beta)).h));CHECK(n<1200);
        I tailQ=Q(250*(k0-40)), P=sqpos(frac(k0,40)-grid(175));
        for(int k=bad?0:22;k<32;k++){
            if(1000*(400*(k+1)+z*z)<958*j*j || 400*k+u*u>6400+(j+1)*(j+1))continue;
            if(!bad && k<24 && (a+200+50*(k0+2))*1000+103*50*z<25840000)continue;
            I E=frac(z,40),V=frac(k,100);
            if(wd>0 && ((cut-V-grid(10))*w*sn(w*grid(wd))-grid(80)*E*sn(w*grid(wd),0)).l>0)continue;
            I rb=cut-root(sq(cut-V)+sq(grid(80)*E/w));
            int hi=a+200+50*(k0+2)+1944;
            if((hi<=22800&&rb.l>grid(160).h)||(hi<=23600&&rb.l>grid(170).h)||(hi<=25840&&rb.l>grid(220).h))continue;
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

            if(best<=frac(1,2000).h && k>=22 && t>=60){
                int g=500*k0-min(3500,21*(j+1));
                hard<<r<<" "<<t<<" "<<g<<" "<<k<<"\n";
                continue;
            }
            if(best<=frac(1,2000).h)cerr<<"failed "<<a<<" "<<j<<" "<<t<<" "<<k<<" "<<best<<endl;
            CHECK(best>frac(1,2000).h);
            worst[2]=min(worst[2],best);
        }
    }
}
void run(){
    cout<<setprecision(13);
    tables();rows();prep();
    double worst[3]={100,100,100};
    for(int a=8000;a<22800;a+=200)
        for(int j=86;j<=166;j++)test(a,j,worst);
    CHECK(worst[2]>frac(1,2000).h);
    hard.close(); CHECK(hard.good());
    cout<<"first entry comparison lower outside saved cells "<<worst[2]<<endl;
}
}
int main(){first::run();}
