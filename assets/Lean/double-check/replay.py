#!/usr/bin/env python3
"""Drive Replay.lean over the modules of the archive.

Usage: replay.py WORKERS [light|heavy|all]

Reads the module list from build_logs/times.tsv of the clean build, skips modules that already have an
OK line for the current object hash in results.tsv, and runs Replay.lean on batches of modules.
A batch that ends without a line for some module is retried module by module.
"""
import os, subprocess, sys, time, threading, queue, json

ROOT = '/home/claude/lean_src/Witsenhausen-v14'
HERE = '/home/claude/work/replay'
LEAN = '/root/.elan/toolchains/leanprover--lean4---v4.19.0/bin/lean'
RESULTS = f'{HERE}/results.tsv'
workers = int(sys.argv[1]); which = sys.argv[2] if len(sys.argv) > 2 else 'all'
env = dict(os.environ, LEAN_PATH=open(f'{HERE}/leanpath.txt').read().strip())

rows = [l.rstrip('\n').split('\t') for l in open(f'{ROOT}/build_logs/times.tsv')]
order = [r[0] for r in rows]; secs = {r[0]: float(r[1]) for r in rows}
stamp = lambda m: open(f'{ROOT}/build/{m}.sha256').read().strip()
done = {}
if os.path.exists(RESULTS):
    for l in open(RESULTS):
        p = l.rstrip('\n').split('\t')
        if len(p) >= 4 and p[0] == 'OK':
            done[p[1]] = p[2]
heavy = {m for m in order if secs[m] >= 60}
todo = [m for m in order if done.get(m) != stamp(m) and (which == 'all' or (m in heavy) == (which == 'heavy'))]
only=os.environ.get('ONLY')
if only:
    keep=set(open(only).read().split())
    todo=[m for m in todo if m in keep]
lim=int(os.environ.get('LIMIT','0'))
if lim: todo=todo[:lim]
print(f'{time.strftime("%F %T")} modules {len(order)} | already OK {len(order) - len([m for m in order if done.get(m) != stamp(m)])} | to do now {len(todo)} ({which}, {workers} workers)', flush=True)

lock = threading.Lock(); q = queue.Queue()
BATCH = 1 if which == 'heavy' else int(os.environ.get('BATCH','5'))
for i in range(0, len(todo), BATCH):
    q.put(todo[i:i + BATCH])
count = [0, 0]

def run(mods):
    """Run one process on mods; return {module: output line}."""
    try:
        p = subprocess.run(['nice', '-n', '10', LEAN, '-s262144', '--run', f'{HERE}/Replay.lean'] + mods,
                           cwd=HERE, env=env, capture_output=True, text=True, timeout=6 * 3600,
                           preexec_fn=lambda: __import__('resource').setrlimit(__import__('resource').RLIMIT_STACK, (1 << 30, 1 << 30)))
        out, tail = p.stdout, f'rc={p.returncode} ' + p.stderr[-300:].replace('\n', ' | ')
    except subprocess.TimeoutExpired as e:
        out, tail = (e.stdout or b'').decode() if isinstance(e.stdout, bytes) else (e.stdout or ''), 'timeout'
    got = {}
    for l in out.splitlines():
        p_ = l.split('\t')
        if len(p_) >= 2 and p_[0] in ('OK', 'FAIL'):
            got[p_[1]] = l
    return got, tail

def record(m, line, tail=''):
    with lock:
        with open(RESULTS, 'a') as f:
            if line is None:
                f.write(f'CRASH\t{m}\t{stamp(m)}\t{tail}\n'); count[1] += 1
            else:
                p = line.split('\t')
                f.write('\t'.join([p[0], m, stamp(m)] + p[2:]) + '\n')
                count[0 if p[0] == 'OK' else 1] += 1
        n = count[0] + count[1]
        if n % 100 == 0 or line is None or not line.startswith('OK'):
            print(f'{time.strftime("%T")} {n}/{len(todo)} ok={count[0]} notok={count[1]} last={m}', flush=True)

def worker():
    while True:
        try:
            mods = q.get_nowait()
        except queue.Empty:
            return
        got, tail = run(mods)
        missing = [m for m in mods if m not in got]
        for m in mods:
            if m in got:
                record(m, got[m])
        if missing and len(mods) > 1:
            for m in missing:            # retry one by one
                g, t = run([m])
                record(m, g.get(m), t)
        elif missing:
            record(missing[0], None, tail)

ts = [threading.Thread(target=worker) for _ in range(workers)]
[t.start() for t in ts]; [t.join() for t in ts]
print(f'{time.strftime("%F %T")} DONE ok={count[0]} notok={count[1]}', flush=True)
