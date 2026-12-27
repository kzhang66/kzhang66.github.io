"""Kaiqing Zhang · AI-assisted. Reproduce strict lower bounds at σ = 5."""
import argparse, hashlib, os, subprocess, sys, tarfile
from pathlib import Path

HERE = Path(__file__).resolve().parent
PARTS = HERE/'parts'

def run(*cmd):
    subprocess.run([sys.executable,'-B',*cmd],check=True)

def verify():
    for line in (HERE/'SHA256SUMS').read_text().splitlines():
        h,name=line.split(maxsplit=1)
        if hashlib.sha256((HERE/name).read_bytes()).hexdigest()!=h:
            raise ValueError('Source checksum mismatch for '+name)

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('target',choices=['inventory','k1','upper','all'])
    parser.add_argument('--classical',type=Path,help='parent of both extracted v14 source trees')
    parser.add_argument('--work',type=Path,help='fresh build directory outside this tree')
    parser.add_argument('-j',type=int,default=1)
    a=parser.parse_args()
    if a.target in ('upper','all') and not a.classical:
        parser.error('Set --classical for k = 0.3, 0.4 and 0.5')
    if a.j<1 or (a.target!='inventory' and not a.work):
        parser.error('Provide --work and use a positive job count')
    verify()
    run(HERE/'bridge/rebuild.py')
    if a.target=='inventory':
        print('Inventory checked. Lean was not run.')
        return
    run(PARTS/'fetch.py','--offline','--only',a.target)
    work=a.work.resolve()
    if work==HERE or HERE in work.parents:
        parser.error('Use a separate build directory')
    work.mkdir(parents=True,exist_ok=False)
    if a.target in ('k1','all'):
        with tarfile.open(PARTS/'wits-k01-lean419.tar.gz','r:gz') as t:
            for m in t:
                p=(work/m.name).resolve()
                if work not in p.parents or not (m.isfile() or m.isdir()):
                    raise ValueError('Invalid archive member')
                t.extract(m,work)
        src=work/'wits-k01-lean419'
        if (src/'src/C3ProfResult.lean').read_bytes()!=(HERE/'C3ProfResult.lean').read_bytes():
            raise ValueError('Endpoint mismatch')
        run(src/'rebuild.py',work/'k1-build','-j',str(a.j))
    if a.target in ('upper','all'):
        run(HERE/'rows/rebuild.py','sources','all','--cert',PARTS,'--out',work/'rows')
        run(HERE/'bridge/rebuild.py','--classical',a.classical.resolve(),'--rows',work/'rows',
            '--build',work/'upper-build','-j',str(a.j))

if __name__=='__main__':
    os.umask(0o077)
    main()
