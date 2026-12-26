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
module, so that repeating the command resumes. It holds the hashes of the
object, of the source and of the stamps of the imports, and the object is used
again only if all of them agree. An object without such a stamp is used only if
it and its imports have the object hashes in modules.json. After changing Lean
or Mathlib, and for a clean build, start without the directory build/. The exit
status is 0 only if every module was built or found finished and the axioms of
all labels are as expected.

Some modules need much memory. The script starts a module only if the sum of
the listed amounts stays below MEMORY gigabytes (environment variable, 90 if it
is not set).
"""
import concurrent.futures, graphlib, hashlib, json, os, subprocess, sys, threading, time, traceback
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
state = {}      # finished module -> hash of its stamp
listed = set()  # finished modules whose object and imports have the hashes in modules.json, where these list one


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
    """The objects of the second archive must have the hashes listed in modules.json."""
    def one(m):
        p = base24 / (m + '.olean')
        return 'missing' if not p.exists() else 'ok' if sha(p) == data[m]['object_sha256'] else 'different'

    names = [m for m in deps if data[m]['source'] == '24']
    with concurrent.futures.ThreadPoolExecutor(8) as pool:
        for m, status in zip(names, pool.map(one, names)):
            if status != 'ok':
                raise SystemExit('Object %s in %s: %s. Build the second archive first, see the head of this file.' % (status, base24, m))
    for m in graphlib.TopologicalSorter({m: data[m]['imports'] for m in names}).static_order():
        settle(m, data[m]['object_sha256'], record(m, data[m]['object_sha256']))
        (out / (m + '.olean')).unlink(missing_ok=True)  # it would hide the object of the second archive
    print('Validated object hashes for', len(names), 'modules of the second archive', flush=True)


def lean_version():
    if 'version 4.19.0,' not in subprocess.check_output(['lean', '--version'], env=env, text=True):
        raise SystemExit('Expected Lean 4.19.0')


def record(m, digest):
    """Text of the stamp of m: the hashes of its object, of its source and of the stamps of its imports."""
    rows = [(digest, m + '.olean'), (data[m]['sha256'], m + '.lean')] + [(state[d], d + '.sha256') for d in data[m]['imports']]
    return ''.join('%s  %s\n' % row for row in rows)


def settle(m, digest, text):
    """Note that the object of m is finished."""
    state[m] = hashlib.sha256(text.encode()).hexdigest()
    if data[m]['object_sha256'] in (None, digest) and listed.issuperset(data[m]['imports']):
        listed.add(m)


def write_stamp(m, text):
    part = out / (m + '.sha256.part')
    part.write_text(text)
    part.replace(out / (m + '.sha256'))


def finished(m):
    """Is there an object of m that was made from the present source and the present imports?"""
    obj, stamp = out / (m + '.olean'), out / (m + '.sha256')
    if not obj.exists():
        return False
    digest = sha(obj)
    text = record(m, digest)
    found = stamp.read_text() if stamp.exists() else ''
    if found != text:
        # An object without such a stamp counts only if it and all its imports have the object hashes in modules.json.
        if len(found.split()) > 1 or digest != data[m]['object_sha256'] or not listed.issuperset(data[m]['imports']):
            return False
        write_stamp(m, text)
    settle(m, digest, text)
    return True


def compile_one(m):
    if finished(m):
        return 'skipped', 0.0, ''
    obj, part = out / (m + '.olean'), out / (m + '.part')
    for p in (obj, out / (m + '.sha256'), part):
        p.unlink(missing_ok=True)
    source = folder[data[m]['source']] / (m + '.lean')
    start = time.time()
    r = subprocess.run(LEAN + ['--root=.', '-o', str(part), source.name], env=env, cwd=source.parent,
                       stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
    if r.stdout:
        (logs / (m + '.log')).write_text(r.stdout)
    if r.returncode != 0 or 'declaration uses' in r.stdout:
        return 'failed', time.time() - start, r.stdout or 'lean ended with status %d' % r.returncode
    if sha(source) != data[m]['sha256']:
        return 'failed', time.time() - start, 'The source changed during the build.'
    digest = sha(part)
    text = record(m, digest)
    part.replace(obj)
    write_stamp(m, text)
    settle(m, digest, text)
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

    def guarded():
        """An error in a worker counts as a failure of the build."""
        try:
            worker()
        except BaseException:
            with cond:
                failed.append(('in a worker', traceback.format_exc()))
                cond.notify_all()

    threads = [threading.Thread(target=guarded) for _ in range(workers)]
    for t in threads:
        t.start()
    for t in threads:
        t.join()
    if failed:
        raise SystemExit('FAILED %s\n%s' % (failed[0][0], failed[0][1][-4000:]))
    if sum(count.values()) != len(deps) or not state.keys() >= deps.keys():
        raise SystemExit('FAILED only %d of %d modules are finished' % (sum(count.values()), len(deps)))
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
    if sys.argv[1] != 'inventory' and not (sys.argv[1].isdecimal() and int(sys.argv[1]) > 0):
        raise SystemExit('The number of workers must be at least 1')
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
