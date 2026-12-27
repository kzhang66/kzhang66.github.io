// AI-assisted. Untrusted dependency pruning for a WITSROW2 certificate.
// Never substitutes for a kernel-checked inequality.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <cstring>
#include <fstream>
#include <iostream>
#include <vector>
#include <sys/mman.h>
#include <sys/stat.h>
#include <fcntl.h>
#include <unistd.h>
using namespace std;
using U=uint32_t; using Q=uint64_t; using Y=unsigned __int128;
using B=unsigned char;
static int n,d,r,rad,L,obs,H,star;
static Q fee[128][256],mass[128][1200],linkfee[128][128][128];
static U countN,emptyRow[128];static Q root;
static const B* data0;
static vector<U> off,child,sib;
static vector<B> seen;
static vector<array<Q,61>> num,tests,scat;
static vector<U> todo;
static Q nodes=0,checks=0,scatters=0,actions=0;
static Q get(const B*p,int s){Q x=0;memcpy(&x,p,s);return x;}
static const B* node(U u){return data0+off[u];}
static Q base(U u){auto p=node(u);return get(p+(p[15]?17:7),8);}
static U edge(U u,int a){for(U v=child[u];v;v=sib[v])if(node(v)[6]==a)return v;return 0;}
static Q val(U u,int a){auto p=node(u);for(int k=0;k<p[15];k++)if(p[16+k*9]==a)return get(p+17+k*9,8);return get(p+7,8);}
static void mark(U u){assert(u&&u<=countN);if(!seen[u]){seen[u]=1;todo.push_back(u);}}
int main(int argc,char**argv){
 assert(argc>=3);
 ifstream in(argv[1]);in>>n>>d>>r>>rad>>L>>obs>>H;assert(in&&n<128&&d>0&&r<63&&rad<550&&L<58);
 star=r*2+1;
 for(int i=0;i<n;i++){
  for(int a=0;a<=star;a++){in>>fee[i][a];assert(in&&fee[i][a]<(Q(1)<<55));}
  for(int t=0;t<=rad;t++){in>>mass[i][rad+t];mass[i][rad-t]=mass[i][rad+t];}assert(in);
 }
 for(int i=1;i<n;i++)for(int b=0;b<star;b++)for(int q=0;q<=min(d,b);q++){
  in>>linkfee[i][b][b-q];assert(in&&linkfee[i][b][b-q]<(Q(1)<<55));
 }
 in>>ws;assert(in.eof());
 int fd=open(argv[2],O_RDONLY);assert(fd>=0);
 struct stat st;assert(!fstat(fd,&st));size_t bytes=st.st_size;
 data0=(const B*)mmap(NULL,bytes,PROT_READ,MAP_PRIVATE,fd,0);assert(data0!=MAP_FAILED);
 assert(bytes>=48&&!memcmp(data0,"WITSROW2",8));int m=8;
 for(int x:{n,d,r,rad,L,obs,H}){assert(get(data0+m,4)==Q(x));m+=4;}
 countN=get(data0+36,4);root=get(data0+40,8);assert(countN<40000000);
 off.resize(countN+1);child.resize(countN+1);sib.resize(countN+1);seen.resize(countN+1);
 size_t j=48;
 for(U k=1;k<=countN;k++){
  assert(j+16<=bytes);off[k]=j;auto p=node(k);U par=get(p,4);assert(par<k&&p[4]<=n&&p[5]<=L&&p[5]<=p[4]);
  if(par){sib[k]=child[par];child[par]=k;}
  else emptyRow[p[4]]=k;
  j+=16+9*p[15];
 }
 assert(j==bytes);num.resize(n+1);tests.resize(n+1);scat.resize(n+1);
 for(int i=0;i<=n;i++)assert(emptyRow[i]);
 assert(base(emptyRow[0])==root);
 int start=argc>=4?atoi(argv[3]):0;assert(start>=0&&start<n);
 vector<Q> cap(countN+1,0);
 vector<vector<vector<U>>> buckets(n+1,vector<vector<U>>(L+1));
 cap[emptyRow[start]]=root=base(emptyRow[start]);
 U reached=0;Q totalActs=0;bool write=argc>=5;
 auto request=[&](U u,Q q){
  if(!q)return;
  assert(u&&u<=countN);
  if(!cap[u]){auto p=node(u);buckets[p[4]][p[5]].push_back(u);}
  cap[u]=max(cap[u],q);
 };
 buckets[start][0].push_back(emptyRow[start]);
 ofstream plan;if(write){plan.open(argv[4]);assert(plan);}
 Q totaldepth=0,paid=0,freeStep=0;
 for(int i=start;i<n;i++)for(int l=L;l>=0;l--){
   for(U u:buckets[i][l]){
    U par=get(node(u),4);auto p=node(u);
    assert(cap[u]&&cap[u]<=get(p+7,8));Q bound=cap[u];
    int h[61];for(int k=l-1,v=u;k>=0;k--){h[k]=node(v)[6];v=get(node(v),4);}
    num[i][l]++;reached++;
    if(write)plan<<u<<" "<<off[u]<<" "<<cap[u]<<" "<<par;
    if(par)request(par,bound);
    auto test=[&](int a,Q inh){
      if(l&&a!=star&&d+a<h[0])return;
      Q target=min(val(u,a),cap[u]);
      if(target<=inh)return;
      checks++;tests[i][l]++;
      Q paidFee=fee[i][a];
      if(l&&a!=star){assert(0<=h[0]&&h[0]<star);paidFee+=linkfee[i][h[0]][a];}
      Q need=target>paidFee?target-paidFee:0;
      if(!need){freeStep++;return;}
      U v=emptyRow[i+1],best=v;U path[62];int cnt=1;path[0]=v;
      if(need>base(v)&&a!=star&&i+1<n){
       for(int k=0;k<=l;k++){
         v=edge(v,k?h[k-1]:a);if(!v)break;
         path[cnt++]=v;
         if(base(v)>base(best))best=v;
         if(base(best)>=need)break;
       }
      }
      if(base(best)<need){
       assert(l&&a!=star);scatters++;scat[i][l]++;totaldepth+=l;
       const int last=2*rad+1-(d+a-h[0])*obs;assert(last>0);
       Q b[1200],mom[1200];fill_n(b,last,0);fill_n(mom,last,0);
       for(int j=0;j<l;j++){
         const int gap=d*(j+1)+a-h[j],sz=2*rad+1-gap*obs;if(sz<=0)break;assert(gap>=0&&sz<=last);
         const Q* f=mass[i-j-1]+gap*obs;
         for(int t=0;t<sz;t++){b[t]+=f[t];mom[t]+=Q(gap)*f[t];}
       }
       Y sum=0;
       for(int t=0;t<last;t++)if(mom[t]){
         Q g=mass[i][t];Y frac=Y(mom[t])*g/(g+b[t]);sum+=Y(mom[t])*frac/b[t];
       }
       Q got=Q((sum*1000*H*H)>>56);
       need=got>=need?0:need-got;
       if(!need){paid++;return;}
       for(int j=0;j<cnt;j++)if(base(path[j])>=need){best=path[j];break;}
      }
      assert(base(best)>=need);request(best,need);if(write)plan<<" "<<best;
    };
    if(!par)for(int a=0;a<=star;a++)test(a,0);
    else {auto q=node(par);for(int k=0;k<q[15];k++){Q inh=get(q+17+k*9,8);if(inh>=bound)break;test(q[16+k*9],inh);}}
    if(write)plan<<"\n";
   }
 }
 cout<<"start "<<start<<" base "<<root<<" total "<<countN<<" reached "<<reached<<" tests "<<checks<<" scatters "<<scatters<<" touched_letters "<<totaldepth<<" nofuture "<<paid<<" movement "<<freeStep<<"\n";
 for(int i=start;i<=n;i++){
  Q a=0,b=0,c=0;for(int l=0;l<=L;l++){a+=num[i][l];b+=tests[i][l];c+=scat[i][l];}
  cout<<"site "<<i<<" nodes "<<a<<" tests "<<b<<" scatters "<<c<<"\n";
 }
}
