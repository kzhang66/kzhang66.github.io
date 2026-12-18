// g++ -O3 -std=c++20 -ffp-contract=off slopes.cpp -o slopes && ./slopes
#include "interval.hpp"
I K=grid(40),G=grid(4200);
I trace(I a,I v){return ipos(v-sqpos(1-a*v)/(grid(734)*a));}
I tail(int c){
    I p=0;
    for(int k=c;k<6500;k++){
        I x=range(frac(k,100),frac(k+1,100));
        p=p+expo(-sq(x)/50);
    }
    return p+I(0,1e-30);
}
void prerequisites(){
    I value=0;
    for(int k=1900;k<5000;k++){
        I a=grid(k),p=grid(2300)*expo(G*(a-grid(1900)))/G;
        value=value+grid(1)*phi(grid(k+1))*sq(trace(a,G*p/(1+p)));
    }
    CHECK(value.l>grid(242).h);cout<<"prefix trace "<<value.l<<endl;
    for(int k=4200;k<4600;k+=50){
        I v=0,d=grid(k+50+498);
        for(int j=600;j<4200;j++){
            I a=grid(j),r=frac(865,135)*expo(d*(a-d/2));
            v=v+grid(1)*phi(grid(j+1))*sq(trace(a,grid(k)*r/(1+r)));
        }
        CHECK(v.l>grid(225).h);cout<<"exit trace "<<k<<" "<<v.l<<endl;
    }
    int tests[][3]={{1000,190,135},{1300,190,86},{2000,190,29},{1000,280,98},
        {1000,350,75},{1000,400,65},{2000,480,4}};
    for(auto const &t:tests){
        I r=tail(t[0]+230)/tail(t[0]-t[1]);
        CHECK(r.h<grid(t[2]).l);
    }
    for(int i:{645,1390}){
        I a=frac(i,100),excess=2500*expo(-sq(a)/50)/tail(i)-a;
        CHECK(excess.h<(i==645?grid(2390):grid(75)/grid(42)).l);
        cout<<"mean excess "<<i<<" "<<excess.h<<endl;
    }
    CHECK((tail(615)/(tail(150)-tail(615))).h<grid(405).l);
    CHECK(((tail(890)-tail(1355))*phi0/500).l>grid(34).h);
    CHECK((phi(4)/5).l>expo(-11).h && (phi(frac(41,5))/5).l>expo(-40).h);
    I p=0;
    for(int j=1651;j<=6000;j++)p=p+grid(1)*phi(grid(j));
    CHECK(p.l>grid(49).h);
    I u=grid(2480),b=grid(1650),v=frac(102,10000),A=1+4*v*(expo(b/2)-1-b/2);
    I n=(u+frac(1,2))*A/(1-u/G-(1+u/G)*expo(-2*G*b));
    I e0=frac(9949,10000),neg=v/4+8*expo(-G*b);
    CHECK(n.h<8 && (sq(neg/e0)/2).h<frac(59,1000000).l);
    CHECK((grid(5850)+grid(93)*25/(2*G)+50/grid(10300)+root(6)).h<grid(14600).l);
}
struct Stats{I m1=0,m2=0,V=0,F=0;};
struct Row{I q,y;};
vector<Row> draw(int a,int L,int q,I s,I t,I W,bool left){
    vector<Row> rows;
    I denom=0;
    for(int k=-L;k<q;k++){
        I l=frac(k,100),r=frac(k+1,100),x=left?l:r;
        rows.push_back({expo(-l*(l+2*a)/50),s*imin(0,x)+imin(W,t*ipos(x))});
        denom=denom+expo(-r*(r+2*a)/50);
    }
    for(auto& m:rows)m.q=m.q/denom;
    return rows;
}
Stats prior(int lo,int hi,int wi,int Wi,int si,int ti,bool initial){
    Stats p;
    I s=grid(si),t=grid(ti),w=grid(wi),W=grid(Wi),U=initial?grid(450):W;
    for(int a=lo;a<hi;a++)for(int j=190;j<(a<20?480:610);j+=20){
        auto l=draw(a+1,j+20,230,s,t,W,true),r=draw(a,j,575,s,t,W,false);
        I m=0,n=0;
        for(auto& u:l)m=m+u.q*ipos(-u.y);
        for(auto& u:r)n=n+u.q*ipos(u.y);
        m=imin(m,w);n=imin(n,W);
        I E0=imax(m*(U+m),(n+w)*(n+(initial?I(0):w)));
        vector<I> E;
        for(auto& u:r)E.push_back(expo(imax(E0,(m+u.y)*(U+m))));
        I V=100,F=100;
        for(int k=0;k*1000<=si*j;k++){
            I d=frac(k,100),A=0,B=0,C=0;
            for(auto& u:l)A=A+u.q*sqpos(-u.y-d);
            int n=0;
            for(auto& u:r){I val=u.q*sqpos(u.y+d);B=B+val;C=C+val*E[n++];}
            V=imin(V,A+B);F=imin(F,expo(E0)*A+C);
        }
        p.m1=imax(p.m1,m);p.m2=imax(p.m2,n);
        p.V=imax(p.V,V);p.F=imax(p.F,expo(V/2)*F);
    }
    return p;
}
I weights[5000];
I debit(int xl,I w,I W,Stats p,I g,I P,bool init){
    I x=grid(xl),r=grid(xl+5),tau=ipos(x),B=w+W;
    I d=init?G+ipos(grid(450)-r):G;
    I v=imax(iabs(r+p.m1),iabs(x-p.m2)),sum=0;
    for(int k=0;k<10000;k+=2){
        I z=grid(k),h=grid(k+2),cap=2*h+14;
        I C=(sq(z)-1)/2,C1=(sq(h)-1)/2;
        auto left=[&](I a){
            I m=grid(1900)+tau-a;
            if(m.l<0)return cap;
            return imin(cap,grid(2300)*(1+B/G)/P*expo(-G*m+(w+p.m2)*ipos(a+B/2-tau)));
        };
        I L=left(h);
        I R=imin(cap,(imax(d,h+1)+B)*(1-P)/P*expo((sq(h+v)+p.V-sqpos(d-h))/2));
        I b;
        if(k<1000){
            I l=left(-z),m=(d+B)*(1-P)/P*expo((sq(h+v)+p.V-sq(d+z))/2);
            b=(2*h-2*C*B)*(L+l+R+m)-C*(sq(L)+sq(l)+sq(R)+sq(m));
        }else{
            auto cost=[&](I a,I D,I e,I gap){
                I c=D-e-sq(B)/(4*gap)-h;
                return ipos(h-imin(C*c,C1*c))*a;
            };
            b=cost(L,g+tau,p.m2-x,g)+cost(R,d,r+w,G);
        }
        sum=sum+weights[k/2]*b;
    }
    return sum+I(0,1e-12);
}
void lower(){
    for(int k=0;k<5000;k++)weights[k]=grid(2)*phi(grid(k*2));
    int spec[][6]={{460,900,93,200,49340,0},{460,450,93,200,48300,8000},
        {460,450,80,80,61570,6200},{380,360,62,62,80900,5000},
        {305,290,50,50,89160,4500},{275,260,45,45,91390,4300},
        {265,250,43,43,92068,4164}};
    int ranges[][4]={{10,13,865,5000},{13,20,914,4200},{20,41,971,4200}};
    for(auto& t:spec)for(auto& a:ranges){
        bool init=!t[5];I w=grid(t[0]),W=grid(t[1]);
        Stats p=prior(a[0],a[1],t[0],t[1],min(t[2],a[0]==20?74:93),t[3],init);
        I val=init?0:1;
        for(int k=init?0:-t[0];k<(init?450:t[1]);k+=5){
            I base=1-(2+(w+W)*imax(W-grid(k),w+grid(k+5)))*p.F;
            I curv=base-debit(k,w,W,p,grid(a[3]),grid(a[2]),init);
            val=init?val+curv/90:imin(val,curv);
        }
        cout<<"half curvature "<<a[0]<<" "<<t[0]<<" "<<t[1]<<" "<<val.l<<" variance "<<p.V.h<<endl;
        CHECK(val.l>frac(t[4],100000).h);
        I threshold=frac(t[4],100000);
        if(!init)CHECK((K/(K+threshold)).h<frac(t[5],100000).l);
        if(t[5]==4164)CHECK(p.V.h<grid(9).l);
    }
}
I envelope(I y,I z,I gap,I ratio,I W,I b){
    I lhs=expo(imin(0,W*(z-W/2)));
    auto valid=[&](I c){
        I r=imax(gap,(y+c-b+root(sq(y-c+b)+4))/2);
        I val=ratio*ipos(r+b-c)*expo(imax(-200,r*(y-r/2)));
        return val.h<(lhs*c).l;
    };
    double lo=0,hi=30;
    for(int j=0;j<25;j++){
        double m=(lo+hi)/2;
        if(valid(m))hi=m; else lo=m;
    }
    CHECK(valid(hi));return hi;
}
double opt(I A,I B,I u){
    I a=A.h,b=B.h,U=u.h;
    I x=a.h>=0?U:imin(U,ipos(b/(-2*a)));
    return ipos((a*x+b)*x).h;
}
struct Envelope{I pos,neg,h,z,p;};
void upper(int kind,int wi,int hi,int di,int vi,I ratio,int gi,I left,int cap,int goal){
    I W=grid(wi),H=grid(hi),D=grid(di),V=grid(vi),gap=grid(gi);
    vector<Envelope> table;
    for(int k=-10000;k<10000;k+=2){
        I z=grid(k),r=grid(k+2),x=range(z,r);
        I pos=envelope(r,z,gap,ratio,W,0);
        I neg;
        if(left.h>0)neg=envelope(-z,z,grid(5840),left,W,W);
        else{
           neg=ipos(W-z)+root(sq(imax(-z,r)+W)+cap);
           if(k>=-1900)
             neg=imin(neg,grid(2300)*(1+W/G)*(1+ratio)*expo(-G*(z+grid(1900))+H*ipos(W/2-z)));
        }
        CHECK(neg.h<=30);
        table.push_back({pos,neg,k+2<=0?H:W,x,grid(2)*phi(ipos(imax(z,-r)))});
    }
    double mx=0;
    int end=kind?wi:wi/2;
    for(int k=0;k<end;k+=2){
        I t=grid(k),T=range(t,grid(min(k+2,end))),eta=0,lambda=0;
        if(kind==0)lambda=grid(2800)-2*t;
        if(kind==1)lambda=grid(2200)-grid(2400)*t;
        if(kind==2){eta=grid(600);lambda=grid(1500)-3*t;}
        if(kind==3)eta=imax(grid(520),grid(1300)-2*t);
        CHECK(lambda.l>=0 && eta.l>=0);
        I sum=1+grid(80)*eta*D+lambda*V+I(0,1e-9);
        for(auto const& p:table){
            I z=p.z,X=z-T,C=(imax(0,sq(X))-1)/2,E=expo(T*z-sq(T)/2);
            I A=E*C+eta*z-lambda, J=2*(E*(X+T*C)+eta);
            double positive=opt(A,2*p.h*ipos(A)-J,p.pos);
            double negative=opt(A,J+2*p.h*ipos(-A),p.neg);
            sum=sum+p.p*max(positive,negative);
        }
        mx=max(mx,sum.h);
    }
    cout<<"upper curvature "<<kind<<" "<<wi<<" "<<mx<<endl;
    CHECK(mx<grid(goal).l && (K/(K+grid(goal))).l>grid(21).h);
}
int main(){
    constants();cout.precision(12);
    prerequisites();lower();
    upper(0,350,350,4150,190,grid(2600),5840,grid(2600),6,1667);
    upper(1,350,350,4000,211,grid(405),5075,30,8,1703);
    int specs[][3]={{2800,135,360},{3500,98,390},{4000,75,410},{4780,65,443},{4800,29,498},{5850,4,498}};
    for(auto const& r:specs){
        bool low=r[0]<4800;
        upper(low?2:3,r[2],low?110:75,r[0],low?240:220,frac(r[1],1000-r[1]),4600,0,low?22:80,low?1855:1793);
    }
    cout<<"All slope bounds and prerequisites passed."<<endl;
}
