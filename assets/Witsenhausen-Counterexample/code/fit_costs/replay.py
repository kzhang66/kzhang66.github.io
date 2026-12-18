"""Replay from archived inputs, or check their regeneration from the scalar seeds."""
import argparse, hashlib, json, os, subprocess, sys, tempfile
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
from decimal import Decimal
if not __debug__:raise RuntimeError('Use Python without -O.')
base=Path(__file__).resolve().parent
os.chdir(base)
if not (sys.version_info >= (3,10) and sys.float_info.mant_dig==53 and sys.float_info.radix==2):
    raise RuntimeError('Python 3.10+ and IEEE binary64 are required.')
def run(*args):
    return subprocess.check_output([sys.executable,'-B',*map(str,args)],text=True,cwd=base)
def manifest():
    for row in Path('SHA256SUMS').read_text().splitlines():
        digest,name=row.split('  ',1)
        assert hashlib.sha256(Path(name).read_bytes()).hexdigest()==digest,name
    print('File digests match.')
def check_legacy():
    for j in range(1,6):
        for x,y in [('submitted',f'adaptive-{j}.txt'),('other',f'{j}.log')]:
            assert Path(f'log/{x}-{j}.txt').read_text().splitlines()[-1]==Path(f'inputs/archived/{y}').read_text().splitlines()[-1]
    print('All ten old intervals match the v9 endpoints.')
def compare_csv(folder):
    dst=folder/'bounds.csv'
    print(run('analyze.py',dst))
    assert dst.read_text()==Path('bounds.csv').read_text()
    print(run('classical.py'))
def joblist():
    for j in range(1,6):
        for c in (1,0):yield (f'fit-{j}-{c}',('cert.py',j,c))
        for s,ns in [('P',[90,180,360,720]),('U',[360]),('S',[360])]:
            for n in ns:yield (f'{s}-{j}-{n}',('layers.py',j,s,n))
        for x in ('submitted','other'):yield (f'{x}-{j}',('oldcheck.py',x,j))
        if j in (2,4):yield (f'extra-{j}',('extra_cell.py',j))
def single(job):
    name,args=job
    out=run(*args)
    assert out.splitlines()[-1]==Path(f'log/{name}.txt').read_text().splitlines()[-1],(name,out)
    print(name,'verified',flush=True)
def read(p):return json.loads(p.read_text(),parse_float=Decimal,parse_int=Decimal)
def rebuild(folder):
    sys.path.insert(0,str(base/'solver'))
    from generate import generate
    out=folder/'from_seeds';out.mkdir()
    entries=0
    for j in range(1,6):
        for cen in [True,False]:
            name=generate((j,cen,out))['name']
            if read(out/(name+'.fit.json'))!=read(base/'inputs'/'fits'/(name+'.fit.json')):
                raise ValueError(f'Different floating-point fit for {name}. Use archived inputs for the certified comparisons.')
            policy=read(out/(name+'.json'))
            if cen==(j<=3):
                expected=read(base/f'inputs/affine/k0.{j}0_s5.json')['controller']
                entries+=sum(len(policy[field]) for field in ['breakpoints','intercepts','slopes'])
            else:expected=read(base/f'inputs/affine/{j}.json')
            assert policy==expected,name
    assert entries==5395
    for kind,cmd in [('raw','layers.py'),('improved','extra_cell.py')]:
        d=folder/kind
        run(cmd,'generate',d)
        for p in (base/'inputs'/kind).glob('*.json'):
            assert read(p)==read(d/p.name),p
    print('Ten fits, ten rounded tables, 5395 selected numerical entries, twenty raw and two reallocated tables all match.')
def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--full',action='store_true',help='run the 52 archived cost checks')
    p.add_argument('--jobs',type=int,default=1,help='parallel processes for certified checks')
    p.add_argument('--regenerate',action='store_true',help='also run numerical fits and compare to archived inputs, requires NumPy and SciPy')
    p.add_argument('--only',help='recompute an individual cost check, e.g. fit-2-1')
    a=p.parse_args()
    manifest();check_legacy()
    from affine_grid import self_test
    self_test()
    with tempfile.TemporaryDirectory() as d:
        d=Path(d)
        compare_csv(d)
        if a.regenerate:rebuild(d)
        if a.full or a.only:
            jobs=[q for q in joblist() if not a.only or q[0]==a.only]
            if not jobs:p.error('Unknown job name. See the log directory.')
            with ThreadPoolExecutor(max_workers=a.jobs) as pool:
                list(pool.map(single,jobs))
            print(len(jobs),'cost checks passed')
    print('OK')
if __name__=='__main__':main()
