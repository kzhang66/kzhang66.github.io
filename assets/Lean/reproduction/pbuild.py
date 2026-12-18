#!/usr/bin/env python3
"""Parallel variant of the build loop in check.py, used for the reproduction
recorded in this folder.

Each module is compiled with the command that check.py uses,

    lean -j1 -t0 -s262144 -o build/<M>.olean <M>.lean

with cwd = src and LEAN_PATH = build + the paths that `lake env` provides.
The source hashes are validated against modules.json first, and the stamp
files are the ones check.py writes, so check.py can be run afterwards for
its inspection step. N workers compile modules whose imports are finished.

Run from the extracted Witsenhausen-v14 directory:

    lake env python3 pbuild.py . WORKERS LABEL [LABEL ...] [+Module ...]
    lake env python3 pbuild.py . inspect FILE.lean

LABEL is a label of results.tsv. +Module adds a module that is not a label,
for example +V14RefPrice. The second form runs lean with the same flags and
the same LEAN_PATH on one inspection file and prints its output.

Extra outputs: build_logs/<module>.log (compiler output, if any) and
build_logs/times.tsv (module, seconds, olean bytes, output bytes).
"""
import sys, os, json, hashlib, subprocess, time, threading, graphlib
from pathlib import Path

root = Path(sys.argv[1]).resolve()
src = root / 'src'
out = root / 'build'
logs = root / 'build_logs'
env = os.environ.copy()
env['LEAN_PATH'] = os.pathsep.join(
    [str(out)] + [str((root / p).resolve()) for p in env.get('LEAN_PATH', '').split(os.pathsep) if p])
version = subprocess.check_output(['lean', '--version'], env=env, text=True)
if 'version 4.19.0,' not in version:
    raise SystemExit('Expected Lean 4.19.0')

if sys.argv[2] == 'inspect':
    target = Path(sys.argv[3]).resolve()
    sys.exit(subprocess.run(['lean', '-j1', '-t0', '-s262144', str(target)], env=env, cwd=src).returncode)

workers = int(sys.argv[2])
labels = set(sys.argv[3:])
data = json.loads((root / 'modules.json').read_text())
entries = [line.split() for line in (root / 'results.tsv').read_text().splitlines()]
known = {e[0] for e in entries}
extra = {a[1:] for a in labels if a.startswith('+')}
labels = {a for a in labels if not a.startswith('+')}
if (not labels and not extra) or labels - known or extra - set(data):
    raise SystemExit('Use labels from results.tsv (or +Module): ' + ' '.join(sorted(known)))
wanted = {e[1] for e in entries if e[0] in labels} | extra
stack = list(wanted)
while stack:
    m = stack.pop()
    for parent in data[m]['imports']:
        if parent not in wanted:
            wanted.add(parent)
            stack.append(parent)
deps = {m: data[m]['imports'] for m in sorted(wanted)}


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


for m in deps:
    if sha(src / (m + '.lean')) != data[m]['sha256']:
        raise SystemExit('Source hash mismatch in ' + m)
print('Validated source hashes for', len(deps), 'modules', flush=True)
out.mkdir(exist_ok=True)
logs.mkdir(exist_ok=True)

ts = graphlib.TopologicalSorter(deps)
ts.prepare()
cond = threading.Condition()
ready = []
state = {'failed': None, 'built': 0, 'skipped': 0}
t0 = time.time()
times = open(logs / 'times.tsv', 'a')


def compile_one(m):
    obj = out / (m + '.olean')
    stamp = out / (m + '.sha256')
    if obj.exists() and stamp.exists() and sha(obj) == stamp.read_text():
        return 'skipped', 0.0, ''
    start = time.time()
    r = subprocess.run(['lean', '-j1', '-t0', '-s262144', '-o', str(obj), m + '.lean'],
                       env=env, cwd=src, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
    dt = time.time() - start
    if r.stdout:
        (logs / (m + '.log')).write_text(r.stdout)
    if r.returncode != 0:
        return 'failed', dt, r.stdout
    stamp.write_text(sha(obj))
    return 'built', dt, r.stdout


def worker():
    while True:
        with cond:
            while not ready and state['failed'] is None and ts.is_active():
                cond.wait(timeout=1.0)
                ready.extend(ts.get_ready())
            if state['failed'] is not None or not ready:
                if state['failed'] is not None or not ts.is_active():
                    cond.notify_all()
                    return
                continue
            m = ready.pop()
        status, dt, text = compile_one(m)
        with cond:
            if status == 'failed':
                state['failed'] = (m, text)
            else:
                state[status] += 1
                if status == 'built':
                    times.write(f"{m}\t{dt:.1f}\t{(out / (m + '.olean')).stat().st_size}\t{len(text)}\n")
                    times.flush()
                    n = state['built'] + state['skipped']
                    print(f"{n}/{len(deps)} {m} {dt:.1f}s elapsed={time.time() - t0:.0f}s"
                          + (' [output]' if text else ''), flush=True)
                ts.done(m)
                ready.extend(ts.get_ready())
            cond.notify_all()


with cond:
    ready.extend(ts.get_ready())
threads = [threading.Thread(target=worker) for _ in range(workers)]
for t in threads:
    t.start()
for t in threads:
    t.join()
if state['failed'] is not None:
    m, text = state['failed']
    print('FAILED', m)
    print(text[-4000:])
    raise SystemExit(1)
print(f"DONE built={state['built']} skipped={state['skipped']} of {len(deps)} in {time.time() - t0:.0f}s", flush=True)
