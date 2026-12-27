// Kaiqing Zhang. AI-assisted, based on our paper.
// Emit packed page words and wiring data. This utility makes no proof claim.
#include <algorithm>
#include <array>
#include <charconv>
#include <cstdint>
#include <cstring>
#include <cstdio>
#include <fstream>
#include <iomanip>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>
using std::vector;
using U=uint32_t;
using Q=uint64_t;
using B=uint8_t;

static void check(bool b) { if(!b) throw std::runtime_error("inconsistent row encoding"); }
static Q read(const B* p,int n){
    Q x=0;
    for(int i=n-1;i>=0;--i) x=(x<<8)|p[i];
    return x;
}
struct Bits {
    vector<Q> v;
    size_t size=0;
    void put(size_t i,Q x,unsigned w){
        check(w<=48 && x<(Q(1)<<w));
        unsigned t=i%64;
        v.resize(std::max(v.size(),i/64+2),0);
        v[i/64]|=x<<t;
        if(t+w>64)v[i/64+1]|=x>>(64-t);
    }
    void add(Q x,unsigned w){put(size,x,w);size+=w;}
    std::string hex() const {
        std::string s="0x";
        constexpr char digits[]="0123456789abcdef";
        s.reserve(3+16*v.size());
        for(size_t i=v.size();i;--i){
            Q x=v[i-1];
            for(int j=60;j>=0;j-=4){
                char c=digits[(x>>j)&15];
                if(c!='0'||s.size()>2)s+=c;
            }
        }
        if(s.size()==2)s+='0';
        return s;
    }
};
struct Node {
    Q cap=0;
    U pos=0,begin=0,page=0;
    uint16_t slot=0;
    B refs=0;
};
struct Plan {
    vector<B> raw;
    vector<Node> node;
    vector<U> ids,deps;
    static Q next(const char*& p,const char* end){
        while(p<end && *p==' ')++p;
        Q x=0;
        auto r=std::from_chars(p,end,x);
        check(r.ec==std::errc());
        p=r.ptr;
        return x;
    }
    Plan(const char* binary,const char* text){
        std::ifstream input(binary,std::ios::binary|std::ios::ate);
        std::streamoff n=input.tellg();
        check(n>=48 && n<=U(-1));
        raw.resize(n);
        input.seekg(0);
        check(bool(input.read(reinterpret_cast<char*>(raw.data()),n)));
        check(!std::memcmp(raw.data(),"WITSROW2",8));
        U count=read(raw.data()+36,4);
        check(count>0 && count<=(n-48)/16);
        node.resize(size_t(count)+1);
        ids.reserve(count);
        deps.reserve(size_t(count)*2);
        std::ifstream file(text);
        std::string line;
        while(std::getline(file,line)){
            const char* p=line.data();const char* end=p+line.size();
            Q u=next(p,end),pos=next(p,end),cap=next(p,end);
            check(u>0 && u<=count && pos>=48 && pos<=raw.size()-16 && !node[u].pos);
            const B* bytes=raw.data()+pos;
            check(pos+16+9*bytes[15]<=raw.size() && bytes[5]<=31 && cap<=read(bytes+7,8));
            ids.push_back(u);
            Node& t=node[u];
            t.pos=pos;t.cap=cap;t.begin=deps.size();
            bool first=true;
            while(p<end){
                Q j=next(p,end);
                if(first)check(j==read(bytes,4));
                if(j){
                    check(j<=count);
                    if(std::find(deps.begin()+t.begin,deps.end(),U(j))==deps.end())deps.push_back(j);
                }
                first=false;
            }
            check(!first && deps.size()-t.begin<64 && deps.size()<=U(-1));
            t.refs=deps.size()-t.begin;
        }
        check(file.eof() && !ids.empty());
        check(node[ids[0]].cap==read(raw.data()+40,8));
    }
    void encode(Bits& out,U uid,const vector<U>& slot,bool internal){
        auto& u=node[uid];
        const B* b=raw.data()+u.pos;
        int events=0;
        for(int j=0;j<b[15];j++)events+=read(b+17+j*9,8)<u.cap;
        out.add(b[4],7);out.add(b[5],5);out.add(u.cap,40);out.add(events,6);
        std::array<B,32> hist;
        U i=uid;
        for(int j=b[5];j>0;--j){
            check(i && i<node.size() && node[i].pos);
            const B* p=raw.data()+node[i].pos;
            check(p[4]==b[4] && p[5]==j);
            hist[j-1]=p[6];i=read(p,4);
        }
        check(i && i<node.size() && node[i].pos && !raw[node[i].pos+5]);
        for(int j=0;j<b[5];j++)out.add(hist[j],6);
        for(int j=0;j<b[15];j++){
            Q v=read(b+17+j*9,8);
            if(v<u.cap){out.add(b[16+j*9],6);out.add(v,40);}
        }
        out.add(internal?u.refs:0,6);
        if(internal)for(int j=0;j<u.refs;j++)out.add(slot[deps[u.begin+j]],16);
    }
    void run() {
        vector<U> slot(node.size(),U(-1)), counts;
        size_t n=(ids.size()+127)/128;
        std::cout<<n<<"\n";
        for(U idx=0;idx<n;++idx){
            size_t a=(n-1-idx)*128, e=std::min(a+128,ids.size());
            vector<U> list;
            for(size_t i=e;i>a;--i){
                U uid=ids[i-1];
                const Node& t=node[uid];
                for(int j=0;j<t.refs;j++){
                    U dep=deps[t.begin+j];
                    if(slot[dep]==U(-1)){
                        check(node[dep].pos && node[dep].page<idx);
                        slot[dep]=list.size();
                        list.push_back(dep);
                    }
                }
                check(slot[uid]==U(-1));slot[uid]=0;
            }
            U m=list.size();vector<U> parents;
            for(U i:list)parents.push_back(node[i].page);
            std::sort(parents.begin(),parents.end());
            parents.erase(std::unique(parents.begin(),parents.end()),parents.end());
            Bits ps,ls,out;
            for(U i:parents)ps.add(Q(i)*65536+counts[i],48);
            for(U i:list){
                auto& d=node[i];
                auto k=std::lower_bound(parents.begin(),parents.end(),d.page)-parents.begin();
                ls.add(Q(d.slot)*65536+k,32);
            }
            check(list.size()+e-a<65536);
            for(size_t i=e;i>a;--i){
                U uid=ids[i-1];
                node[uid].page=idx;
                node[uid].slot=slot[uid]=list.size();
                list.push_back(uid);
            }
            counts.push_back(list.size());
            out.size=24*list.size();
            for(size_t j=0;j<list.size();++j){
                out.put(j*24,out.size,24);
                encode(out,list[j],slot,j>=m);
            }
            for(U i:list)slot[i]=U(-1);
            std::cout<<m<<" "<<list.size()<<" "<<out.hex()<<" "<<ps.hex()<<" "<<ls.hex();
            for(U i:parents)std::cout<<" "<<i;
            std::cout<<'\n';
        }
        check(std::cout.good());
    }
};
int main(int argc,char** argv){
    if(argc!=3)return 2;
    std::ios::sync_with_stdio(false);
    try {Plan p(argv[1],argv[2]);p.run();}
    catch(const std::exception& e){std::cerr<<e.what()<<'\n';return 1;}
}
