#!/usr/bin/env python3
"""Kaiqing Zhang. AI-assisted, based on our paper.
Recreate WITSROW2 Lean sources or verify them with Lean 4.19.0."""
import argparse
import concurrent.futures
import fcntl
import gzip
import json
import os
from pathlib import Path
import re
import shutil
import struct
import subprocess as sp
import sys
import tempfile
from render import HERE,TARGETS,read,require,digest,sha,process

CORE="""RowProof FastKernel FastProof RowDAG PackedBatch BitPages Quick QuickProof
BitJoin C3Row C3RowFast C3RowUnroll C3RowJoin C3RowPacked C3Glue C3DirectPage""".split()

def certificate(path,key,work):
    if path.is_dir():
        candidates=[p for p in path.iterdir() if re.fullmatch(
            key+r'(?:\.bin|\.bin\.gz|\.bin\.zst|\.tar\.zst|\.\d+\.zst|\.zst)',p.name)]
        require(len(candidates)==1,'supply exactly one certificate per row: '+key)
        path=candidates[0]
    with path.open('rb') as f:
        if f.read(8)==b'WITSROW2':return path
    raw=work/'table.bin'
    with raw.open('wb') as out:
        if path.name.endswith('.bin.gz'):
            with gzip.open(path,'rb') as f:shutil.copyfileobj(f,out)
        elif path.name.endswith('.bin.zst'):
            sp.run(['zstd','-dc',str(path)],stdout=out,check=True)
        elif path.name.endswith('.zst'):
            # Stream only the required member, without creating archive paths.
            sp.run(['tar','-Oxf',str(path),key+'/certificate.bin'],stdout=out,check=True)
        else:raise ValueError('use a raw WITSROW2, .bin.gz, .bin.zst or .tar.zst file')
    return raw

def sources(a,key):
    d,_,t=read(key)
    require(sys.byteorder=='little','a little-endian host is required')
    inp=HERE/'inputs'/(key+'.in')
    require(sha(inp)==t['input'],'numeric input digest')
    with tempfile.TemporaryDirectory(dir=a.scratch) as path:
        work=Path(path)
        cert=certificate(a.cert,key,work)
        require(sha(cert)==d['table'],'integer certificate digest: '+key)
        with cert.open('rb') as f:
            magic,*dims,count,goal=struct.unpack('<8s8IQ',f.read(48))
        require(magic==b'WITSROW2' and dims==list(map(int,inp.read_text().split()[:7]))
                and goal==t['goal'] and count>0,'incorrect certificate header')
        for exe in ['capped','pages']:
            sp.run([a.cxx,'-std=c++17','-O3',str(HERE/(exe+'.cpp')),'-o',str(work/exe)],check=True)
        plan=work/'full.plan'
        sp.run([str(work/'capped'),str(inp),str(cert),'0',str(plan)],check=True,stdout=sp.DEVNULL)
        process(key,cert,plan,work/'pages',None if a.check_only else a.out/key)

def atom(path,data):
    tmp=path.with_suffix(path.suffix+'.tmp')
    tmp.write_text(json.dumps(data,sort_keys=True,indent=2)+'\n')
    os.replace(tmp,path)

def snapshot(parts):return digest(json.dumps(parts,sort_keys=True).encode())

