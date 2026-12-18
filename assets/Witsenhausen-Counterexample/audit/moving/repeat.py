"""Check all 37 panels with signed Taylor coefficients and directed bounds. Verify exported
binary64 matrices by independent rational arithmetic. Run in a fresh tmpdir.
Adapted from C101 move/matrix_replay.py.
Usage: python3 repeat.py. Optionally set C100 to a full C100 archive.
"""
from concurrent.futures import ThreadPoolExecutor
from fractions import Fraction as F
from pathlib import Path
from tempfile import TemporaryDirectory
import os
import subprocess
import sys
from zipfile import ZipFile
if not __debug__ or sys.float_info.mant_dig!=53:
    raise RuntimeError('enabled assertions and binary64 required')

archive=Path(os.getenv('C100', str(Path(__file__).resolve().with_name('inputs.zip'))))
cases=[('twelve','moving.cpp',32,125,[]),('thirteen','moving13.cpp',4,140,[]),
       ('local','moving13.cpp',1,140,['-DNARROW'])]

from directed import make as strengthen, data as source_data

def rat(s):
    return F.from_float(float(s))

def ratios(output,b):
    output="\n".join(output.splitlines()[b+(12 if b==8 else 13):])
    lines=[[rat(x) for x in r.split()] for r in output.splitlines()]
    q2,theta,_,_,endpoint,_=lines.pop()
    assert len(lines)==b and all(len(r)==1+3*b for r in lines)
    assert q2+F('1e-6')<F('2.64')**2
    assert endpoint+F('1e-7')<F('.020')
    w=[r[0] for r in lines]
    assert min(w)>=F('.25') and max(w)<=4
    z=[]
    for i in range(b):
        s=0
        for j in range(b):
            U,R,L=lines[i][1+3*j:4+3*j]
            V,S,M=lines[j][1+3*i:4+3*i]
            assert min(R,S,L,M)>=0
            c=(U+V)/2
            if i!=j: c=-abs(c)
            # L should be symmetric up to binary64 evaluation order.
            assert abs(L-M)<F('1e-12')
            c-=(R+S)/2+max(L,M)/F('.032')+F('1e-8')
            if i!=j: assert c<=0
            s+=c*w[j]
        z.append(s/w[i])
    inside=min(z[1:-1])
    outside=min(z[0],z[-1])
    assert inside>F('.0232') and outside>F('.072')
    return theta,inside,outside,endpoint,q2

def run(src,tmp,case):
    name,filename,panels,h,extra=case
    target=tmp/name
    cpp=tmp/(name+'.cpp')
    source_data(tmp,case,src)
    emitted=strengthen(src.read('phase/'+filename).decode('ascii'))
    checked=Path(__file__).resolve().with_name('kernel12.cpp' if panels==32 else 'kernel13.cpp')
    if checked.exists():
        assert emitted==checked.read_text()
    cpp.write_text(emitted)
    subprocess.run(['g++','-std=c++17','-O3','-march=native','-ffp-contract=off','-frounding-math','-fno-fast-math','-ftrapping-math',
                    *extra,str(cpp),'-o',str(target)],check=True)
    def panel(k):
        out=subprocess.check_output([str(target),str(k),str(panels),str(h)],
                                    cwd=tmp/'phase',text=True)
        logs=Path(__file__).resolve().parent/"records"
        logs.mkdir(exist_ok=True)
        (logs/(name+"_"+str(k)+".txt")).write_text(out)
        print(name,k,flush=True)
        return ratios(out,8 if panels==32 else 11)
    with ThreadPoolExecutor(int(os.getenv('PHASE_JOBS','2'))) as pool:
        data=list(pool.map(panel,range(panels)))
    def lower(z): return (z*10**9//1)/10**9
    def upper(z): return -lower(-z)
    print(name,panels,'panels, rational row lower bounds',
          lower(min(p[1] for p in data)),lower(min(p[2] for p in data)),
          'endpoint upper',upper(max(p[3] for p in data)),
          'squared norm upper',upper(max(p[4] for p in data)),flush=True)

def main():
    with ZipFile(archive) as src,TemporaryDirectory() as tmp:
        root=Path(tmp)
        for key in ['phase/arc.txt','phase/lift12.txt','phase/lift13.txt',
                    'phase/rule.txt','extrapolate/wide13.txt','ext/extarc.txt']:
            src.extract(key,root)
        for case in cases:
            run(src,root,case)
    print('all strengthened panel checks passed')
if __name__=='__main__':main()
