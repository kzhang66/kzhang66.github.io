"""Kaiqing Zhang · AI-assisted · based on our paper.
Offline source inventory and clean Lean build for the three higher coefficients.
"""
import argparse,concurrent.futures as futures,graphlib,hashlib,json,os,re,subprocess
from pathlib import Path
BASE=Path(__file__).resolve().parent
VERSION='4.19.0'
COMMIT='6caaee842e94'
CLASSIC=('DensityLimits','JointCost','SharedObservation','SmallLoss','W61Final')
KEYS=[f'k{k}g{g}p{p}' for k in (3,4,5) for g in (0,1) for p in ('0','14','12','-14')]
PUBLIC='Witsenhausen-v14-24-decimals'
EXTERNAL={'Mathlib','Lean','Std','Init','Qq','Aesop','Plausible','LeanSearchClient','Batteries'}
FORBIDDEN=re.compile(rb'\b(sorry|admit|axiom|native_decide|sorryAx|unsafe|extern|trustCompiler|ofReduceBool)\b')
def require(cond,msg):
    if not cond:raise ValueError(msg)

def tag(key):return 'C3Row'+key.upper().replace('-','M')

def digest(p):
    h=hashlib.sha256()
    with p.open('rb') as f:
        for b in iter(lambda:f.read(2**20),b''):h.update(b)
    return h.hexdigest()

def checked(p):
    require(p.is_file() and not p.is_symlink(),'Expected regular source '+str(p))
    return p

def imports(p):
    # Generated row files can have very large lines after the import block.
    names=[]
    with p.open('rb') as f:
        for line in f:
            if line.lstrip().startswith(b'import '):
                tokens=line.split(b'--',1)[0].decode().split()[1:]
                require(len(tokens)==1 and re.fullmatch(r'[\w.]+',tokens[0]),'Malformed import '+str(p))
                names.append(tokens[0])
            elif names and line.strip() and not line.lstrip().startswith(b'--'):break
    return names

def static():
    manifest=json.loads(checked(BASE/'sources.json').read_text())
    paths={};graph={};expected=set()
    for m,item in manifest.items():
        require(re.fullmatch(r'[A-Za-z]\w*',m),'Bad module '+m)
        p=checked(BASE/'src'/(m+'.lean'))
        require(digest(p)==item['sha256'] and imports(p)==item['imports'],m+' mismatch')
        require(not FORBIDDEN.search(p.read_bytes()),m+' disallowed proof token')
        paths[m]=p;graph[m]=set(item['imports'])
        expected.update(graph[m])
    require(set(p.stem for p in (BASE/'src').glob('*.lean'))==set(paths),'Source set changed')
    other={m for m in expected-set(paths) if m.split('.')[0] not in EXTERNAL}
    require(other==set(CLASSIC)|{tag(k)+'Root' for k in KEYS},'Wrong external entry points')
    require(len(paths)==176 and 'C3Closed' in paths,'Incomplete bridge')
    print('Verified',len(paths),'bridge sources')
    return paths,graph

def classical(srcs,strict):
    dec=srcs/PUBLIC
    lock=json.loads(checked(BASE/'classic.json').read_text())
    index=checked(dec/'modules.json')
    require(digest(index)==lock['manifest_sha256'],'Unexpected classical source manifest')
    public=json.loads(index.read_text())
    stack=list(CLASSIC);graph={};paths={};pending=[]
    dirs={'v14':srcs/'Witsenhausen-v14/src','src':dec/'src','e19':dec/'generated'}
    while stack:
        m=stack.pop()
        if m in graph:continue
        r=public[m]
        require(re.fullmatch(r'[A-Za-z0-9_]+',m),'Bad classical module')
        graph[m]=set(r['imports']);stack.extend(graph[m])
        p=dirs[r['source']]/(m+'.lean')
        if not p.exists() and r['source']=='e19' and not strict:
            pending.append(m);continue
        require(digest(checked(p))==r['sha256'],m+' hash mismatch')
        paths[m]=p
    names='\n'.join(sorted(graph))+'\n'
    require(hashlib.sha256(names.encode()).hexdigest()==lock['closure_sha256'],'Dependency closure changed')
    print('Verified',len(paths),'classical source files in the',len(graph),'module closure')
    if pending:print(len(pending),'generated E.19 files pending. Run generate.py e19 before building.')
    return paths,graph

def row_files(rows,base):
    paths={};graph={}
    for k in KEYS:
        root=rows/k;prefix=tag(k)
        ref=base[prefix+'Base']
        if (root/ref.name).exists():
            require(digest(checked(root/ref.name))==digest(ref),'Base mismatch '+k)
        entry=prefix+'Root'
        todo=[entry]
        while todo:
            m=todo.pop()
            if m in paths:continue
            require(re.fullmatch(prefix+r'(?:Root|[VW][0-9]+)',m),'Bad row dependency '+m)
            p=checked(root/(m+'.lean'))
            deps=set(imports(p))
            require(deps,'Empty imports in '+m)
            for dep in deps:
                if dep in base:continue
                require(re.fullmatch(prefix+r'[VW][0-9]+',dep),m+' unexpected import '+dep)
                todo.append(dep)
            graph[m]=deps;paths[m]=p
        for kind in ('V','W'):
            require(any(m.startswith(prefix+kind) for m in paths),'Missing '+kind+' objects for '+k)
    print('Located',len(paths),'row modules for',len(KEYS),'roots')
    return paths,graph

