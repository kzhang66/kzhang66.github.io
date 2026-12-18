#pragma once
#include <fstream>
double arc100[21][145];
double arcvalue(double x,int j){
 double a=0,b=0;
 for(int k=20;k>0;k--){double c=2*x*a-b+arc100[k][j];b=a;a=c;}
 return x*a-b+arc100[0][j];
}
double radius(Bounds B,double w){return max(B.h-w,w-B.l);}
void capture(bool clipped){
 std::ifstream in("rank/arc.txt");
 for(auto &row:arc100)for(auto &x:row){in>>x;assert(in);x/=8e20;}
 constexpr double D=3.29462462351828166;
 double highphase=0,outerupper=0,outerlower=0,conditional=0,conditional2=0;
 double miss[2]={},rd[2]={},sd[2]={};
 double er[13]={},eu[12]={},um[12]={},dv[12]={},mcut=0;
 for(int j=0;j<4150;j++){
    Bounds Z={max(0.,.001*j-eps),.001*(j+1)+eps};
    auto z=get(Z);
    if(2*Z.l>z.L.h+eps)continue;
    Z.h=min(Z.h,z.L.h/2+eps);
    Bounds C[13],M[12];
    for(auto &b:C)b={-60.,60.};
    for(auto &b:M)b={-60.,60.};
    C[6]=Z;C[5].h=-Z.l+eps;
    for(int i=6;i<10;i++)C[i+1]=add(C[i],get(C[i]).R);
    for(int i=6;i>2;i--)C[i-1]=inter(C[i-1],sub(C[i],get(C[i]).L));
    bool ok=true;
    assert(C[3].l> -25 && C[9].h<26);
    // First narrow the outer cut by the incident full branch.
    auto dl=get(C[3]),dr=get(C[9]);
    C[2]=inter(C[2],sub(sub(C[3],dl.dl),baseL));
    C[10]=inter(C[10],add(add(C[9],dr.dr),baseL));
    for(int k=0;k<4;k++)for(int i=3;i<=9;i++){
       auto d=get(C[i]);
       M[i-1]=inter(M[i-1],sub(C[i],d.dl));
       M[i]=inter(M[i],add(C[i],d.dr));
       M[i]=inter(M[i],add(M[i-1],d.g));
       M[i-1]=inter(M[i-1],sub(M[i],d.g));
       C[i]=inter(C[i],inter(add(M[i-1],d.dl),sub(M[i],d.dr)));
       if(i>3)C[i-1]=inter(C[i-1],sub(C[i],d.L));
       if(i<9)C[i+1]=inter(C[i+1],add(C[i],d.R));
       if(i==6)C[5].h=min(C[5].h,-C[6].l+eps);
       if(empty(M[i-1])||empty(M[i])||empty(C[i])||empty(C[i-1])||empty(C[i+1])){ok=false;break;}
    }
    if(!ok)continue;
    C[2]=inter(C[2],sub(M[2],baseL));
    C[10]=inter(C[10],add(M[9],baseL));
    assert(C[2].l> -34.5 && C[10].h<34.5);
    for(int k=0;k<9&&ok;k++)for(int i=2;i<=10;i++){
       auto d=get(C[i]);
       M[i-1]=inter(M[i-1],sub(C[i],d.dl));
       M[i]=inter(M[i],add(C[i],d.dr));
       M[i]=inter(M[i],add(M[i-1],d.g));
       M[i-1]=inter(M[i-1],sub(M[i],d.g));
       C[i]=inter(C[i],inter(add(M[i-1],d.dl),sub(M[i],d.dr)));
       if(i>2)C[i-1]=inter(C[i-1],sub(C[i],d.L));
       if(i<10)C[i+1]=inter(C[i+1],add(C[i],d.R));
       if(i==6)C[5].h=min(C[5].h,-C[6].l+eps);
       if(empty(M[i-1])||empty(M[i])||empty(C[i])||empty(C[i-1])||empty(C[i+1])){ok=false;break;}
    }
    if(!ok)continue;
    mcut=max(mcut,C[6].h);
    double s=clipped?min(D,(Z.h+Z.l)/2):(Z.h+Z.l)/2,x=2*s/D-1;
    for(int side=0;side<2;side++){
       int i=side?10:2,k=side?10:1;
       Bounds r=side?C[i]:Bounds{-C[i].h,-C[i].l};
       Bounds m=side?M[k]:Bounds{-M[k].h,-M[k].l};
       auto f=get(r);
       auto del=inter(f.dr,sub(m,r));
       double last=34.5;
       Bounds next=add(r,f.R);
       next=inter(next,add(m,baseL));
       Bounds region=inter(next,{0,34.5});

       auto prev=side?C[9]:Bounds{-C[3].h,-C[3].l};
       double base0=std::abs(arcvalue(x,side?9:3)),base1=std::abs(arcvalue(x,i));
       prev=inter(prev,{base0-.09069,base0+.09069});
       if(!empty(prev)&&Z.h>=D-.023){
          Bounds rad=inter(add(prev,get(prev).R),r);
          for(int it=0;it<4;it++)rad=inter(rad,add(add(prev,get(prev).dr),get(rad).dl));
          if(!empty(rad))conditional=max(conditional,radius(rad,base1)+.00068);
       }
       for(int loop=0;loop<5&&!empty(region);loop++){
           int l=max(0,int(floor(region.l*Grid-eps))),h=min(N-1,int(floor(region.h*Grid+eps)));
           Bounds hits={100,-100};
           for(int u=l;u<=h;u++){
             auto test=inter(region,{1.*u/Grid-eps,1.*(u+1)/Grid+eps});
             auto a=data1[u];
             test=inter(inter(test,add(m,a.dl)),add(r,a.L));
             if(!empty(test))hits=hull(hits,test);
           }
           region=inter(region,hits);
       }
       if(!empty(region))last=region.l;
       double target=std::abs(arcvalue(x,side?11:1));
       if(side==0 && Z.h>=D-.023 && !empty(region)){
          auto rnew=inter(r,{base1-.07069,base1+.07069});
          if(!empty(rnew)){
              auto mn=inter(m,add(rnew,get(rnew).dr));
              auto cnew=inter(region,add(rnew,get(rnew).R));
              for(int it=0;it<4&&!empty(cnew);it++)
                 cnew=inter(cnew,inter(add(mn,get(cnew).dl),add(rnew,get(cnew).L)));
              if(!empty(cnew))conditional2=max(conditional2,radius(cnew,target)+.00068);
          }
       }
       if(!empty(region)){
         miss[side]=max(miss[side],target-last+.00068);
         if(side==0&&Z.h>=D-.12001)outerlower=max(outerlower,target-last+.00068);
       }
       if(side==0 && Z.h>=D-.12001){
           highphase=max(highphase,next.h);
           if(!empty(region))outerupper=max(outerupper,region.h-target+.00068);
       }
       double r0=std::abs(arcvalue(x,i)),h=(target-r0)*.5;
       // Mean of P_s by retaining the affine part in z.

       const auto F=[](double t){return press100::pi0/5*press100::ex(-t*t/50.);};
       auto fromleft=[&](int u,int v){return 25*(F(u*.001)-F(v*.001))/(Q(u)-Q(v))-.001*u;};
       Bounds mu={fromleft(up(r0),down(target))-.0001,fromleft(down(r0),up(target))+.0001};
       double y=(mu.h+mu.l)*.5/h-1;
       int j0=13+11*k;
       double a=std::abs(arcvalue(x,j0))+y*arcvalue(x,j0+1),err=(mu.h-mu.l)*.5/h*std::abs(arcvalue(x,j0+1));
       for(int l=2;l<=10;l++)err+=std::abs(arcvalue(x,j0+l));
       rd[side]=max(rd[side],radius(del,a-r0)+err+.0022);
       sd[side]=max(sd[side],radius(m,a)+err+.0015);
    }
    for(int i=2;i<=10;i++)er[i]=max(er[i],radius(C[i],arcvalue(x,i))+.00068);
    for(int i=2;i<10;i++){
       Bounds L=inter(inter(get(C[i]).R,get(C[i+1]).L),sub(C[i+1],C[i]));
       int a=down(C[i+1].l),b=up(C[i+1].h);
       int la=down(L.l),lb=up(L.h);
       auto meanfromend=[](int c,int H){
          int l=c-H;
          auto f=[](int i){return press100::pi0/5*press100::ex((i*.001)*(-i*.001)/50);};
          double p=l+c<0?Q(-c)-Q(-l):Q(l)-Q(c);
          return c*.001-25*(f(l)-f(c))/p;
       };
       Bounds R={meanfromend(a,la)-.0001,meanfromend(b,lb)+.0001};
       auto width=half(L);
       auto shift=sub(R,width);
       auto A=add(M[i],{.0315*shift.l,.0315*shift.h});
       int k=13+i*11;
       double err=radius(A,arcvalue(x,k))+radius({.0315*width.l,.0315*width.h},arcvalue(x,k+1));
       for(int l=2;l<=10;l++)err+=abs(arcvalue(x,k+l));
       double m=arcvalue(x,k);
       dv[i]=max(dv[i],radius(L,arcvalue(x,i+1)-arcvalue(x,i))+.00068);
       Bounds X={meanfromend(-up(C[i].h),la)-.0001,meanfromend(-down(C[i].l),lb)+.0001};
       double lo=M[i].l-.042*X.h, hi=M[i].h+.042*R.h;
       auto dr=get(C[i]).dr,dl=get(C[i+1]).dl;
       lo=max(lo,.958*M[i].l+.042*(C[i].l-dl.h+R.l)-eps);
       hi=min(hi,.958*M[i].h+.042*(C[i+1].h+dr.h-X.l)+eps);
       um[i]=max(um[i],max(m-lo,hi-m)+.00071);
       eu[i]=max(eu[i],err+.0105*max(R.h,L.h-R.l)+.00071);
    }
 }
 printf("conditional %.8f conditional2 %.8f\n",conditional,conditional2);
 printf("highphase lower %.7f upper %.7f max %.7f\n",outerlower,outerupper,highphase);
 for(int j=0;j<2;j++)printf("outer side %d miss %.7f dr %.7f mean %.7f\n",j,miss[j],rd[j],sd[j]);
 printf("nearest cut <= %.8g\n",mcut);
 for(int i=2;i<=10;i++)printf("index %d cut %.7f profile %.7f U %.7f diff %.7f\n",i,er[i],eu[i],um[i],dv[i]);
}
