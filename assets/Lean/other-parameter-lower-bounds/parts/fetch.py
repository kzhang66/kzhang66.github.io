"""Fetch and verify the data and sources for other parameter settings."""
import argparse, hashlib, os, re, shutil, urllib.request
from pathlib import Path

HERE = Path(__file__).resolve().parent
URL = 'https://github.com/kzhang66/kzhang66.github.io/releases/download/lean-other-parameters-v1/'
def digest(p):
    h = hashlib.sha256()
    with p.open('rb') as f:
        for block in iter(lambda: f.read(1048576), b''):
            h.update(block)
    return h.hexdigest()

def fetch(only, offline):
    count = 0
    for line in (HERE/'SHA256SUMS').read_text().splitlines():
        checksum, name = line.split()
        if not re.fullmatch('[0-9a-f]{64}',checksum) or not re.fullmatch('[a-z0-9][a-z0-9.-]+', name):
            raise ValueError('Invalid file record')
        k1 = name == 'wits-k01-lean419.tar.gz'
        if (only=='k1' and not k1) or (only=='upper' and k1):
            continue
        path = HERE/name
        if not path.is_file() and not offline:
            tmp = HERE/(name+'.part')
            with urllib.request.urlopen(URL+name,timeout=180) as src, tmp.open('wb') as f:
                shutil.copyfileobj(src,f,1048576)
            if digest(tmp)!=checksum:
                raise ValueError('Download failed integrity check for '+name)
            os.replace(tmp,path)
        if not path.is_file() or digest(path)!=checksum:
            raise ValueError('Missing or invalid file '+name)
        print('OK',name,flush=True)
        count+=1
    if count!={'all':25,'k1':1,'upper':24}[only]:
        raise ValueError('Incomplete file inventory')

if __name__ == '__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--only',choices=['all','k1','upper'],default='all')
    p.add_argument('--offline',action='store_true')
    a=p.parse_args()
    fetch(a.only,a.offline)
