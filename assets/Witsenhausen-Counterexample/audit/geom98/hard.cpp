// The input is generated afresh by enter.cpp, only for unresolved cells.
#include "guard.hpp"
int main(){
    makeQ();rig::cdf();rig::price();rig::binary();rig::saved();
    ifstream in("hard.tsv");
    int r,t,g,k;
    int n=0;
    double best=1;
    CHECK(in.good());
    while(in>>r){
        CHECK(bool(in>>t>>g>>k));
        double a=r/2000.,d=t/40.,jump=g/20000.;
        CHECK(int(floor((jump+1.e-9)*10))==g/2000);
        CHECK(int(floor((a-6+1.e-9)*4))==(r-12000)/500);
        CHECK(int(floor((d+1.e-9)*40))==t);
        CHECK(int(round((a+.125)*2000))==r+250);
        double x=rig::gain(a,d,jump,k,.125);
        if(x<=.0005)cerr<<"failed "<<r<<" "<<t<<" "<<g<<" "<<k<<" "<<x<<endl;
        CHECK(x>.0005);
        best=min(best,x);++n;
    }
    CHECK(n>0&&in.eof());
    cout<<setprecision(14)<<"relative gain, "<<n<<" cells, minimum "<<best<<endl;
}
