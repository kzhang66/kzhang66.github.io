"""Run python3 replay.py [PATH_TO_REFTRACE] [--quick].
Without a directory, use inputs.zip in this folder. --quick skips long C++ panel loops.
"""
import os
import subprocess as sp
import sys
from pathlib import Path
from tempfile import TemporaryDirectory
from zipfile import ZipFile

if not __debug__:
    raise RuntimeError('Run without -O')
dest=Path(__file__).resolve().parent
env=dict(os.environ,OPENBLAS_NUM_THREADS='1',OMP_NUM_THREADS='1',PYTHONDONTWRITEBYTECODE='1')
def run(where,*args):
    sp.run(list(args),cwd=where,env=env,check=True)
def main(base,tmp):
    py=sys.executable
    run(dest,py,'centers.py',base)
    run(dest,py,'transfer.py')
    if '--quick' in sys.argv:return
    run(base/'p99/path',py,'verify.py')
    run(base/'p100/ext',py,'verify.py')
    ext=base/'p100/extrapolate'
    run(ext,py,'bounds.py')
    for stem in ['extrapolate','wide']:
        exe=tmp/stem
        run(ext,'g++','-O3','-std=gnu++17','-ffp-contract=off',stem+'.cpp','-o',exe)
        if stem=='wide':run(ext,exe,'-1')
        run(ext,exe)
if __name__=='__main__':
    path=[a for a in sys.argv[1:] if a!='--quick']
    with TemporaryDirectory() as td:
        tmp=Path(td)
        if path:
            base=Path(path[0]).resolve()
        else:
            base=tmp/'input'
            with ZipFile(dest/'inputs.zip') as z:
                z.extractall(base)
        main(base,tmp)
