#include "replay/guard.hpp"
int main(){
    using rig::grid;
    using rig::frac;
    using rig::I;
    rig::constants();
    for(int l=35;l<=104;l++){
        if(l>56 && l%2)continue;
        for(int j=1;j<=40;j++){
            I t=frac(j,40);
            double ll=ee(-(1.9+.13*(l*.1-4))*.025*j);
            CHECK(ll>rig::expo(-grid(2740)*t).h && ll<1 && ll>1./16);
        }
    }
    for(int j=-400;j<=44;j++)CHECK(ee(.025*j)>0 && ee(.025*j)<3.01);
    for(int j=-38;j<=8;j++)CHECK(ee(.35*j)>0 && ee(.35*j)<17.);
    I u=grid(10400)*grid(3010)*rig::expo(-grid(3500)*grid(5800));
    CHECK((u*(2+1/grid(3500))+16*rig::sq(u)*40).h<grid(10).l);
    CHECK(((grid(450)+grid(10))*rig::phi(5)/5).h<frac(1,1000000).l);
    I w=rig::root(2/grid(765));
    CHECK((w*grid(971)).h<frac(314159,200000).l);
    CHECK((w*grid(1940)).h<frac(314159,100000).l);
    CHECK((grid(3300)*rig::sq(1+(grid(4200)+grid(460))/grid(610))/grid(4200)*
           rig::expo(-grid(4200)*grid(2950))).h<grid(1).l);
    CHECK((2*grid(3300)*rig::expo(-grid(4200)*grid(2950))).h<frac(4,100000).l);
    I v=rig::root(grid(240)/grid(73));
    CHECK((grid(4200)*v/(grid(4200)-v)).h<grid(3300).l);
    for(int j=0;j<3;j++){
        I d=grid(j==0?1900:j==1?2700:3650);
        I b=grid(j==0?125:j==1?175:250);
        CHECK((grid(93)*(d/(1-rig::expo(-grid(800)*d))-frac(5,4))).h<b.l);
    }
    // Strict signs for the weighted center test in C99.
    auto kernel=[](I x){return rig::expo(-x*(20+x)/50);};
    I lead=0,loss=0;
    for(int j=0;j<230;j++)lead=lead+frac(j,100)*kernel(frac(j+1,100));
    for(int j=230;j<542;j++)loss=loss+frac(542-j,100)*kernel(frac(j,100));
    I center=(grid(64)*lead-grid(80)*loss)/100;
    CHECK(center.l>frac(15,10000).h);
    cout<<setprecision(13)<<"center margin lb "<<center.l<<endl;
}
