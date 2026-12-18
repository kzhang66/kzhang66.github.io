"""Run from the extracted Witsenhausen-v14 root after clean.py builds label 3.1."""
import hashlib, os, re, subprocess, sys
from pathlib import Path
base=Path(__file__).resolve().parent
root=Path.cwd()
out=root/os.environ.get('WITS_OUT','clean-build')
if not (out/'V14Theorem31.olean').is_file():
    sys.exit('First run lake env python3 clean.py 3.1 from the extracted project as described in README.md.')
env=dict(os.environ)
env['LEAN_PATH']=os.pathsep.join([str(out)]+[str((root/p).resolve()) for p in env.get('LEAN_PATH','').split(os.pathsep) if p])
ver=subprocess.check_output(['lean','--version'],text=True)
if 'version 4.19.0,' not in ver:sys.exit(ver)
print(ver.strip(),flush=True)
src=base/'V14AllOptimalPairs.lean'
print(src.name,hashlib.sha256(src.read_bytes()).hexdigest(),flush=True)
result=subprocess.run(['lean','-j1','-t0','-s262144','-o',str(out/'V14AllOptimalPairs.olean'),src.name],cwd=base,env=env,text=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
print(result.stdout,end='')
if result.returncode:sys.exit(result.returncode)
for name in ['prefix_identity','pair_identity','characterization','all_parameters']:
    key="'Wits.Gaussian.V14.AllPairs."+name+"' depends on axioms: "
    hit=re.search(re.escape(key)+r'\[([^\]]*)\]',result.stdout)
    if not hit or set(re.split(r',\s*',hit[1]))-{'propext','Classical.choice','Quot.sound'}:
        sys.exit('Unexpected or missing axiom report for '+name)
print('PASS 4 declarations')
