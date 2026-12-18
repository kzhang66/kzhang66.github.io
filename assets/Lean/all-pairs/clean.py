"""Fresh Lean build. Run inside the extracted release with lake env python3 clean.py."""
import sys,os,json,hashlib,subprocess,graphlib,concurrent.futures as cf,time,heapq,re
from pathlib import Path
from datetime import datetime,timezone
root=Path(__file__).resolve().parent
src=root/'src'
out=root/os.getenv('WITS_OUT','clean-build')
d=json.loads((root/'modules.json').read_text())
entries=[l.split() for l in (root/'results.tsv').read_text().splitlines()]
jobs=int(os.getenv('WITS_JOBS','4'))
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def log(*args):print(datetime.now(timezone.utc).isoformat(timespec='seconds'),*args,flush=True)
version=subprocess.check_output(['lean','--version'],text=True).strip()
if 'version 4.19.0,' not in version:sys.exit(version)
log(version,'jobs',jobs)
for f in ['modules.json','results.tsv',Path(__file__).name]:log(f,sha(root/f))
if set(p.stem for p in src.glob('*.lean'))!=set(d):sys.exit('module set mismatch')
for m,x in d.items():
 if sha(src/(m+'.lean'))!=x['sha256']:sys.exit('source changed '+m)
log('inventory OK',len(d))
if sys.argv[1:]==['inventory']:sys.exit()
args=set(sys.argv[1:] or ['all'])
if args-({'all'}|{l for l,_,_ in entries}):sys.exit('unknown labels')
out.mkdir(exist_ok=False)
env=os.environ.copy()
paths=[(root/p).resolve() for p in env.get('LEAN_PATH','').split(os.pathsep) if p]
for p in paths:
 if p.is_dir() and any(q.stem in d for q in p.glob('*.olean')):sys.exit('project object on dependency path')
env['LEAN_PATH']=os.pathsep.join(map(str,[out]+paths))
log('NEW EMPTY OUTPUT',out.name)
def build(m):
 f=out/(m+'.olean')
 r=subprocess.run(['lean','-j1','-t0','-s262144','-o',str(f),m+'.lean'],env=env,cwd=src,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
 if r.returncode or not f.exists() or 'declaration uses \'sorry\'' in r.stdout:
  log('FAIL',m,r.returncode,r.stdout);raise RuntimeError(m)
 return sha(f)
def check(rows):
 code=''.join('import '+m+'\n' for m in sorted({m for _,m,_ in rows}))+'set_option autoImplicit false\n'
 names=['Wits.Gaussian.'+a for _,_,a in rows]
 for n in names:code+='#check '+n+'\n#print axioms '+n+'\n'
 f=out/'InspectResult.lean';f.write_text(code)
 r=subprocess.run(['lean','-j1','-t0','-s262144',str(f)],cwd=src,env=env,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
 log('TYPES AND AXIOMS',r.stdout)
 if r.returncode:raise RuntimeError('type check')
 for n in names:
  hit=re.search("'"+re.escape(n)+r"' depends on axioms: \[([^\]]*)\]",r.stdout)
  if hit:
   unexpected=set(re.split(r',\s*',hit[1].strip()))-{'propext','Classical.choice','Quot.sound'}
   if unexpected:raise RuntimeError(str(unexpected))
  elif "'"+n+"' does not depend on any axioms" not in r.stdout:raise RuntimeError('missing audit '+n)
 log('AUDIT PASS',len(names))
done=set()
with cf.ThreadPoolExecutor(jobs) as pool:
 for group in ['2345','receiver','6.1-coarse','6.1-conditional','remaining']:
  rows=[row for row in entries if (row[0] in args or 'all' in args) and (row[0]==group or group=='2345' and row[0][0] in group)]
  if not rows and not (group=='remaining' and 'all' in args):continue
  need=set(d) if not rows else {m for _,m,_ in rows}
  stack=list(need)
  while stack:
   for parent in d[stack.pop()]['imports']:
    if parent not in need:need.add(parent);stack.append(parent)
  need-=done
  deps={m:set(d[m]['imports'])-done for m in sorted(need)}
  g=graphlib.TopologicalSorter(deps);g.prepare()
  depth={m:0 for m in deps}
  for m in reversed(list(graphlib.TopologicalSorter(deps).static_order())):
   for b in deps[m]:depth[b]=max(depth[b],depth[m]+1)
  log('STAGE',group,len(need))
  queue=[];running={}
  while g.is_active():
   for m in g.get_ready():heapq.heappush(queue,(-depth[m],m))
   while queue and len(running)<jobs:
    m=heapq.heappop(queue)[1];running[pool.submit(build,m)]=m
   for fut in cf.wait(running,return_when=cf.FIRST_COMPLETED).done:
    m=running.pop(fut);h=fut.result();g.done(m);done.add(m);log('OK',len(done),m,h)
  if rows:check(rows)
  log('PASS',group,len(done))
