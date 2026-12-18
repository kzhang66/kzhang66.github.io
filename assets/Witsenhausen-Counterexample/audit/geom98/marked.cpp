#include <fstream>
// Pruned integer shortest paths for the unrestricted lower bound. See the paper.
// Position i corresponds to (i-A)*2/H. Count j corresponds to j+LM sites.
// Prices use units of 1/M, profiles use 1/C. The two incoming tables are
// dp[position][left_count][right_count] and tred[position][risk_bin].
#ifdef NDEBUG
#error Assertions must be enabled
#endif
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <cmath>
using namespace std;
using I=int64_t; using U=uint64_t;
constexpr I inf=3000000000000LL,M=100000000000LL,C=100000000;
constexpr int R=16,N=35-R,H=50,G=4*H,A=12*H,LM=38,RM=88,D=RM-LM+1,MG=88;
constexpr I BH=35000000,HH=45000000;
constexpr int off=2*A+300;
I p[2*off], w[2*off],el[2*A+1][G+1],er[2*A+1][G+1],ml[2*A+1][G+1],mr[2*A+1][G+1];
I profile[N][G+1],red[N], mixed[G+1][N],cut[G+1],cost[G+1][65537],inc[G+1][65537],den[G+1][65537],offs[G+1][65537];
I zzl[2*A+1][N][G+1],zzr[2*A+1][N][G+1];I rl[2*A+1][N][G+1],rr[2*A+1][N][G+1],tred[2*A+1][N],mass[2*A+1][D][D],eff[2*A+1][D][D],dp[2*A+1][D][D];
I unit(int d){
 // d units of .04. floor of 1e8 (.038425 s^2 - .000004 s^4)
 I t=d*d;return (3842500*t*625-400*t*t)/(625*625);
}

I dl[2*A+1][G+1],dr[2*A+1][G+1];
I gl[2*A+1][G+1],grr[2*A+1][G+1];
I floorpay(I q,I c){assert(q>=0 && c>=0 && q<=M && (c<=C || (c<3*C && q<M/4)));return U(q)*c/C;}
I price(I q,I c){assert(q>=0 && q<=M && c>=0 && c<=C);return U(q)*c/C;}
I sumw(int a,int b){return w[b+off]-w[a+off-1];}
I pw(int i){return p[i+off];}
I charge(int s,I a,I b){
 if(a<b) swap(a,b);
 if(!b) return 0;
 I r=(b<<16)/a;
 if(r==65536) return price(a,cost[s][r]);
 // interpolate in the true mass ratio, then round down
 I dx=(b<<16)-a*offs[s][r];
 return (U(a)*cost[s][r]+(__uint128_t(dx)*inc[s][r])/den[s][r])/C;
}
int maxh(int t){return t<0?R:t+R+1;}
bool ok(int s,int t,int z){return cut[s]<=1000000*(maxh(t)+maxh(z));}

