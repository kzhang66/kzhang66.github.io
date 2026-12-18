"""Reproduce the local inequalities. Usage: python3 run.py ../reference"""
from pathlib import Path
from subprocess import run
from tempfile import TemporaryDirectory
import sys

home=Path(__file__).resolve().parent
src=Path(sys.argv[1]).resolve() if len(sys.argv)>1 else home.parent/'reference'
for name in ('rule.txt','extarc.txt','lift13.txt'):
    if not (src/name).is_file():
        raise FileNotFoundError(f'Provide the directory containing {name} as the first argument')
def python(name,**kwargs):
    run([sys.executable,'-B',str(home/name),str(src)],check=True,**kwargs)
with TemporaryDirectory() as temp:
    tmp=Path(temp)
    python('geometry.py')
    with (tmp/'nodes.dat').open('w') as output:
        python('nodes.py',stdout=output)
    run(['g++','-std=c++20','-O3','-ffp-contract=off',str(home/'hessian.cpp'),'-o',str(tmp/'hessian')],check=True)
    with (tmp/'nodes.dat').open('r') as data:
        run([str(tmp/'hessian')],check=True,stdin=data)
    python('phase.py')
print('Local variation checks passed.')
