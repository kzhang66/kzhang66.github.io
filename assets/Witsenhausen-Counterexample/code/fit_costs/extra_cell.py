"""Move one interval to the first omitted polynomial branch without changing precision or budget."""
from layers import *
def construct(dst):
    sys.path.insert(0,str(ROOT.parent/'solver'))
    from collocation import table,fixed
    dst.mkdir(parents=True,exist_ok=True)
    for j in [2,4]:
        q=json.loads((ROOT/'fits'/fitname(j)).read_text())
        a,_,n=table(j/10,q,360,8,'adaptive',j<=3)
        assert (q["cuts"][len(n)]>37) and (q["cuts"][len(n)-1]<37)
        counts=n.tolist()+[1]
        counts[int(n.argmax())]-=1
        b,_,_=fixed(j/10,q,counts,8,'adaptive',j<=3)
        assert sum(counts)==360 and len(b['slopes'])==360 and len(b['breakpoints'])==359
        print(j,n,counts,'first omitted',q['cuts'][len(n)])
        (dst/f"{j}.json").write_text(json.dumps(b,separators=(',',':'))+'\n')
def verifyextra(j):
    original=cert.file
    def changed(name):
        if name.startswith('affine/'):return {'controller':original('improved/'+str(j)+'.json')}
        return original(name)
    cert.file=changed
    try:return verify(j,'S',360)
    finally:cert.file=original
if __name__=='__main__':
    if sys.argv[1]=='generate':construct(Path(sys.argv[2]))
    else:
        j=int(sys.argv[1]);print(j,'extra',*verifyextra(j))
