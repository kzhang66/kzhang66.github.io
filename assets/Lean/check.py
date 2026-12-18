"""Build from source and report theorem types and axiom dependencies."""
from pathlib import Path
import hashlib, graphlib, json, os, subprocess, sys
root = Path(__file__).resolve().parent
src = root/'src'
out = root/'build'
data = json.loads((root/'modules.json').read_text())
entries = [line.split() for line in (root/'results.tsv').read_text().splitlines()]
args = set(sys.argv[1:] or ['3.1'])
if args - ({e[0] for e in entries} | {'all','inventory'}):
    raise SystemExit('Use a label from results.tsv, inventory or all')
selected = [e for e in entries if e[0] in args or 'all' in args]
wanted = set(data) if args & {'all','inventory'} else {e[1] for e in selected}
stack = list(wanted)
while stack:
    m = stack.pop()
    for parent in data[m]['imports']:
        if parent not in wanted:
            wanted.add(parent)
            stack.append(parent)
deps = {m:data[m]['imports'] for m in sorted(wanted)}
order = list(graphlib.TopologicalSorter(deps).static_order())
def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()
for m in order:
    if sha(src/(m+'.lean')) != data[m]['sha256']:
        raise SystemExit('Source hash mismatch in '+m)
print('Validated source hashes for',len(order),'modules',flush=True)
if 'inventory' in args:
    sys.exit(0)
out.mkdir(exist_ok=True)
env = os.environ.copy()
env['LEAN_PATH'] = os.pathsep.join([str(out)]+[str((root/p).resolve()) for p in env.get('LEAN_PATH','').split(os.pathsep) if p])
version = subprocess.check_output(['lean','--version'],env=env,text=True)
if 'version 4.19.0,' not in version:
    raise SystemExit('Expected Lean 4.19.0')
def run(*flags):
    subprocess.run(['lean','-j1','-t0','-s262144',*flags],env=env,cwd=src,check=True)
for i,m in enumerate(order,1):
    obj = out/(m+'.olean')
    stamp = out/(m+'.sha256')
    if obj.exists() and stamp.exists() and sha(obj)==stamp.read_text():
        continue
    print(i,len(order),m,flush=True)
    run('-o',str(obj),m+'.lean')
    stamp.write_text(sha(obj))
for label,m,decl in selected:
    name = 'Wits.Gaussian.'+decl
    check = out/'InspectResult.lean'
    check.write_text(f'import {m}\n#check {name}\n#print axioms {name}\n')
    print(label,flush=True)
    run(str(check))
