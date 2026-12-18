#pragma once
#include <fstream>
Ival arc100[21][145];
Ival arcvalue(double x,int j){
 Ival X=widen(x,1e-12),a=0,b=0;
 for(int k=20;k>0;k--){Ival c=2*X*a-b+arc100[k][j];b=a;a=c;}
 auto y=X*a-b+arc100[0][j];
 assert(y.h-y.l<1e-7);
 return y;
}
inline Ival raycoef(double x,int j,int side){
 auto y=arcvalue(x,j);if(side==0)y=-y;assert(y.l>0);return y;
}
inline double radius(Bounds B,Ival x){return mag(Ival(B.l,B.h)-x);}
void capture(bool clipped){
 std::ifstream in("rank/arc.txt");
 for(auto &row:arc100)for(auto &x:row){
    std::string token;in>>token;assert(in);
    bool neg=token[0]=='-';x=0;
    for(unsigned i=neg;i<token.size();i++){
       assert(token[i]>='0' && token[i]<='9');
       x=10*x+int(token[i]-'0');
    }
    x=x/(Ival(8000000000.)*100000000000.);
    if(neg)x=-x;
 }
 constexpr double D=3.29462462351828166;
 double right_region=0, left_amin=100, amax=0; int accepted=0; double highphase=0,outerupper=0,outerlower=0,conditional=0,conditional2=0;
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
    for(int k=0;k<4&&ok;k++)for(int i=3;i<=9;i++){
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
    mcut=max(mcut,C[6].h);accepted++;
    assert(C[6].h<3.34860);
    left_amin=min({left_amin,-C[2].h,C[10].l});
    amax=max({amax,-C[2].l,C[10].h});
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
       Ival base0=raycoef(x,side?9:3,side),base1=raycoef(x,i,side);
       prev=inter(prev,{ad(base0.l,-.09069),au(base0.h,.09069)});
       if(!empty(prev)&&Z.h>=D-.02300001){
          Bounds rad=inter(add(prev,get(prev).R),r);
          for(int it=0;it<4&&!empty(rad);it++)rad=inter(rad,add(add(prev,get(prev).dr),get(rad).dl));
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
       if(!empty(region)){
             last=region.l;
             if(side)right_region++;
          }
       auto target=raycoef(x,side?11:1,side);
       if(side==0 && Z.h>=D-.02300001 && !empty(region)){
          auto rnew=inter(r,{ad(base1.l,-.07069),au(base1.h,.07069)});
          if(!empty(rnew)){
              auto mn=inter(m,add(rnew,get(rnew).dr));
              auto cnew=inter(region,add(rnew,get(rnew).R));
              for(int it=0;it<4&&!empty(cnew);it++)
                 cnew=inter(cnew,inter(add(mn,get(cnew).dl),add(rnew,get(cnew).L)));
              if(!empty(cnew))conditional2=max(conditional2,radius(cnew,target)+.00068);
          }
       }
       if(!empty(region)){
         miss[side]=max(miss[side],au(au(target.h,-last),.00068));
         if(side==0&&Z.h>=D-.12001)outerlower=max(outerlower,au(au(target.h,-last),.00068));
       }
       if(side==0 && Z.h>=D-.12001){
           highphase=max(highphase,next.h);
           if(!empty(region))outerupper=max(outerupper,au(au(region.h,-target.l),.00068));
       }
       auto r0=raycoef(x,i,side),h=(target-r0)*.5;
       int u=up(r0.h),v=down(r0.l);
       Ival m0={mean_end(-u,down(target.l)-u).l,mean_end(-v,up(target.h)-v).h};
       Ival y=m0/h-1;
       int j0=13+11*k;
       Ival a=raycoef(x,j0,side)+y*arcvalue(x,j0+1);
       for(int l=2;l<=10;l++)a=widen(a,mag(arcvalue(x,j0+l)));
       rd[side]=max(rd[side],au(radius(del,a-r0),.0022));
       sd[side]=max(sd[side],au(radius(m,a),.0015));
    }
    for(int i=2;i<=10;i++)er[i]=max(er[i],radius(C[i],arcvalue(x,i))+.00068);
    for(int i=2;i<10;i++){
       Bounds L=inter(inter(get(C[i]).R,get(C[i+1]).L),sub(C[i+1],C[i]));
       int a=down(C[i+1].l),b=up(C[i+1].h);
       int la=down(L.l),lb=up(L.h);
       Bounds R={mean_end(a,la).l,mean_end(b,lb).h};
       auto width=half(L);
       auto shift=sub(R,width);
       auto t=ratd(315,10000);
       auto r=t*Ival(shift.l,shift.h),r1=t*Ival(width.l,width.h);
       auto A=add(M[i],{r.l,r.h});
       int k=13+i*11;
       auto m=arcvalue(x,k);
       double err=au(radius(A,m),radius({r1.l,r1.h},arcvalue(x,k+1)));
       for(int l=2;l<=10;l++)err=au(err,mag(arcvalue(x,k+l)));
       dv[i]=max(dv[i],au(radius(L,arcvalue(x,i+1)-arcvalue(x,i)),.00068));
       Bounds X={mean_end(-up(C[i].h),la).l,mean_end(-down(C[i].l),lb).h};
       auto rate=ratd(42,1000);
       double lo=ad(M[i].l,-mu(rate.h,X.h)), hi=au(M[i].h,mu(rate.h,R.h));
       auto dr=get(C[i]).dr,dl=get(C[i+1]).dl;
       lo=max(lo,((1-rate)*M[i].l+rate*(Ival(C[i].l)-dl.h+R.l)).l);
       hi=min(hi,((1-rate)*M[i].h+rate*(Ival(C[i+1].h)+dr.h-X.l)).h);
       um[i]=max(um[i],au(radius({lo,hi},m),.00071));
       eu[i]=max(eu[i],au(au(err,mu(.01050000001,max(R.h,au(L.h,-R.l)))),.00071));
    }
 }
 printf("accepted=%d right_regions=%.0f |a2|,a10 in [%.9f,%.9f]\n",accepted,right_region,left_amin,amax);
 printf("conditional %.8f conditional2 %.8f\n",conditional,conditional2);
 printf("highphase lower %.7f upper %.7f max %.7f\n",outerlower,outerupper,highphase);
 for(int j=0;j<2;j++)printf("outer side %d miss %.7f dr %.7f mean %.7f\n",j,miss[j],rd[j],sd[j]);
 printf("nearest cut <= %.8g\n",mcut);
 for(int i=2;i<=10;i++)printf("index %d cut %.7f profile %.7f U %.7f diff %.7f\n",i,er[i],eu[i],um[i],dv[i]);
 fflush(stdout);
 assert(accepted>0 && right_region==0 && left_amin>23.90 && amax<32.36);
 assert(mcut<3.34701);
 const double ec[]={.058,.15,.212,.29,.414},pc[]={.148,.212,.274,.363},uc[]={.235,.30,.375,.476},lc[]={.15,.13,.177,.24};
 const double best[]={.365,.258,.194,.139,1,.139,.194,.256,.359};
 for(int i=2;i<=10;i++){
    assert(er[i]<ec[abs(i-6)]-.000001);
    if(!clipped && i!=6)assert(er[i]<best[i-2]-.000001);
    if(i<10){
        int k=max(5-i,i-6);
        assert(um[i]<uc[k]-.000001 && eu[i]<pc[k]-.000001 && dv[i]<lc[k]-.000001);
        if(!clipped)assert(um[i]<.425999);
    }
 }
 if(!clipped){
    assert(conditional<.302999 && conditional2<.279999);
    assert(highphase<34.49999 && max(outerlower,outerupper)<.429999);
    assert(miss[0]<.459999 && max(rd[0],rd[1])<.122999 && max(sd[0],sd[1])<.330999);
 }
}
