"""Kaiqing Zhang. AI-assisted, based on our paper.
Render source bytes deterministically. Every numeral is untrusted in Lean."""
from pathlib import Path
import subprocess, os, hashlib, json

HERE=Path(__file__).resolve().parent
TARGETS=json.loads((HERE/'targets.json').read_text())

def require(ok,why):
    if not ok:raise ValueError(why)

def digest(data):return hashlib.sha256(data).hexdigest()

def sha(path):
    with path.open('rb') as f:
        h=hashlib.sha256()
        for chunk in iter(lambda:f.read(1048576),b''):h.update(chunk)
        return h.hexdigest()

def read(key):
    require(key in TARGETS['rows'],'unknown key')
    d=json.loads((HERE/'manifests'/(key+'.json')).read_text())
    tag='C3Row'+key.upper().replace('-','M')
    n=d['pages']
    require(isinstance(n,int) and n>0 and d['slice']>0,'invalid page or slice count')
    direct=d['direct']
    require(direct=='all' or (isinstance(direct,list) and all(type(i) is int and 0<=i<(n+15)//16 for i in direct)), 'invalid direct V list')
    expected={tag+'Root'}
    for letter,size in [('V',16),('W',128)]:
        expected.update(f'{tag}{letter}{i:06d}' for i in range((n+size-1)//size))
    require(d['key']==key and n>0 and expected==set(d['sources']),'incomplete source list')
    return d,tag,TARGETS['rows'][key]

def base_text(inp,tag):
    xs=iter(map(int,inp.read_text().split()))
    n,d,r,w,L,o,H=[next(xs) for _ in range(7)]
    fees=[];masses=[]
    for _ in range(n):
        fees.append([next(xs) for _ in range(2*r+2)])
        masses.append([next(xs) for _ in range(w+1)])
    links=[0]*n
    for i in range(1,n):
        for b in range(2*r+1):
            for q in range(min(d,b)+1):
                v=next(xs)
                require(0<=v<2**40,'link overflow')
                links[i]|=v << (40*((d+1)*b+q))
    require(next(xs,None) is None,'extra fields')
    def packed(i):return sum(masses[i][abs(t-w)]<<(96*t) for t in range(2*w+1))
    s=f'''/- AI-assisted. All numerical entries are untrusted. -/
import C3RowUnroll
open Four.Row
namespace ContactsV3.Row.{tag}
set_option maxHeartbeats 50000000
set_option maxRecDepth 32768
'''
    for i in range(n):
     s+=f'def f{i} : List Nat := {fees[i]}\ndef m{i} : List Nat := {masses[i]}\n'
    s+=f'def grid : Grid := ⟨{n},{d},{r},{w},{L},{o},{H},\n [{",".join("f"+str(i) for i in range(n))}],\n [{",".join("m"+str(i) for i in range(n))}]⟩\n'
    s+='def linkWord (i : Nat) : Nat :=\n'
    for i in range(n-1,0,-1):s+=f'  if i={i} then {hex(links[i])} else\n'
    s+='  0\n'
    s+=f'def links : Links := fun i b a => (linkWord i >>> (40*({d+1}*b+(b-a)))) % (2^40)\n'
    s+='def P (i : Nat) : Nat :=\n'
    for i in range(n-1,-1,-1):s+=f'  if i={i} then {hex(packed(i))} else\n'
    s+='  0\n'
    for i in range(n):s+=f'theorem w{i} : streamOK grid P {i} = true := by decide +kernel\n'
    s+='theorem allStreams : ∀ i < grid.n, streamOK grid P i = true := by\n'
    s+='  have h : (['+','.join(map(str,range(n)))+'] : List Nat).all (streamOK grid P) = true := by\n'
    s+='    simp only [List.all_cons,List.all_nil,Bool.and_true,'+','.join('w'+str(i) for i in range(n))+']\n'
    s+='  have hh : (List.range grid.n).all (streamOK grid P) = true := h\n'
    s+='  exact fun i hi => List.all_eq_true.mp hh i (List.mem_range.mpr hi)\n'
    s+='theorem limits : grid.d ≤ 250 ∧ grid.star ≤ 255 ∧ grid.limit ≤ 59 := by decide +kernel\n'
    s+='theorem spec : Correct grid (fast P grid) := fast_correct allStreams limits\n'
    s+=f'end ContactsV3.Row.{tag}\n'
    return s

OPTIONS='set_option maxHeartbeats 50000000\nset_option maxRecDepth 32768\n'

def vtext(tag,items,step,direct):
    if direct:
        return f'import {tag}Base\nimport C3DirectPage\n'+OPTIONS+''.join(
            f'#c3page {tag} P{b} {raw} {m} {k-m} {step}\n' for b,m,k,raw in items)
    pages=[]
    for b,m,k,raw in items:
        ns=f'ContactsV3.Row.{tag}.P{b}'
        s=f'namespace {ns}\n'+OPTIONS+f'def w : Nat := {raw}\n'
        term='h'
        for j in range(0,k-m,step):
            length=min(step,k-m-j)
            s+=f'theorem slice{j} : Holds grid links w {m+j} → Holds grid links w {m+j+length} :=\n  run_sound spec w {m+j} {length} (by decide +kernel)\n'
            term=f'(slice{j} {term})'
        s+=f'theorem checked : Holds grid links w {m} → Holds grid links w {k} := fun h => {term}\nend {ns}\n'
        pages.append(s)
    return f'import {tag}Base\nopen Four.Row\n'+'\n'.join(pages)

def wtext(tag,need,cmds):
    text='/- AI-assisted. Full packed-node equality checks. -/\nimport C3Glue\n'
    return text+''.join(f'import {tag}V{g:06d}\n' for g in sorted(need))+OPTIONS+''.join(cmds)

def root_text(tag,n,slot,goal):
    text='/- AI-assisted. Composition of checked implications, in topological order. -/\nimport C3Glue\n'
    text+=''.join(f'import {tag}W{i:06d}\n' for i in range((n+127)//128))
    text+='open Four.Row\n'+OPTIONS
    text+=''.join(f'#c3fold {tag} {i} {min(i+128,n)}\n' for i in range(0,n,128))
    return text+f'''namespace ContactsV3.Row.{tag}
theorem rootSupport : Supported grid links ⟨0,[],{goal},[]⟩ :=
  J{n-1}.done {slot} (by decide +kernel)
theorem root (xs : List Nat) (ok : Legal grid 0 [] xs) :
    {goal} ≤ cost grid links 0 [] xs :=
  (rootSupport [] xs List.nil_prefix ok).1
end ContactsV3.Row.{tag}
'''

def stream(proc,tag,d,goal):
    first=proc.stdout.readline()
    require(first and int(first)==d['pages'],'page count')
    n=int(first);direct=d['direct']
    items=[];need=set();cmds=[]
    for b in range(n):
        m,k,raw,ps,ls,*others=proc.stdout.readline().decode('ascii').split()
        m,k=int(m),int(k)
        items.append((b,m,k,raw))
        need.add(b//16)
        need.update(int(i)//16 for i in others)
        cmds.append(f'#c3wire {tag} {b} {m} {k} {len(others)} {ps} {ls}\n')
        if (b+1)%16==0 or b+1==n:
            g=b//16
            yield f'{tag}V{g:06d}',vtext(tag,items,d['slice'],direct=='all' or g in direct)
            items=[]
        if (b+1)%128==0 or b+1==n:
            yield f'{tag}W{b//128:06d}',wtext(tag,need,cmds)
            need=set();cmds=[]
    require(not proc.stdout.read(1) and proc.wait()==0,'packer failed')
    yield tag+'Root',root_text(tag,n,k-1,goal)

def process(key,binary,plan,exe,out=None):
    d,tag,t=read(key)
    inp=HERE/'inputs'/(key+'.in')
    for p,h in [(binary,d['table']),(plan,d['plan']),(inp,t['input'])]:
        require(sha(p)==h,'wrong numerical input or plan for '+key)
    wants={**d['sources'],tag+'Base':t['base']}
    if out is not None:out.mkdir(mode=0o700,exist_ok=True,parents=True)
    def deliver(m,text):
        data=text.encode('utf-8')
        require(digest(data)==wants.pop(m),'source SHA-256 mismatch '+m)
        if out is None:return
        path=out/(m+'.lean')
        if path.exists():
            require(path.read_bytes()==data,'existing source differs '+m)
        else:
            tmp=path.with_suffix('.tmp.'+str(os.getpid()))
            tmp.write_bytes(data);os.replace(tmp,path)
    deliver(tag+'Base',base_text(inp,tag))
    with subprocess.Popen([str(exe),str(binary),str(plan)],stdout=subprocess.PIPE) as proc:
        for m,s in stream(proc,tag,d,t['goal']):deliver(m,s)
    require(not wants,'missing generated files')
    print(key,len(d['sources'])+1,'source hashes matched',flush=True)
