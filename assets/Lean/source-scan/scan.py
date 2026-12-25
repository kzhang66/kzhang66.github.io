"""Scan the Lean sources of one of the three archives for constructs that bypass
the kernel or can change what a statement means.

Usage, from the directory that contains the extracted archives:

    python3 source-scan/scan.py Witsenhausen-v14 > source-scan/scan.out
    python3 source-scan/scan.py Witsenhausen-v14-24-decimals > 24-decimals/scan.out
    python3 source-scan/scan.py Witsenhausen-v14-appendix > appendix/scan.out

It reads the modules whose source is in the folder src of the archive. For the
two later archives, modules.json also lists modules of the other archives, and
the generated modules of the archive for Theorem 6.1. The program uses only the Python standard library and does not run Lean. It first
checks every source file against the SHA-256 recorded in modules.json. It then
removes comments and string literals and searches the remaining text.
"""
import collections
import hashlib
import json
import pathlib
import re
import sys

root = pathlib.Path(sys.argv[1])
src = root / 'src'
modules = json.loads((root / 'modules.json').read_text())
names = sorted(m for m, x in modules.items() if x.get('source', 'src') == 'src')


def sha256(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def strip(text, keep_strings=False):
    """Remove comments (nested block comments included) and, unless keep_strings
    is set, string literals. Line breaks are kept, so line numbers still agree."""
    out, i, n, depth = [], 0, len(text), 0
    while i < n:
        if text.startswith('/-', i):
            depth += 1
            i += 2
        elif depth > 0:
            if text.startswith('-/', i):
                depth -= 1
                i += 2
            else:
                if text[i] == '\n':
                    out.append('\n')
                i += 1
        elif text.startswith('--', i):
            j = text.find('\n', i)
            i = n if j < 0 else j
        elif text[i] == '"':
            j = i + 1
            while j < n and text[j] != '"':
                j += 2 if text[j] == '\\' else 1
            out.append(text[i:j + 1] if keep_strings else '""')
            i = j + 1
        else:
            out.append(text[i])
            i += 1
    return ''.join(out)


def line_of(text, pos):
    return text.count('\n', 0, pos) + 1


# 1. The sources are those of the published archive.
mismatched = [m for m in names if sha256(src / (m + '.lean')) != modules[m]['sha256']]
unlisted = sorted(p.stem for p in src.glob('*.lean') if p.stem not in modules)
raw = {m: (src / (m + '.lean')).read_text(encoding='utf-8') for m in names}
code = {m: strip(t) for m, t in raw.items()}
code_with_strings = {m: strip(t, keep_strings=True) for m, t in raw.items()}

print('Source scan of the Lean archive', root.resolve().name)
print()
print(f'Modules with their source in this archive: {len(names)}')
print(f'Source files whose SHA-256 differs from modules.json: {len(mismatched)}')
print(f'Source files not listed in modules.json: {len(unlisted)}')
for m in mismatched + unlisted:
    print('  ', m)

# 2. Constructs that bypass the kernel or change what a statement means.
LINE = r'(?m)^[ \t]*'
ATTR = r'(?:@\[[^\]\n]*\][ \t]*)?'
MODS = r'(?:(?:private|protected|noncomputable|local|scoped)[ \t]+)*'
CHECKS = [
    ('axiom declarations',
     LINE + ATTR + MODS + r'axiom\b'),
    ('sorry or admit',
     r'\b(?:sorry|admit)\b'),
    ('native_decide, decide +native, ofReduceBool, ofReduceNat or trustCompiler',
     r'\bnative_decide\b|\bdecide[ \t]*\+[ \t]*native\b|\bofReduce(?:Bool|Nat)\b|\btrustCompiler\b'),
    ('implemented_by or extern',
     r'\bimplemented_by\b|@\[[^\]\n]*\bextern\b'),
    ('unsafe',
     r'\bunsafe\b'),
    ('kernel options or unchecked declarations',
     r'\bskipKernelTC\b|\baddDeclWithoutChecking\b|\baddDeclCore\b|\bKernel\.Environment\b'),
    ('run_cmd, run_elab, run_meta, #eval or initialize',
     LINE + r'(?:run_cmd|run_elab|run_meta|#eval|initialize|builtin_initialize)\b'),
    ('notation, notation3, infix, infixl, infixr, prefix, postfix or binder_predicate',
     LINE + MODS + ATTR + MODS
     + r'(?:notation3|notation|infixl|infixr|infix|prefix|postfix|binder_predicate)\b'),
    ('syntax, declare_syntax_cat, macro, macro_rules or elab_rules',
     LINE + MODS + ATTR + MODS + r'(?:syntax|declare_syntax_cat|macro_rules|macro|elab_rules)\b'),
    ('term_elab, command_elab, tactic, macro, delab or app_unexpander attributes',
     r'@\[[^\]\n]*\b(?:term_elab|command_elab|tactic|macro|delab|app_unexpander)\b'),
    ('pretty-printer options (set_option pp.*)',
     r'\bset_option[ \t]+pp\.'),
    ('instance attributes (attribute [instance], @[instance], @[default_instance])',
     r'\battribute[ \t]*\[[^\]\n]*\binstance\b|@\[[^\]\n]*\b(?:instance|default_instance)\b'),
    ('unification hints',
     r'\bunif_hint\b'),
    ('export or renaming',
     LINE + r'export\b|\brenaming\b'),
    ('opaque declarations',
     LINE + ATTR + MODS + r'opaque\b'),
    ('Float',
     r'\bFloat\b'),
    ('type aliases of ℕ, ℤ, ℚ or ℝ',
     LINE + ATTR + MODS + r'(?:abbrev|def)[ \t]+\S+[ \t]*(?::[ \t]*Type\S*[ \t]*)?:=[ \t]*'
     r'(?:ℕ|ℤ|ℚ|ℝ|Nat|Int|Rat|Real|NNReal|ENNReal|ℝ≥0∞|ℝ≥0)[ \t]*$'),
]
print()
print('Constructs that bypass the kernel or change what a statement means')
total = 0
for label, pattern in CHECKS:
    regex = re.compile(pattern)
    hits = [(m, line_of(t, x.start())) for m in names for t in [code[m]] for x in regex.finditer(t)]
    total += len(hits)
    print(f'  {len(hits):6d}  {label}')
    for m, ln in hits:
        print(f'          {m}.lean:{ln}')

# 3. Instances.
INSTANCE = re.compile(LINE + ATTR + MODS + r'instance\b')
OPEN, CLOSE = '([{⦃⟨', ')]}⦄⟩'


def header(text, start):
    """Return the class and the target of the instance declared at text[start:]."""
    depth, colon, i = 0, None, start
    while i < len(text):
        c = text[i]
        if c in OPEN:
            depth += 1
        elif c in CLOSE:
            depth -= 1
        elif depth == 0 and text.startswith(':=', i):
            break
        elif depth == 0 and re.match(r'\bwhere\b', text[i:i + 6]) and text[i - 1] in ' \n':
            break
        elif depth == 0 and c == ':' and colon is None:
            colon = i
        i += 1
    target = ' '.join(text[colon + 1:i].split())
    return target.split(' ')[0], target


declared = {}
for m in names:
    for x in re.finditer(LINE + ATTR + MODS + r'(?:structure|inductive|class)[ \t]+([^\s(:{\[]+)', code[m]):
        declared.setdefault(x.group(1), m)

PROP_CLASSES = {'IsProbabilityMeasure', 'IsFiniteMeasure', 'NoAtoms', 'SigmaFinite',
                'FirstCountableTopology', 'Fact', 'Nonempty'}
instances = []
for m in names:
    for x in INSTANCE.finditer(code[m]):
        cls, target = header(code[m], x.end())
        instances.append((m, line_of(code[m], x.start()), cls, target))
by_class = collections.Counter(cls for _, _, cls, _ in instances)
print()
print(f'Instance declarations: {len(instances)}')
for cls, count in sorted(by_class.items(), key=lambda kv: (-kv[1], kv[0])):
    kind = ('decision procedure' if cls.startswith('Decidable')
            else 'Prop-valued class' if cls in PROP_CLASSES else 'other')
    print(f'  {count:6d}  {cls}  ({kind})')
others = [i for i in instances if not i[2].startswith('Decidable') and i[2] not in PROP_CLASSES]
print('  Instances of other classes, with the type they are declared on:')
for m, ln, cls, target in others:
    head = target.split(' ')[1] if len(target.split(' ')) > 1 else ''
    where = declared.get(head)
    note = f'structure declared in {where}.lean' if where else 'not a structure of the project'
    print(f'          {m}.lean:{ln}  {target}  [{note}]')

# 4. Custom term elaborators.
ELAB = re.compile(LINE + r'elab[ \t]+"([^"\n]+)"[ \t]*:[ \t]*term[ \t]*=>')
FORBIDDEN = re.compile(r'Environment|addDecl|modifyEnv|setEnv|\bIO\b|evalExpr|unsafe')
elabs = []
for m in names:
    t = code_with_strings[m]
    for x in ELAB.finditer(t):
        end = t.find('\n\n', x.end())
        body = t[x.end(): len(t) if end < 0 else end]
        elabs.append((m, line_of(t, x.start()), x.group(1), body))
print()
print(f'Custom term elaborators: {len(elabs)}')
uses = collections.defaultdict(list)
tokens = {tok for _, _, tok, _ in elabs}
for m in names:
    t = code[m]
    for tok in tokens.intersection(re.findall(r"[\w.']+", t)):
        regex = re.compile(r"(?<![\w.'])" + re.escape(tok) + r"(?![\w.'])")
        for x in regex.finditer(t):
            start = t.rfind('\n', 0, x.start()) + 1
            end = t.find('\n', x.start())
            uses[tok].append((m, t[start: len(t) if end < 0 else end].strip()))
literal_only = sum('mkRawNatLit' in body and not FORBIDDEN.search(body) for *_, body in elabs)
single_def = 0
for m, ln, tok, body in elabs:
    u = uses[tok]
    if len(u) == 1 and u[0][0] == m and re.match(
            r'(?:noncomputable[ \t]+)?def[ \t]+\S+[^\n]*:=[ \t]*' + re.escape(tok) + r'$', u[0][1]):
        single_def += 1
print(f'  {literal_only:6d}  return a natural-number literal (Lean.mkRawNatLit) and use no other meta-level operation')
print(f'  {single_def:6d}  are used exactly once, as the body of a definition in the same file')
for m, ln, tok, body in elabs:
    print(f'          {m}.lean:{ln}  {tok}')
ANY_ELAB = re.compile(LINE + ATTR + MODS + r'elab\b[^\n]*')
listed = {(m, ln) for m, ln, _, _ in elabs}
other_elabs = [(m, line_of(t, x.start()), x.group(0).strip()) for m in names for t in [code_with_strings[m]]
               for x in ANY_ELAB.finditer(t) if (m, line_of(t, x.start())) not in listed]
print(f'Other elab declarations: {len(other_elabs)}')
for m, ln, text in other_elabs:
    print(f'          {m}.lean:{ln}  {text}')

# 5. Options and imports, for reference.
options = collections.Counter(x.group(1) for t in code.values()
                              for x in re.finditer(r'\bset_option[ \t]+([\w.]+)', t))
print()
print('Options set in the sources')
for opt, count in sorted(options.items(), key=lambda kv: (-kv[1], kv[0])):
    print(f'  {count:6d}  {opt}')
roots = collections.Counter()
for t in code.values():
    for x in re.finditer(LINE + r'import[ \t]+([\w.]+)', t):
        mod = x.group(1)
        roots['project modules' if mod in modules else mod.split('.')[0]] += 1
print()
print('Imports')
for r, count in sorted(roots.items(), key=lambda kv: (-kv[1], kv[0])):
    print(f'  {count:6d}  {r}')

print()
ok = not mismatched and not unlisted and not other_elabs and total == 0 and literal_only == single_def == len(elabs) and all(
    declared.get(t.split(' ')[1] if len(t.split(' ')) > 1 else '') for *_, t in others)
print('Result:', 'PASS' if ok else 'see the findings above')