def compile_row(a,key):
    d,tag,t=read(key)
    base=tag+'Base'
    goal=tag+'Root'
    src=a.out/key
    dest=a.build/key
    version=sp.check_output(['lean','--version'],text=True).strip()
    require('4.19.0,' in version and '6caaee842e94' in version,'wrong Lean toolchain')
    require(set(CORE)==set(TARGETS['core']),'core module list')
    sources={**TARGETS['core'],**d['sources'],base:t['base']}
    require(src!=dest and a.core!=dest,'use a separate build directory')
    dest.mkdir(mode=0o700,exist_ok=a.resume,parents=True)
    lock=(dest/'build.lock').open('a')
    fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
    env=dict(os.environ,LEAN_PATH=str(dest))
    state={'key':key,'lean':version,'targets':sha(HERE/'targets.json'),
           'manifest':sha(HERE/'manifests'/(key+'.json'))}
    context=dest/'context.json'
    if context.exists():require(json.loads(context.read_text())==state,'resume context mismatch')
    else:
        require(not any(dest.glob('*.olean')),'use a fresh workspace')
        atom(context,state)
    def run(m,emit):
        cmd=['lean','-j1','-s65536']+(['-o',m+'.olean'] if emit else [])+[m+'.lean']
        log=dest/(m+'.log')
        with log.open('wb') as f:
            p=sp.run(cmd,env=env,cwd=dest,stdout=f,stderr=sp.STDOUT)
        s=log.read_text()
        require(p.returncode==0 and not re.search(r'error:|warning:|sorry|admit',s),
                'Lean failed for '+m+'. See '+m+'.log')
        return s
    def audit(m,names):
        q=m+'Audit'
        full=['ContactsV3.Row.'+tag+'.'+name for name in names]
        (dest/(q+'.lean')).write_text('import '+m+'\n'+''.join('#print axioms '+x+'\n' for x in full))
        text=run(q,False)
        items=re.findall(r"'([^']+)' (?:depends on axioms: \[([^\]]*)\]|does not depend on any axioms)",text)
        require([x for x,_ in items]==full,'incomplete audit for '+m)
        for name,axioms in items:
            require(not axioms or set(axioms.split(', '))<={'propext','Quot.sound','Classical.choice'},name)
        return digest(text.encode())
    def build(m,prev):
        p=(a.core if m in CORE else src)/(m+'.lean')
        data=p.read_bytes()
        require(digest(data)==sources[m],'source digest mismatch '+m)
        receipt=dest/(m+'.json')
        o=dest/(m+'.olean')
        if a.resume and receipt.is_file() and o.is_file():
            old=json.loads(receipt.read_text())
            require(old['source']==sources[m] and old['prior']==prev and old['object']==sha(o),
                    'invalid checkpoint '+m)
            return old['object']
        (dest/p.name).write_bytes(data)
        run(m,True)
        result={'source':sources[m],'prior':prev,'object':sha(o)}
        n=d['pages']
        if m==base:result['audit']=audit(m,['spec'])
        elif m==goal:result['audit']=audit(m,['root'])
        elif m not in CORE:
            left=m[len(tag)]
            step,stem,suffix=(16,'P','checked') if left=='V' else (128,'J','wired')
            i=int(m[-6:])*step
            result['audit']=audit(m,[f'{stem}{k}.{suffix}' for k in range(i,min(i+step,n))])
        atom(receipt,result)
        return result['object']
    chain=snapshot(state)
    for m in CORE+[base]:chain=snapshot([chain,m,build(m,chain)])
    print(key,'core and Base checked',flush=True)
    for stage in ['V','W']:
        batch=sorted(m for m in d['sources'] if m.startswith(tag+stage))
        if a.sample:
            require(1<=a.sample<=len(batch),'sample count')
            batch=batch[:a.sample]
        outputs={}
        def check(m):return m,build(m,chain)
        with concurrent.futures.ThreadPoolExecutor(max_workers=a.jobs) as pool:
            for i,(m,h) in enumerate(pool.map(check,batch),1):
                outputs[m]=h
                if i%16==0 or i==len(batch):print(key,stage,i,'/',len(batch),flush=True)
        if a.sample:
            print(key,'only a V sample was compiled. No root was established.')
            return
        chain=snapshot([chain,outputs])
    root=build(goal,chain)
    ax=audit(goal,['root'])
    atom(dest/'verified.json',dict(state,root=root,goal=t['goal'],audit=ax))
    print(key,'kernel checked',goal,'lower bound',t['goal'],flush=True)
    lock.close()

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    sub=parser.add_subparsers(dest='task',required=True)
    s=sub.add_parser('sources')
    c=sub.add_parser('compile')
    for p in (s,c):
        p.add_argument('key',choices=['all',*TARGETS['rows']])
        p.add_argument('--out',type=lambda s:Path(s).resolve(),required=p is c)
    s.add_argument('--cert',type=lambda s:Path(s).resolve(),required=True)
    s.add_argument('--scratch',type=lambda s:Path(s).resolve())
    s.add_argument('--cxx',default=os.environ.get('CXX','c++'))
    s.add_argument('--check-only',action='store_true')
    for k in ['core','build']:c.add_argument('--'+k,type=lambda s:Path(s).resolve(),required=True)
    c.add_argument('--jobs',type=int,default=1)
    c.add_argument('--sample',type=int,default=0)
    c.add_argument('--resume',action='store_true')
    a=parser.parse_args()
    os.umask(0o077)
    expected={f'k{i}g{j}p{k}' for i in (3,4,5) for j in (0,1) for k in ('0','14','12','-14')}
    require(expected==set(TARGETS['rows']),'expected exactly 24 keys')
    keys=list(TARGETS['rows']) if a.key=='all' else [a.key]
    missing=[k for k in keys if not (HERE/'manifests'/(k+'.json')).is_file()]
    require(not missing,'missing source manifests: '+', '.join(missing))
    for key in keys:
        if a.task=='sources':
            require(a.check_only != bool(a.out),'specify either --out or --check-only')
            sources(a,key)
        else:
            require(a.jobs>=1 and a.sample>=0,'invalid worker or sample count')
            compile_row(a,key)
if __name__=='__main__':main()
