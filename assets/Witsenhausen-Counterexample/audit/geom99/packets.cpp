// Independent check of the packet radius bounds. Every interval is outward rounded.
#include "interval.hpp"
I weights[5000];
I loss(I d,I mass,I width,I rear){
    I W=2*width,s=0;
    for(int j=0;j<5000;j++){
        I z=frac(j,500),r=frac(j+1,500);
        I L=imin(2*r+6,(imax(d,r+1)+W)*mass*expo((sq(r+W)-sqpos(d-r))/2));
        I q;
        if(j<500) {
            I N=(d+W)*mass*expo((sq(r+W)-sq(d+z))/2);
            I c=(1-sq(z))/2;
            q=(2*r+2*c*W)*(L+N)+c*(sq(L)+sq(N));
        } else {
            I g=d-rear-sq(width)/(d-W)-r;
            I c=imin((sq(z)-1)*g,(sq(r)-1)*g)/2-r;
            q=ipos(-c)*L;
        }
        s=s+weights[j]*q;
    }
    return s+frac(2,1000000);
}
void pass(int w,int target,bool central){
    I W=grid(w),v=grid(4150),b=1;
    I ray[2]={0,0};
    for(int i=0;i<2;i++){
        I running=1;
        for(int j=0;j<100;j++){
            I l=(i?j:-j-1)*W/100,r=(i?j+1:-j)*W/100;
            I f=central?loss(grid(5990)-r,grid(2600),W,W+r):
                 loss(imax(grid(4200),grid(4600)-r),grid(405),W,W+r);
            I a=loss(grid(5990)+l,central?grid(2600):I(30),W,W-l);
            running=imin(running,imax(grid(203),1-2*sq(W)-f-a));
            ray[i]=ray[i]+running;
            b=imin(b,running);
        }
    }
    I radius=grid(40)*v/(grid(40)+imin(ray[0],ray[1])/100);
    cout<<(central?"central  ":"adjacent ")<<w<<" radius ub "<<radius.h<<" curvature lb "<<b.l<<endl;
    CHECK(radius.h<grid(target).l);
    if(w==175){
        CHECK(b.l>frac(central?9386:9294,10000).h);
        CHECK((grid(40)/(grid(40)+b)).h<grid(42).l);
    }
}
I mass(int a,int b){
    I s=0;
    for(int i=a;i<b;i++)s=s+range(phi(frac(i+1,5000)),phi(frac(i,5000)));
    return s/5000;
}
int main(){
    constants();
    cout<<setprecision(13);
    I adjacent=mass(8900,13550),central=mass(1500,6500),ratio=(I(.5)-mass(0,6150))/mass(1500,6150);
    CHECK(adjacent.l>grid(34).h && central.l>grid(285).h && ratio.h<grid(405).l);
    CHECK(((1-central)/central).h<grid(2600).l);
    cout<<"adjacent mass lb "<<adjacent.l<<" central mass lb "<<central.l<<" outer ratio ub "<<ratio.h<<endl;
    for(int j=0;j<5000;j++)weights[j]=phi(frac(j,500))/500;
    int w[]={520,460,330,220,180,175,200,180,175},target[]={445,311,208,178,172,171,173,171,170};
    for(int j=0;j<9;j++)pass(w[j],target[j],j>=6);
}
