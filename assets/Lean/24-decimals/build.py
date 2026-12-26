#!/usr/bin/env python3
"""Build Theorem 6.1 and the statements of Appendix E from source, in dependency order.

Run it with the environment that Lake provides for the v14 archive, from the
directory that contains Witsenhausen-v14 and Witsenhausen-v14-24-decimals:

    cd Witsenhausen-v14
    lake env python3 ../Witsenhausen-v14-24-decimals/build.py inventory LABEL [LABEL ...]
    lake env python3 ../Witsenhausen-v14-24-decimals/build.py WORKERS LABEL [LABEL ...] [+Module ...]
    lake env python3 ../Witsenhausen-v14-24-decimals/build.py inspect FILE.lean

LABEL is a label of results.tsv in this directory, or `all`. +Module adds a
module that is not a label. The first form only compares the hashes of the
sources with modules.json. The second form compiles every module once all its
imports are finished and then prints the types and the axioms of the declarations
of the labels. The third form runs lean on one inspection file.

Each module is compiled with

    lean --root=. -j1 -t0 -s262144 -o build/<M>.olean <M>.lean

in the directory of its source. The field `source` of modules.json gives this
directory: `v14` is ../Witsenhausen-v14/src, `src` is src, and `e19` and `l12`
are generated/, which generate.py fills. The objects go to build/ in this
directory. The build directory of the v14 archive is neither read nor changed.
A stamp <M>.sha256 marks a finished module, so that repeating the command
resumes. It holds the hashes of the object, of the source and of the stamps of
the imports, and the object is used again only if all of them agree. An object
without such a stamp is used only if it and its imports have the object hashes
in modules.json. After changing Lean or Mathlib, and for a clean build, start
without the directory build/. The exit status is 0 only if every module was
built or found finished and the axioms of all labels are as expected.
"""
import graphlib, hashlib, json, os, subprocess, sys, threading, time, traceback
from pathlib import Path

root = Path(__file__).resolve().parent
base = Path(os.environ.get('V14', root.parent / 'Witsenhausen-v14')).resolve()
out = root / 'build'
logs = root / 'build_logs'
data = json.loads((root / 'modules.json').read_text())
entries = [line.split('\t') for line in (root / 'results.tsv').read_text().splitlines()]
folder = {'v14': base / 'src', 'src': root / 'src', 'e19': root / 'generated', 'l12': root / 'generated'}
# These modules need about 40 GB of memory or more and are compiled while no other module runs.
ALONE = {'CP81ArcLedger', 'V14InnerDone', 'AuD', 'E24LiteralCost', 'E24LiteralPath', 'E24Literal', 'E24LiteralOrder'}
STANDARD = {'propext', 'Classical.choice', 'Quot.sound'}

if len(sys.argv) < 3:
    raise SystemExit(__doc__)
env = os.environ.copy()
env['LEAN_NUM_THREADS'] = '1'
env['LEAN_PATH'] = os.pathsep.join(
    [str(out)] + [str((base / p).resolve()) for p in env.get('LEAN_PATH', '').split(os.pathsep) if p])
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


def check_sources(deps):
    for m in deps:
        p = folder[data[m]['source']] / (m + '.lean')
        if not p.exists():
            raise SystemExit('No source of %s. Run generate.py %s first.' % (m, data[m]['source'])
                             if data[m]['source'] in ('e19', 'l12') else 'No source of ' + m)
        if sha(p) != data[m]['sha256']:
            raise SystemExit('Source hash mismatch in ' + m)
    print('Validated source hashes for', len(deps), 'modules', flush=True)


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
    if data[m].get('object_sha256') in (None, digest) and listed.issuperset(data[m]['imports']):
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
        if len(found.split()) > 1 or digest != data[m].get('object_sha256') or not listed.issuperset(data[m]['imports']):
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
        if ALONE & running:
            return None
        for m in ready:
            if m not in ALONE or not running:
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


def report(selected):
    """Print types and axioms, label by label. Fails if an axiom is not one of the three standard ones."""
    for label in dict.fromkeys(e[0] for e in selected):
        rows = [e for e in entries if e[0] == label]
        check = out / 'InspectResult.lean'
        check.write_text(''.join('import %s\n' % m for m in dict.fromkeys(e[1] for e in rows)) + ''.join(
            '#check Wits.Gaussian.%s\n#print axioms Wits.Gaussian.%s\n' % (e[2], e[2]) for e in rows))
        text = subprocess.run(LEAN + [str(check)], env=env, cwd=root, check=True, stdout=subprocess.PIPE, text=True).stdout
        print(label + '\n' + text, flush=True)
        found = text.split('depends on axioms: [')[1:]
        if len(found) != len(rows) or any(set(x[:x.index(']')].replace(',', ' ').split()) - STANDARD for x in found):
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
    if sys.argv[1] != 'inventory':
        lean_version()
        build(deps, int(sys.argv[1]))
        report(selected)


if __name__ == '__main__':
    main()
