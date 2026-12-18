"""Recompute the initial lower bound in Appendix E.6. Use Python 3.10+ and GCC on x86-64 Linux."""
from pathlib import Path
from subprocess import run
from fractions import Fraction
import sys

root=Path(__file__).resolve().parent
build=root/'build'
build.mkdir(exist_ok=True)
if not __debug__:
    raise RuntimeError("Enable Python assertions")
def execute(cmd,**opts):
    return run(cmd,cwd=root,check=True,text=True,**opts)
flags=['g++','-std=c++17','-O3','-fno-fast-math','-ffp-contract=off','-D_GLIBCXX_ASSERTIONS']
for prog in ('scalar_check','path'):
    execute(flags+[prog+'.cpp','-o',build/prog])
execute([build/'scalar_check',root/'gridrisk.txt'])
execute([sys.executable,root/'tables.py'])
with (build/'grid.in').open() as f:
    result=execute([build/'path'],stdin=f,capture_output=True).stdout
print(result.strip())
assert result.strip()=='floor 16579826864 units 1/100000000000'
cost=Fraction(int(result.split()[1]),10**11)-Fraction(1,37500)
assert cost==Fraction(49731480592,300000000000)
print('Lower bound',cost,'>',Fraction('0.16577160197'))
assert cost>Fraction('0.16577160197')
