"""Check that the separate computations use identical copies of the shared inputs."""
from pathlib import Path
from zipfile import ZipFile
from hashlib import sha256
from collections import defaultdict
from fractions import Fraction as Q

if not __debug__:
    raise RuntimeError("Enable assertions")
root=Path(__file__).resolve().parent.parent
inputs=defaultdict(list)
counts={'arc.txt':6, 'wide13.txt':4, 'extarc.txt':6, 'lift13.txt':5, 'I94.json':4, 'rule.txt':5, 'gridrisk.txt':2}
def add(path,data):
    name=Path(path).name
    if name in counts:inputs[name].append((path,sha256(data).hexdigest()))
for path in [root/'code'/'bounds',root/'code'/'reference',root/'code'/'exterior',root/'audit']:
    for p in sorted(path.rglob('*')):
        rel=p.relative_to(root)
        if 'build' in rel.parts or 'entrance' in rel.parts: continue
        if p.name in counts: add(str(rel),p.read_bytes())
        if p.name=='inputs.zip':
            with ZipFile(p) as z:
                for n in z.namelist():
                    if Path(n).name in counts: add(str(rel)+'/'+n,z.read(n))
for name,c in counts.items():
    entries=inputs[name]
    assert len(entries)==c and len({v for _,v in entries})==1,(name,entries)
    print(f'{name}: {c} identical copies, SHA-256 {entries[0][1]}')
# Final arithmetic uses the outward rounded constants displayed in S12.
C=Q('4.32112013e-23')
eta=Q('1.34e-15')
zeta=Q('.18e-15')
v=Q('13.3')*eta+Q('1.04')*zeta
w=5*eta
assert (Q('.042')-Q('.019'))*(Q('.04')-Q('.019'))>(Q('.043')/2)**2
assert (v*v+w*w)/Q('.038')**2<Q('5.1e-13')**2
assert C+Q('5e-18')**2/Q('4e-7')+(v*v+w*w)/Q('.076') < Q('4.32162e-23')
gap=Q('4.32162e-23')-2*Q('2.15590e-23')
assert gap==Q('9.82e-26')
Ilo=Q('0.16692231009554064768261826809')
Ihi=Q('0.16692231009554064768261826810')
lo=Q('0.166922310095540647682618169')
hi=Q('0.166922310095540647682618269')
assert lo<Ilo-gap<Ihi<hi and hi-lo==Q('1e-25')
print('Final arithmetic in Theorem 6.1 passed.')
