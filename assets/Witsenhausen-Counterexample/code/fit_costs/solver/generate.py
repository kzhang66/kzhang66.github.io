"""Generate the five numerical tables and two alternatives from scalar seeds only."""
import argparse
import json
from concurrent.futures import ProcessPoolExecutor
from pathlib import Path
import time, platform
from collocation import fit,table
import numpy, scipy

# Row = (initial spacing, curvature, fixed truncation, positive branches).
CENTERED = {1:(7.17,.27,57,7),2:(6.3,.24,55,7),3:(5.65,.18,49.,7),
            4:(5.25,.15,49,8),5:(4.9,.10,46.,8)}
SHIFTED = {1:(7.17,.27,60,7),2:(6.3,.24,53,7),3:(5.65,.18,52.,7),
           4:(5.25,.15,52,8),5:(4.9,.10,48.,8)}
MAIN = [(j, j<=3) for j in range(1,6)]
ALT = [(4,True),(5,True)]

def generate(job):
    j,centered,out=job
    k=j/10
    s,u,e,B=(CENTERED if centered else SHIFTED)[j]
    D,L,H=(16,28,15) if centered else (17,30,16)
    name=f'k{k:.2f}_s5_'+('centered' if centered else 'shifted')
    tic=time.perf_counter()
    fitted,stats=fit(k=k,sigma=5.,B=B,D=D,L=L,H=H,end=e,
                     start=s,curvature=u,centered=centered)
    signal,loss,counts=table(k,fitted,N=360,precision=8,mode='adaptive',centered=centered)
    toc=time.perf_counter()
    stats.update(name=name,seconds_total=toc-tic,settings=dict(k=k,sigma=5,B=B,D=D,L=L,H=H,
                 end=e,start=s,curvature=u,centered=centered),
                 counts=counts.tolist(), projection_proxy=float(loss))
    assert len(signal['slopes']) == len(signal['intercepts']) == 360
    assert len(signal['breakpoints']) == 359
    for ext,d in [('json',signal),('fit.json',fitted),('stats.json',stats)]:
        (out/(name+'.'+ext)).write_text(json.dumps(d,allow_nan=False, separators=(',',':'))+'\n')
    print(name,stats,flush=True)
    return stats

def run():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--out',type=Path,default=Path('generated'))
    p.add_argument('--jobs',type=int,choices=[1,2],default=2)
    p.add_argument('--main-only',action='store_true')
    args=p.parse_args()
    if not __debug__: raise ValueError('Assertions must be enabled')
    args.out.mkdir(exist_ok=False,parents=True)
    jobs=MAIN+([] if args.main_only else ALT)
    times=dict(python=platform.python_version(),numpy=numpy.__version__,scipy=scipy.__version__,
               system=platform.system()+" "+platform.machine(),workers=args.jobs)
    start=time.perf_counter()
    with ProcessPoolExecutor(max_workers=args.jobs) as pool:
        completed=list(pool.map(generate,[(i,c,args.out) for i,c in MAIN]))
        times['five_wall_seconds']=time.perf_counter()-start
        if not args.main_only:
            completed+=list(pool.map(generate,[(i,c,args.out) for i,c in ALT]))
    times['all_wall_seconds']=time.perf_counter()-start
    times['runs']=[s['name'] for s in completed]
    (args.out/'finished.json').write_text(json.dumps(times,indent=2)+'\n')
    print(times,flush=True)

if __name__=='__main__': run()