void readinput(){
 I v[5];for(auto &a:v)cin>>a;
 assert(v[0]==H&&v[1]==R&&v[2]==G&&v[3]==M&&v[4]==C);
 for(int i=0;i<=10*H;i++) {I x;cin>>x;p[off+A+i]=p[off+A-i]=x;}
 for(int i=1;i<off*2;i++) w[i]=w[i-1]+p[i];
 assert(w[2*off-1]<=M);
 for(I &x:red)cin>>x;
 for(auto &a:profile){
  for(I &x:a)cin>>x;
  assert(is_sorted(a,a+G+1));
 }
 for(int s=MG;s<=G;s++){
  I last=0;
  for(int k=1;k<=256;k++){
   I x;cin>>x;
   assert(x>=last&&x<=C);
   int a=(k-1)*(k-1),b=k*k; if(a) x=min(x,last*b/a);assert(last*b>=x*a);
   assert(x-last<10000000);
   for(int j=a;j<b;j++){
      cost[s][j]=last;offs[s][j]=a;inc[s][j]=x-last;den[s][j]=b-a;
   }
   cost[s][b]=x;
   last=x;
  }
  for(I &x:mixed[s]){cin>>x;assert(x>=0&&x<=C);}
  I skip;cin>>skip;assert(skip==0);
 }
 for(int s=MG;s<=G;s++)cin>>cut[s];
 assert(cin.good());
 for(int i=0;i<=2*A;i++){
  for(int d=1;d<=G;d++){
   el[i][d]=el[i][d-1]+floorpay(pw(i-d),unit(d));
   er[i][d]=er[i][d-1]+floorpay(pw(i+d),unit(d));
   gl[i][d]=gl[i][d-1]+d*d*pw(i-d);
   grr[i][d]=grr[i][d-1]+d*d*pw(i+d);
   dl[i][d]=dl[i][d-1]+d*pw(i-d);
   dr[i][d]=dr[i][d-1]+d*pw(i+d);
   ml[i][d]=ml[i][d-1]+pw(i-d);
   mr[i][d]=mr[i][d-1]+pw(i+d);
   for(int t=0;t<N;t++){
    I v=profile[t][d];
    I u=min(BH,v);
    I a0=min(HH,v);
    zzl[i][t][d]=zzl[i][t][d-1]+price(pw(i-d),a0)-price(pw(i-d),u);
    zzr[i][t][d]=zzr[i][t][d-1]+price(pw(i+d),a0)-price(pw(i+d),u);
    rl[i][t][d]=rl[i][t][d-1]+floorpay(pw(i-d),u);
    rr[i][t][d]=rr[i][t][d-1]+floorpay(pw(i+d),u);
   }
  }
  for(int j=0;j<D;j++)for(int k=0;k<D;k++){
   I n=pw(i)+ml[i][j+LM]+mr[i][k+LM];
   I t=abs(dl[i][j+LM]-dr[i][k+LM]), u=gl[i][j+LM]+grr[i][k+LM];
   // Minimize the quadratic over the unknown rounding error, in [-1,1].
   I delta=0;
   if(n && t<=n) delta=I(480*((__int128)n*u-(__int128)t*t)/((__int128)n*C));
   if(t>n) delta=480*(u-2*t+n)/C;
   assert(delta>=0);
   mass[i][j][k]=n+delta;
   if(j)assert(mass[i][j][k]>=mass[i][j-1][k]);
   assert(mass[i][j][k]<M);
   eff[i][j][k]=el[i][j+LM]+er[i][k+LM];
  }
 }
}
I redmix(int s,int t,int z,int a,int b){
 // left type D vertex a and right type D vertex b
 static thread_local int split[G+1][N][N]={};
 int &k=split[s][t][z];
 if(!k){int l=0;while(l<s-1 && profile[t][l+1]<=profile[z][s-1-l])l++;k=l;}
 return rr[a][t][k]+rl[b][z][s-1-k];
}
struct row{I d,m;};
struct vectorlist{row v[D];int n=0;};
vectorlist valid[2*A+1][D];
I endv[2*A+1];
I extra(int i, int n, int sign, I p){
 I u=0;
 for(int j=n+1;j<=99;j++){
  int r= max(0,520-4*(j+1)); 
  u+=price(pw(i+sign*j),min(I(10000000),I(400*r*r)));
 }
 return min(price(p,1450000),u);
}
int main(){
 readinput();
 I ans=price(sumw(0,2*A),BH);
 I agg=inf;
 for(int i=0;i<=2*A;i++){
  // A long incoming gap, or the first retained center.
  I f=price(sumw(0,i-G-1),BH);
  int b=i-G;
  if(b>=0)agg=min(agg,endv[b]);
  I start=min(I(0),agg);
  for(int t=0;t<N;t++){
   tred[i][t]=start+f+rl[i][t][G]+floorpay(pw(i),red[t]);
  }
  for(int j=0;j<D;j++){
    I d=start+price(sumw(0,i-j-LM-1),BH);
    for(int k=0;k<D;k++)dp[i][j][k]=d+extra(i,j+LM,-1,mass[i][j][k]);
  }
  // Short gaps. The red half of a mixed gap is minimized pointwise.
  for(int it=0;it<G-MG;it++){
   // Try likely spacings first. Every spacing is still tested.
   int s=(it<71 ? 164+(it%2?-(it+1)/2:it/2) : G-1-it);
   if(s>i) continue;
   int a=i-s;
   for(int t=0;t<N;t++){
    I ft=tred[a][t];
    for(int z=0;z<N;z++) if(ok(s,t,z)){
     I u=ft+redmix(s,t,z,a,i)+price(pw(i),red[z]);
     tred[i][z]=min(tred[i][z],u);
    }
    if(!ok(s,t,-1))continue;
    I c=mixed[s][t];
    for(int j=0;j<D&&j+LM<s;j++){
     I dt=ft+rr[a][t][s-1-j-LM];
     I al=(j+LM>=89)?0:zzr[a][t][s-1-j-LM]-zzr[a][t][max(0,s-90)];
     I *Q=mass[i][j],*out=dp[i][j];
     I e=max(I(0),1450000-c);
     if(dt+price(Q[0],c)+min(al,price(Q[0],e)) < out[D-1]){
      for(int k=0;k<D;k++)out[k]=min(out[k],dt+price(Q[k],c)+min(al,price(Q[k],e)));
     }
     I rt=rl[i][t][s-1-j-LM]+price(pw(i),red[t]);
     I ar=(j+LM>=89)?0:zzl[i][t][s-1-j-LM]-zzl[i][t][max(0,s-90)];auto &v=valid[a][j];
     if(rt+v.v[v.n-1].d+price(v.v[0].m,c)+min(ar,price(v.v[0].m,e)) < tred[i][t]){
        for(int l=0;l<v.n;l++)
           tred[i][t]=min(tred[i][t],rt+v.v[l].d+price(v.v[l].m,c)+min(ar,price(v.v[l].m,e)));
     }
    }
   }
   if(!ok(s,-1,-1))continue;
   I h=HH;
   for(int j=0;j<D;j++)for(int b=0;b<D;b++){
    int r=b+LM,l=j+LM;
    if(r+l>s-1)continue;
    if(r+l==s-1){if(abs(r-l)>31)continue;}
    else if(min(r,l)<65)continue;
    I c=price(sumw(a+r+1,i-l-1),h);
    const auto &v=valid[a][b];
    I *out=dp[i][j],*Q=mass[i][j];
    I high=out[D-1];
    I low=v.v[v.n-1].d+c;
    if(low>=high || low+charge(s,v.v[0].m,Q[0])>=high)continue;
    for(int l0=v.n-1;l0>=0;l0--){
     I dt=v.v[l0].d+c;
     if(dt>=out[D-1]) break;
     I p0=v.v[l0].m;
     if(dt+charge(s,p0,Q[0])>=out[D-1])continue;
     for(int k=0;k<D;k++){
      I q=Q[k];
      out[k]=min(out[k],dt+charge(s,p0,q));
     }
    }
   }
  }
  // Finalize type G profiles, prune dominated states, price an open end.
  I last=inf;
  for(int j=0;j<D;j++)for(int k=0;k<D;k++){
   if(k)assert(mass[i][j][k]>=mass[i][j][k-1]);
   I d=(dp[i][j][k]+=eff[i][j][k]);
   auto &v=valid[i][k];
   if(!v.n || d<v.v[v.n-1].d) v.v[v.n++]={d,mass[i][j][k]};
   last=min(last,d+extra(i,k+LM,1,mass[i][j][k])-price(sumw(0,i+k+LM),BH)-1);
  }
  for(int t=0;t<N;t++)
    last=min(last,tred[i][t]+rr[i][t][G]-price(sumw(0,i+G),BH)-1);
  endv[i]=last;
  ans=min(ans,price(sumw(0,2*A),BH)+last);
 }
 cout<<"floor "<<ans<<" units 1/"<<M<<"\n";
 ofstream out("build/margins");
 for(int i=0;i<=2*A;i++){
  int a=2*A-i;
  I m=inf;
  for(int j=0;j<D;j++)for(int k=0;k<D;k++)
    m=min(m,dp[i][j][k]+dp[a][k][j]-eff[i][j][k]);
  out<<i-A<<" "<<m;
  for(int t=0;t<N;t++){
   I d=tred[i][t]+tred[a][t]-price(pw(i),red[t]);

   out<<" "<<d;
  }
  out<<"\n";
 }

 // Join two reflected prefixes, with a specified edge.
 ofstream ed("build/edges");
 #pragma omp parallel for schedule(dynamic)
 for(int a=0;a<=2*A;a++)for(int s=MG;s<G && a+s<=2*A;s++){
  int i=a+s,b=2*A-i;
  I gg=inf,gr=inf,rg=inf,red2=inf;
  for(int t=0;t<N;t++){
   for(int z=0;z<N;z++) if(ok(s,t,z))
    red2=min(red2,tred[a][t]+tred[b][z]+redmix(s,t,z,a,i));
   if(!ok(s,t,-1))continue;
   for(int d0=0;d0<=1;d0++){
    int c0=d0?b:a,c1=d0?a:b;
    I &z=d0?rg:gr;
    I c=mixed[s][t];
    for(int j=0;j<D&&j+LM<s;j++){
     int n=s-1-j-LM;
     I m0=tred[c1][t]+rr[c1][t][n];
     I al=j+LM>=89?0:zzr[c1][t][n]-zzr[c1][t][max(0,s-90)];
     auto &v=valid[c0][j];
     if(m0+v.v[v.n-1].d+price(v.v[0].m,c)>=z)continue;
     for(int l=0;l<v.n;l++){
      I m=v.v[l].m;
      z=min(z,m0+v.v[l].d+price(m,c)+min(al,price(m,max(I(0),1450000-c))));
     }
    }
   }
  }
  if(ok(s,-1,-1))
  for(int j=0;j<D;j++)for(int k=0;k<D;k++){
   int r=j+LM,l=k+LM;
   if(r+l>s-1)continue;
   if(r+l==s-1){if(abs(r-l)>31)continue;}
   else if(min(r,l)<65)continue;
   I c=price(sumw(a+r+1,i-l-1),HH);
   auto &v=valid[a][j];auto &u=valid[b][k];
   I d0=c+v.v[v.n-1].d+u.v[u.n-1].d;
   if(d0>=gg || d0+charge(s,v.v[0].m,u.v[0].m)>=gg)continue;
   for(int z=0;z<v.n;z++)for(int f=0;f<u.n;f++){
    I x=c+v.v[z].d+u.v[f].d;
    if(x<gg)gg=min(gg,x+charge(s,v.v[z].m,u.v[f].m));
   }
  }
  #pragma omp critical
  ed<<a-A<<" "<<i-A<<" "<<gg<<" "<<gr<<" "<<rg<<" "<<red2<<"\n";
 }
 // arbitrary ends, including missing endpoints
 I total=price(sumw(0,2*A),BH);
 for(int a=-1;a<=2*A;a++)for(int i=a+1;i<=2*A+1;i++){
  if(a>=0&&i<=2*A&&i-a<G)continue;
  I d=total+(a<0?0:endv[a])+(i>2*A?0:endv[2*A-i]);
  ed<<(a<0?-10000:a-A)<<" "<<(i>2*A?10000:i-A)<<" "<<d<<" "<<d<<" "<<d<<" "<<d<<"\n";
 }

}
