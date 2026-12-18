"""Check marked paths, the central switch, first exterior switch, and entry."""
import hashlib
import os
from pathlib import Path
import shutil
import subprocess
import sys
from tempfile import TemporaryDirectory

D = Path(__file__).resolve().parent
if not __debug__:
    raise RuntimeError("Python assertions must be enabled")
os.environ.update(OMP_NUM_THREADS="2", OPENBLAS_NUM_THREADS="1")

def run():
    grid = Path(sys.argv[1]) if len(sys.argv)>1 else D/'grid.in'
    assert hashlib.sha256(grid.read_bytes()).hexdigest() == '719a26e69d88aecad9a114001e180700a1b27df731022cc35f02ab029e2c58c6'
    with TemporaryDirectory() as tmp:
        w = Path(tmp)
        (w/'build').mkdir()
        def command(args,**kwargs):
            subprocess.run([str(a) for a in args],cwd=w,check=True,**kwargs)
        def compile_and_test(name,**kwargs):
            print('Checking',name,flush=True)
            exe=w/name
            command(['g++','-O3','-std=c++17','-ffp-contract=off','-fopenmp',D/(name+'.cpp'),'-o',exe])
            command([exe],**kwargs)
        with grid.open('rb') as f,(w/'build'/'price').open('wb') as out:
            compile_and_test('marked',stdin=f,stdout=out)
        shutil.copy(D/'check.py',w)
        command([sys.executable,w/'check.py'])
        command([sys.executable,D/'short.py'])
        for name in ('cells','outer','start','enter','hard'):
            compile_and_test(name)
            if name=='enter':
                records=(w/'hard.tsv').read_bytes()
                print('Residual cells',len(records.splitlines()),hashlib.sha256(records).hexdigest(),flush=True)

if __name__=='__main__':
    run()
