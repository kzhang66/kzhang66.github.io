// g++ -std=c++20 -O3 -ffp-contract=off hessian.cpp -o hessian
// ./hessian < nodes.dat
#include <algorithm>
#include <cassert>
#include <bit>
#include <cmath>
#include <iostream>
#include <cstdint>
#include <limits>
using namespace std;
static_assert(numeric_limits<double>::is_iec559);
#ifdef NDEBUG
#error assertions required
#endif
double up(double x){
 if(x==0) return numeric_limits<double>::denorm_min();
 return bit_cast<double>(bit_cast<uint64_t>(x)+(x>0?1:-1));
}
struct I{
 double a,b;
 I(double v=0):a(v),b(v){}
 I(double l,double u):a(l),b(u){}
 double mag()const{return max(b,-a);}
};
I rad(double t){return I(-t,t);}
I operator+(I x,I y){return I(-up(-x.a-y.a),up(x.b+y.b));}
I operator-(I x,I y){return x+I(-y.b,-y.a);}
I operator*(I x,I y){
 double a=x.a*y.a,b=x.b*y.a,c=x.a*y.b,d=x.b*y.b;
 return I(-up(-min(min(a,b),min(c,d))),up(max(max(a,b),max(c,d))));
}
I operator/(I x,I y){assert(y.a>0);return x*I(-up(-1/y.b),up(1/y.a));}
I phi(I z){
 if(z.a>=34||z.b<=-34) return I(0,1e-250);
 I t=z*z*(-1./4096),s=1;
 for(int k=17;k>=1;k--) s=1+s*t/k;
 s=s+rad(1e-23);
 for(int k=0;k<11;k++) s=s*s;
 return s*I(.3989422804014326,.3989422804014328);
}
constexpr int N=13,M=11,T=50,R=N*T,H=125;
int cut(int j){return j<6?j+1:j+2;}
I K=I(1)/25,x[R],u[R],m[R],Q[N][M],lambda[M],fc[M],g[R][M],b[R][M],G[R],U[M][M],L[M][M],qq;
I z[R],A[R],D[R],E[R];
double read64(){
 uint64_t bits;
 if(!(cin>>bits)) abort();
 return bit_cast<double>(bits);
}
int main(){
 for(int r=0;r<R;r++){
    double a=read64(),b=read64(),c=read64();
    x[r]=a+rad(.00200011);u[r]=b+rad(.00234011);
    // log length and density variation together
    m[r]=c*I(.9953,1.0047);
 }
 for(int i=0;i<N;i++)for(int j=0;j<M;j++){
    double v=read64();Q[i][j]=v;
 }
 for(int j=0;j<M;j++){
    double v=read64();lambda[j]=v;fc[j]=v*I(v)*I(.9958,1.0042);
 }
 assert(cin.good());
 for(int yy=-57*H;yy<=57*H;yy++){
    I y=I(yy)/H,p=0,num=0,bulk[N]={},Mat[N][M]={},ed[M];
    for(int r=0;r<R;r++){
        z[r]=y-u[r];A[r]=phi(z[r]);
        I w=m[r]*A[r]; p=p+w;num=num+w*z[r];
    }
    assert(p.a>1e-97);
    double center=(num.a+num.b)/(p.a+p.b);
    I shifted=0;
    for(int r=0;r<R;r++)shifted=shifted+(m[r]*A[r])*(z[r]-center);
    I mean=center+shifted/p;
    for(int r=0;r<R;r++){
        I e=mean-z[r];D[r]=(1+e*z[r])*A[r];E[r]=e*A[r];
        bulk[r/T]=bulk[r/T]+D[r]*m[r];
        if(!((r%T)%49)) G[r]=G[r]+E[r]*(1+e*z[r]*.5);
    }
    for(int j=0;j<M;j++){
        int k=T*cut(j); ed[j]=fc[j]*(E[k-1]-E[k]);
        for(int i=0;i<N;i++){
            I t=ed[j];
            for(int l=0;l<N;l++) if(l!=i)
               t=t+bulk[l]*(Q[l][j]-Q[i][j]);
            Mat[i][j]=t/p;
        }
    }
    for(int r=0;r<R;r++){
       for(int j=0;j<M;j++){
          if(r%T%49)g[r][j]=g[r][j]+D[r]*Mat[r/T][j];
          else b[r][j]=b[r][j]+E[r]*Mat[r/T][j];
       }
    }
 }
 double maxG=0;
 for(int r=0;r<R;r++){
    int i=r/T;
    if(r%T%49==0){
       G[r]=G[r]/H+K*(u[r]-x[r])+rad(1e-7);
       maxG=max(maxG,G[r].mag());
       for(int j=0;j<M;j++)
          b[r][j]=(K*(u[r]-x[r])*Q[i][j]-b[r][j]/H)/lambda[j]+rad(1e-7);
    }else{
       for(int j=0;j<M;j++)
          g[r][j]=(K*Q[i][j]-g[r][j]/H)/lambda[j]+rad(1e-7);
       for(int j=0;j<M;j++){
          I q=Q[i][j]/lambda[j];
          qq=qq+m[r]*q*q;
          for(int l=0;l<M;l++){
            L[j][l]=L[j][l]+m[r]*g[r][j].mag()*g[r][l].mag();
            U[j][l]=U[j][l]+m[r]*q*g[r][l];
          }
       }
    }
 }
 for(int j=0;j<M;j++){
    int k=T*cut(j);
    for(int l=0;l<M;l++){
       I bb=b[k-1][l]-b[k][l];
       if(l==j) bb=bb+(K*(u[k]-u[k-1])+(G[k-1]-I(0))*rad(.06501)+G[k]*rad(.06501))/lambda[j];
       U[j][l]=U[j][l]+fc[j]*bb/lambda[j];
    }
 }
 I Z[M][M]; double w[M]; double maxL=0;
 for(int i=0;i<M;i++){
    I row=0;w[i]=1;
    for(int j=0;j<M;j++){
       row=row+L[i][j];
       I a=(U[i][j]+U[j][i])*.5;
       Z[i][j]=(i==j?a.a:-a.mag());
    }
    maxL=max(maxL,row.b);
 }
 for(int t=0;t<1000;t++){
    double a[M],best=0;
    for(int i=0;i<M;i++){
       a[i]=w[i];
       for(int j=0;j<M;j++) a[i]-=Z[i][j].a*w[j];
       best=max(best,a[i]);
    }
    for(int i=0;i<M;i++)w[i]=a[i]/best;
 }
 double minZ=1;
 double d[M];for(double& v:d)v=1;
 for(int t=0;t<100;t++){
     double a[M]={},best=0;
     for(int i=0;i<M;i++){
         for(int j=0;j<M;j++)a[i]+=L[i][j].b*d[j];
         best=max(best,a[i]);
     }
     for(int i=0;i<M;i++)d[i]=a[i]/best;
 }
 maxL=0;
 for(int i=0;i<M;i++){
     I row=0;
     for(int j=0;j<M;j++)row=row+L[i][j]*d[j];
     maxL=max(maxL,(row/d[i]).b);
 }
 for(int i=0;i<M;i++){
    I row=0;
    for(int j=0;j<M;j++)row=row+Z[i][j]*w[j];
    minZ=min(minZ,(row/w[i]).a);
 }
 cout.precision(13);
 cout<<"q2 "<<qq.b<<" g2 "<<maxL<<" endpoint G "<<maxG<<" matrix lower "<<minZ<<endl;
 assert(maxL<.000430&&qq.b<6.24&&minZ>.0535&&maxG<.0082);
}