def compile_all(out,paths,graph,jobs,staged):
    version=subprocess.check_output(['lean','--version'],text=True).strip()
    require('version '+VERSION+',' in version and COMMIT in version,'Wrong Lean toolchain')
    require(jobs>=1,'Workers must be positive')
    env=os.environ.copy()
    lib=[Path(s).resolve() for s in env.get('LEAN_PATH','').split(os.pathsep) if s]
    wanted=set(paths)
    for d in lib:
        if d.is_dir():
            conflicts={p.stem for p in d.glob('*.olean')}&wanted
            require(not conflicts,'Remove stale project objects from LEAN_PATH before building')
    out.mkdir(mode=0o700,parents=True,exist_ok=False)
    logs=out/'logs';logs.mkdir(mode=0o700)
    env.update(LEAN_PATH=os.pathsep.join(map(str,[out]+lib)),LEAN_NUM_THREADS='1')
    # Stage only checked names, independent of other files in the object directories.
    with (out/'staged.tsv').open('x') as records:
        for n,p in sorted(staged.items()):
            p=checked(p)
            (out/(n+'.olean')).symlink_to(p.resolve())
            print(n,digest(paths[n]),digest(p),sep='\t',file=records)
    pending_names=wanted-set(staged)
    queue=graphlib.TopologicalSorter({n:graph[n]&pending_names for n in pending_names})
    queue.prepare()
    print(version,flush=True)
    def run(m):
        src=paths[m]
        target=out/(m+'.olean')
        log=logs/(m+'.log')
        cmd=['lean','--root=.','-j1','-t0','-s262144','-o',str(target),src.name]
        with log.open('xb') as f:
            rc=subprocess.run(cmd,cwd=src.parent,env=env,stdout=f,stderr=subprocess.STDOUT).returncode
        require(not rc and not re.search(rb'error:|sorryAx|declaration uses .sorry.',log.read_bytes()),'Lean failed at '+m)
        return m,digest(src),digest(target)
    with futures.ThreadPoolExecutor(max_workers=jobs) as executor,(out/'verified.tsv').open('x') as progress:
        active=set();pending=[]
        while queue.is_active():
            pending.extend(queue.get_ready())
            while pending and len(active)<jobs:active.add(executor.submit(run,pending.pop()))
            done,active=futures.wait(active,return_when=futures.FIRST_COMPLETED)
            for job in done:
                m,s,o=job.result()
                print(m,s,o,sep='\t',file=progress,flush=True)
                queue.done(m)
    audit=BASE/'Audit.lean'
    capture=logs/'Audit.log'
    with capture.open('xb') as f:
        rc=subprocess.run(['lean','--root=.','-t0','-j1','-s262144',audit.name],cwd=BASE,env=env,
                          stdout=f,stderr=subprocess.STDOUT).returncode
    text=capture.read_text()
    require(not rc and not re.search(r'error:|sorryAx|declaration uses .sorry.',text),'Independent import failed')
    declarations={n:set(a.split(', ')) for n,a in re.findall(r"'([^']+)' depends on axioms: \[([^\]]*)\]",text)}
    for i in (3,4,5):
        name='ContactsV3.lower'+str(i)
        require(name in declarations and declarations[name]<={'propext','Classical.choice','Quot.sound'},'Audit mismatch '+name)
    print('Independent Lean import and axiom checks passed.',flush=True)

def main():
    os.umask(0o077)
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--classical',type=Path,help='parent of the two published source directories')
    ap.add_argument('--rows',type=Path,help='directory containing the 24 generated row source folders')
    ap.add_argument('--classical-objects',type=Path,help='optional completed public build directory')
    ap.add_argument('--row-objects',type=Path,help='optional parent of 24 previously compiled row folders')
    ap.add_argument('--build',type=Path,help='create a fresh output directory and run Lean')
    ap.add_argument('-j',type=int,default=1,help='number of concurrent Lean processes')
    a=ap.parse_args()
    if a.build:require(a.classical and a.rows,'Supply --classical and --rows to build')
    paths,graph=static()
    staged={}
    if a.classical_objects:require(a.classical,'Supply --classical with --classical-objects')
    if a.row_objects:require(a.rows,'Supply --rows with --row-objects')
    if a.rows:
        extra,deps=row_files(a.rows.resolve(),paths)
        if a.row_objects:
            for m,p in extra.items():
                staged[m]=a.row_objects/p.parent.name/(m+'.olean')
        paths.update(extra);graph.update(deps)
    if a.classical:
        extra,deps=classical(a.classical.resolve(),bool(a.build))
        require(not set(extra)&set(paths),'Overlapping classical module names')
        if a.classical_objects:
            for m in deps:
                staged[m]=a.classical_objects/(m+'.olean')
        paths.update(extra);graph.update(deps)
    if staged:
        for name,path in staged.items():checked(path)
        print('Located',len(staged),'external proof objects. These imports will be reused.')
    clean={n:dep & graph.keys() for n,dep in graph.items()}
    graphlib.TopologicalSorter(clean).prepare()
    if a.build:
        require(set(paths)==set(graph),'Missing source files')
        compile_all(a.build.resolve(),paths,clean,a.j,staged)
    else:print('Source inventory only. No proof compilation was requested.')
if __name__=='__main__':main()
