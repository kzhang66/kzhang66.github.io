"""Original C100 rank replay with only the unsafe sharp table conversion fixed."""
from pathlib import Path
from tempfile import TemporaryDirectory
from subprocess import run
import sys
P=Path(sys.argv[1]).resolve()
with TemporaryDirectory() as temp:
    out=Path(temp)
    for path in (P/'rank').glob('*.?pp'):
        src=path.read_text()
        if path.name=='sharp.hpp':
            key='int i=int(g.l*I-.00001),j=int(g.h*I+.00001);'
            assert src.count(key)==1
            src=src.replace(key,'if(g.l<6.14 || g.h>8.56)return orig; '+key)
        (out/path.name).write_text(src)
    exe=out/'guard'
    run(['g++','-std=c++17','-O3','-fno-fast-math','-ffp-contract=off','-fsanitize=float-cast-overflow','-fno-sanitize-recover=all','-D_GLIBCXX_ASSERTIONS','-o',str(exe),str(out/'pressure.cpp')],check=True)
    run([str(exe)],cwd=P,check=True)
