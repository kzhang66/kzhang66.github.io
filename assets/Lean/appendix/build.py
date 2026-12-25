#!/usr/bin/env python3
"""Build the further statements of the paper, most of them in the appendices, from source, in dependency order.

This archive continues the December 18 archive and the archive for Theorem 6.1.
Run it with the environment that Lake provides for the December 18 archive, from the
directory that contains Witsenhausen-v14, Witsenhausen-v14-24-decimals and
Witsenhausen-v14-appendix. The objects of the second archive are needed first:

    cd Witsenhausen-v14
    lake env python3 ../Witsenhausen-v14-24-decimals/generate.py e19
    lake env python3 ../Witsenhausen-v14-24-decimals/build.py WORKERS $(cat ../Witsenhausen-v14-appendix/base.txt)
    lake env python3 ../Witsenhausen-v14-appendix/build.py inventory all
    lake env python3 ../Witsenhausen-v14-appendix/build.py WORKERS LABEL [LABEL ...] [+Module ...]
    lake env python3 ../Witsenhausen-v14-appendix/build.py inspect FILE.lean

LABEL is a label of results.tsv in this directory, or `all`. +Module adds a
module that is not a label. `inventory` only compares the hashes of the sources
and of the objects of the second archive with modules.json. The other form
compiles every module once all its imports are finished and then prints the types
and the axioms of the declarations of the labels. `inspect` runs lean on one
inspection file.

Each module is compiled with

    lean --root=. -j1 -t0 -s262144 -o build/<M>.olean <M>.lean

in the directory of its source. The field `source` of modules.json gives this
directory: `src` is src, `v14` is ../Witsenhausen-v14/src. The modules with
`24` are taken from ../Witsenhausen-v14-24-decimals/build, which is only read.
The objects go to build/ in this directory. A stamp <M>.sha256 marks a finished
module, so that repeating the command resumes. For a clean build start without
the directory build/.

Some modules need much memory. The script starts a module only if the sum of
the listed amounts stays below MEMORY gigabytes (environment variable, 90 if it
is not set).
"""
import concurrent.futures, graphlib, hashlib, json, os, subprocess, sys, threading, time
from pathlib import Path

root = Path(__file__).resolve().parent
base = Path(os.environ.get('V14', root.parent / 'Witsenhausen-v14')).resolve()
base24 = Path(os.environ.get('V24', root.parent / 'Witsenhausen-v14-24-decimals')).resolve() / 'build'
out = root / 'build'
logs = root / 'build_logs'
data = json.loads((root / 'modules.json').read_text())
entries = [line.split('\t') for line in (root / 'results.tsv').read_text().splitlines()]
folder = {'v14': base / 'src', 'src': root / 'src'}
# Memory in GB, by the beginning of the name. Every other module is counted with 5.
NEEDS = {'MidbUEdge': 27, 'MidbEdge': 23, 'MidbTab': 13}
LIMIT = float(os.environ.get('MEMORY', 90))
STANDARD = {'propext', 'Classical.choice', 'Quot.sound'}

if len(sys.argv) < 3:
    raise SystemExit(__doc__)
env = os.environ.copy()
env['LEAN_NUM_THREADS'] = '1'
env['LEAN_PATH'] = os.pathsep.join(
    [str(out), str(base24)] + [str((base / p).resolve()) for p in env.get('LEAN_PATH', '').split(os.pathsep) if p])
LEAN = ['lean', '-j1', '-t0', '-s262144']


def sha(p):
    h = hashlib.sha256()
    with open(p, 'rb') as f:
        for b in iter(lambda: f.read(1 << 22), b''):
            h.update(b)
    return h.hexdigest()


def closure(names):
    wanted, stack = set(names), list(names)
    while stack:
        for parent in data[stack.pop()]['imports']:
            if parent not in wanted:
                wanted.add(parent)
                stack.append(parent)
    return {m: data[m]['imports'] for m in sorted(wanted)}


def need(m):
    return min(LIMIT, max([5] + [g for p, g in NEEDS.items() if m.startswith(p)]))


def check_sources(deps):
    own = [m for m in deps if data[m]['source'] != '24']
    for m in own:
        p = folder[data[m]['source']] / (m + '.lean')
        if not p.exists():
            raise SystemExit('No source of ' + m)
        if sha(p) != data[m]['sha256']:
            raise SystemExit('Source hash mismatch in ' + m)
    print('Validated source hashes for', len(own), 'modules', flush=True)


def check_base(deps):
    """The objects of the second archive must have the listed hash, or the hash of their stamp if none is listed."""
    out.mkdir(exist_ok=True)
    seen, cache = set(), out / 'base.checked'
    if cache.exists():
        seen = set(cache.read_text().splitlines())

    def one(m):
        p = base24 / (m + '.olean')
        if not p.exists():
            return m, 'missing', ''
        s = p.stat()
        key = '%s %d %d' % (m, s.st_size, s.st_mtime_ns)
        if key in seen:
            return m, 'ok', key
        want = data[m]['object_sha256'] or (base24 / (m + '.sha256')).read_text()
        return m, 'ok' if sha(p) == want else 'different', key

    names = [m for m in deps if data[m]['source'] == '24']
    with concurrent.futures.ThreadPoolExecutor(8) as pool:
        rows = list(pool.map(one, names))
    for m, status, _ in rows:
        if status != 'ok':
            raise SystemExit('Object %s in %s: %s. Build the second archive first, see the head of this file.' % (status, base24, m))
    cache.write_text(''.join(k + '\n' for _, _, k in rows))
    print('Validated object hashes for', len(names), 'modules of the second archive', flush=True)


