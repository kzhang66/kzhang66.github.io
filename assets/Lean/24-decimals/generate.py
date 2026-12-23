#!/usr/bin/env python3
"""Write the generated sources and compare them with the hashes in modules.json.

    python3 generate.py e19 [WORKERS]           1,678 segment modules of Proposition E.19
    python3 generate.py l12 [WORKERS]           2,672 ledger modules of Proposition E.24 and Corollary E.25
    python3 generate.py e19 [WORKERS] --check   compare only, keep nothing

The files go to generated/ next to this script. The v14 archive is expected in
../Witsenhausen-v14, or at the path in the environment variable V14. Only the
Python standard library is used. No Lean is needed.
"""
import hashlib, json, os, re, sys, tempfile
from concurrent.futures import ProcessPoolExecutor
from pathlib import Path

root = Path(__file__).resolve().parent
base = Path(os.environ.get('V14', root.parent / 'Witsenhausen-v14')).resolve()
sys.dont_write_bytecode = True
sys.path.insert(0, str(root / 'generators'))
data = json.loads((root / 'modules.json').read_text())
sha = lambda b: hashlib.sha256(b).hexdigest()
keep = '--check' not in sys.argv


def compare(name, text):
    if sha(text) != data[name]['sha256']:
        raise SystemExit('Source hash mismatch in ' + name)
    return len(text)


def segment(name):
    import e19
    n, k = re.fullmatch(r'E19S([SWZ]\d+)_(\d+)', name).groups()
    text = e19.module(str(root / 'generators/e19-data'), n, int(k)).encode()
    size = compare(name, text)
    if keep:
        (root / 'generated' / (name + '.lean')).write_bytes(text)
    return size


def ledger(task):
    """One step of the ledger. The tables between the steps stay in the working directory."""
    import l12
    os.chdir(task[0])
    if not hasattr(l12.m, 'low'):
        l12.m.init(base / 'src')
    kind, i = task[1:]
    if kind == 'bank':
        l12.bank(i)
        names = ['L12Bank%d' % i, 'L12Pieces%d' % i]
    elif kind == 'late':
        l12.late()
        names = ['L12Late']
    elif kind == 'part':
        names = [l12.label(i)]
        l12.writepart(names[0], *l12.plan(8)[i])
    elif kind == 'cell':
        names = l12.cell(i)
    else:
        l12.finish()
        names = ['L12Paid', 'L12Done']
    size = count = 0
    for name in names:
        f = Path(name + '.lean')
        if not f.exists():      # banks 10, 11 and pieces 11, 12 are in the v14 archive
            continue
        size += compare(name, f.read_bytes())
        count += 1
        if keep:
            f.replace(root / 'generated' / f.name)
        else:
            f.unlink()
    return count, size


def main():
    args = [a for a in sys.argv[1:] if a != '--check']
    if not args or args[0] not in ('e19', 'l12'):
        raise SystemExit(__doc__)
    workers = int(args[1]) if len(args) > 1 else os.cpu_count()
    if keep:
        (root / 'generated').mkdir(exist_ok=True)
    names = [m for m in data if data[m]['source'] == args[0]]
    count = size = 0
    with ProcessPoolExecutor(workers) as pool:
        if args[0] == 'e19':
            for n in pool.map(segment, names):
                count += 1
                size += n
                if count % 100 == 0:
                    print(count, len(names), flush=True)
        else:
            import l12
            l12.m.init(base / 'src')
            with tempfile.TemporaryDirectory(dir=root) as work:
                os.chdir(work)
                l12.setup(8)
                steps = [[('bank', i) for i in range(13)] + [('late', 0)],
                         [('part', i) for i in range(len(l12.plan(8)))],
                         [('cell', i) for i in range(13)], [('finish', 0)]]
                for step in steps:
                    for c, n in pool.map(ledger, [(work, *t) for t in step]):
                        count += c
                        size += n
                    print(step[0][0], count, len(names), flush=True)
                os.chdir(root)
    if count != len(names):
        raise SystemExit('Expected %d modules, wrote %d' % (len(names), count))
    print('PASS %d modules, %d bytes, all hashes as in modules.json' % (count, size))


if __name__ == '__main__':
    main()
