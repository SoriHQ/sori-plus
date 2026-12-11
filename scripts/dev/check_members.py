#!/usr/bin/env python3
"""List method/field references in smali that don't exist in the public SDK (android.jar)."""
import os, re, subprocess, sys
from collections import defaultdict

smali_dir, jar = sys.argv[1], sys.argv[2]

app_classes = set()
refs = defaultdict(set)  # class -> {member}
ref_re = re.compile(r'L([\w$/]+);->([\w$<>]+)(\([^)]*\)\S+|:\S+)')
for root, _, files in os.walk(smali_dir):
    for f in files:
        if not f.endswith('.smali'):
            continue
        p = os.path.join(root, f)
        app_classes.add(os.path.relpath(p, smali_dir)[:-6])
        with open(p, encoding='utf-8', errors='replace') as fh:
            for line in fh:
                for m in ref_re.finditer(line):
                    refs[m.group(1)].add(m.group(2) + m.group(3))

sdk = set(subprocess.run(['unzip', '-Z1', jar], capture_output=True, text=True).stdout.split())
sdk = {c[:-6] for c in sdk if c.endswith('.class')}

# javap all needed SDK classes (plus supertypes, iteratively)
info = {}  # cls -> (supers, members)
def javap(classes):
    classes = [c for c in classes if c in sdk and c not in info]
    for i in range(0, len(classes), 200):
        chunk = classes[i:i + 200]
        out = subprocess.run(['javap', '-p', '-s', '-cp', jar] + [c.replace('/', '.') for c in chunk],
                             capture_output=True, text=True).stdout
        cur = None
        pending = None
        for line in out.splitlines():
            m = re.match(r'^(?:[\w ]+ )?(?:class|interface) ([\w.$]+)(?:<.*?>)?(?: extends ([\w.$, <>?]+?))?(?: implements ([\w.$, <>?]+))? \{', line)
            if m:
                cur = m.group(1).replace('.', '/')
                sup = []
                for g in (m.group(2), m.group(3)):
                    if g:
                        g = re.sub(r'<[^<>]*>', '', re.sub(r'<[^<>]*>', '', g))
                        sup += [s.strip().replace('.', '/') for s in g.split(',') if s.strip()]
                # nested classes: javap prints Outer$Inner with '.'? it prints with $ already
                info[cur] = (sup or ['java/lang/Object'] if cur != 'java/lang/Object' else [], set())
                continue
            s = line.strip()
            if s.startswith('descriptor:') and cur and pending:
                desc = s.split(':', 1)[1].strip()
                name = pending
                if desc.startswith('('):
                    info[cur][1].add(name + desc)
                else:
                    info[cur][1].add(name + ':' + desc)
                pending = None
                continue
            if cur and s.endswith(';') and not s.startswith('descriptor'):
                decl = s[:-1]
                decl = re.sub(r' throws .*$', '', decl)
                if '(' in decl:
                    name = decl.split('(')[0].split()[-1]
                    if name.replace('.', '/') == cur or name == cur.split('/')[-1].replace('$', '.'):
                        name = '<init>'
                    elif '.' in name:
                        name = '<init>'
                    pending = name
                elif decl.startswith('static {}'):
                    pending = None
                else:
                    pending = decl.split()[-1].split('=')[0].strip()

todo = [c for c in refs if c in sdk and c not in app_classes]
while todo:
    javap(todo)
    nxt = set()
    for c in todo:
        for s in info.get(c, ([], set()))[0]:
            if s in sdk and s not in info:
                nxt.add(s)
    todo = list(nxt)

def has(cls, member, seen=None):
    seen = seen or set()
    if cls in seen or cls not in info:
        return False
    seen.add(cls)
    sup, mem = info[cls]
    if member in mem:
        return True
    return any(has(s, member, seen) for s in sup + (['java/lang/Object'] if cls != 'java/lang/Object' else []))

def app_super_chain(cls):
    """For app classes, find SDK ancestor (smali .super) to resolve inherited members."""
    out = []
    p = os.path.join(smali_dir, cls + '.smali')
    try:
        with open(p) as fh:
            for line in fh:
                if line.startswith('.super') or line.startswith('.implements'):
                    out.append(line.split()[1][1:-1])
    except FileNotFoundError:
        pass
    return out

missing = []
for cls, members in sorted(refs.items()):
    if cls in app_classes:
        continue  # checked via chain below only for SDK-declared ones; skip app-owned
    if cls not in sdk:
        for m in sorted(members):
            missing.append(f'NOCLASS L{cls};->{m}')
        continue
    for m in sorted(members):
        if m.startswith('clone()') or m.startswith('values()'):
            continue
        if not has(cls, m):
            missing.append(f'L{cls};->{m}')

# members invoked on app classes that resolve to SDK ancestors
for cls, members in sorted(refs.items()):
    if cls not in app_classes:
        continue
    own = set()
    with open(os.path.join(smali_dir, cls + '.smali'), errors='replace') as fh:
        for line in fh:
            mm = re.match(r'^\.(method|field) .*?([\w$<>]+)(\([^)]*\)\S+|:\S+?)(?: = .*)?$', line.strip())
            if mm:
                own.add(mm.group(2) + mm.group(3))
    for m in members:
        if m in own:
            continue
        # walk app chain to SDK
        stack, ok, seen = [cls], False, set()
        reached_sdk = False
        while stack and not ok:
            c = stack.pop()
            if c in seen:
                continue
            seen.add(c)
            if c in app_classes:
                with open(os.path.join(smali_dir, c + '.smali'), errors='replace') as fh:
                    for line in fh:
                        mm = re.match(r'^\.(method|field) .*?([\w$<>]+)(\([^)]*\)\S+|:\S+?)(?: = .*)?$', line.strip())
                        if mm and mm.group(2) + mm.group(3) == m:
                            ok = True
                stack += app_super_chain(c)
            elif c in sdk:
                javap([c])
                reached_sdk = True
                if has(c, m):
                    ok = True
        if not ok and reached_sdk:
            missing.append(f'(via app L{cls};) {m}')

for m in missing:
    print(m)