def lean_version():
    if 'version 4.19.0,' not in subprocess.check_output(['lean', '--version'], env=env, text=True):
        raise SystemExit('Expected Lean 4.19.0')


def compile_one(m):
    obj, stamp, part = (out / (m + e) for e in ('.olean', '.sha256', '.part'))
    if obj.exists() and stamp.exists() and sha(obj) == stamp.read_text():
        return 'skipped', 0.0, ''
    start = time.time()
    r = subprocess.run(LEAN + ['--root=.', '-o', str(part), m + '.lean'], env=env, cwd=folder[data[m]['source']],
                       stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
    if r.stdout:
        (logs / (m + '.log')).write_text(r.stdout)
    if r.returncode != 0 or 'declaration uses' in r.stdout:
        return 'failed', time.time() - start, r.stdout
    digest = sha(part)
    part.replace(obj)
    stamp.write_text(digest)
    return 'built', time.time() - start, r.stdout


def build(deps, workers):
    deps = {m: [d for d in deps[m] if data[d]['source'] != '24'] for m in deps if data[m]['source'] != '24'}
    out.mkdir(exist_ok=True)
    logs.mkdir(exist_ok=True)
    order = graphlib.TopologicalSorter(deps)
    order.prepare()
    cond = threading.Condition()
    ready, running, failed = [], set(), []
    count = {'built': 0, 'skipped': 0}
    t0 = time.time()

    def take():
        """A module that may start now, or None."""
        free = LIMIT - sum(need(m) for m in running)
        for m in sorted(ready, key=need, reverse=True):
            if need(m) <= free:
                ready.remove(m)
                return m
        return None

    def worker():
        while True:
            with cond:
                while True:
                    ready.extend(order.get_ready())
                    if failed or not order.is_active():
                        cond.notify_all()
                        return
                    m = take()
                    if m is not None:
                        break
                    cond.wait()
                running.add(m)
            status, seconds, text = compile_one(m)
            with cond:
                running.discard(m)
                if status == 'failed':
                    failed.append((m, text))
                else:
                    count[status] += 1
                    order.done(m)
                    if status == 'built':
                        with open(logs / 'times.tsv', 'a') as f:
                            f.write('%s\t%.1f\t%d\n' % (m, seconds, (out / (m + '.olean')).stat().st_size))
                        print('%d/%d %s %.1fs elapsed=%.0fs' % (sum(count.values()), len(deps), m, seconds,
                                                                time.time() - t0), flush=True)
                cond.notify_all()

    threads = [threading.Thread(target=worker) for _ in range(workers)]
    for t in threads:
        t.start()
    for t in threads:
        t.join()
    if failed:
        raise SystemExit('FAILED %s\n%s' % (failed[0][0], failed[0][1][-4000:]))
    print('DONE built=%d skipped=%d of %d in %.0fs' % (count['built'], count['skipped'], len(deps), time.time() - t0),
          flush=True)


def report(selected, workers):
    """Print types and axioms, label by label. One run of Lean takes 20 declarations, and `workers` runs go on at the
    same time. Fails if an axiom is not one of the three standard ones."""
    def part(job):
        i, rows = job
        check = out / ('InspectResult%d.lean' % i)
        check.write_text(''.join('import %s\n' % m for m in dict.fromkeys(e[1] for e in rows)) + ''.join(
            '#check %s\n#print axioms %s\n' % (e[2], e[2]) for e in rows))
        return subprocess.run(LEAN + [str(check)], env=env, cwd=root, check=True, stdout=subprocess.PIPE, text=True).stdout

    for label in dict.fromkeys(e[0] for e in selected):
        rows = [e for e in entries if e[0] == label]
        with concurrent.futures.ThreadPoolExecutor(workers) as pool:
            text = ''.join(pool.map(part, [(i, rows[i:i + 20]) for i in range(0, len(rows), 20)]))
        print(label + '\n' + text, flush=True)
        found = text.split('depends on axioms: [')[1:]
        if len(found) + text.count('does not depend on any axioms') != len(rows) or any(set(x[:x.index(']')].replace(',', ' ').split()) - STANDARD for x in found):
            raise SystemExit('Unexpected axioms under label ' + label)


def main():
    if sys.argv[1] == 'inspect':
        lean_version()
        sys.exit(subprocess.run(LEAN + [str(Path(sys.argv[2]).resolve())], env=env, cwd=root).returncode)
    args = set(sys.argv[2:])
    known = {e[0] for e in entries}
    extra = {a[1:] for a in args if a.startswith('+')}
    labels = known if 'all' in args else {a for a in args if not a.startswith('+')}
    if labels - known or extra - set(data):
        raise SystemExit('Use labels from results.tsv, all or +Module: ' + ' '.join(sorted(known)))
    selected = [e for e in entries if e[0] in labels]
    deps = closure(set(data) if 'all' in args else {e[1] for e in selected} | extra)
    check_sources(deps)
    check_base(deps)
    if sys.argv[1] != 'inventory':
        lean_version()
        build(deps, int(sys.argv[1]))
        report(selected, int(sys.argv[1]))


if __name__ == '__main__':
    main()
