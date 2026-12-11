"""Helpers for feature patches (features/<name>/patch.py).

Every helper fails the build (SystemExit) when its target isn't found, so a feature can't
silently stop applying after an upstream change. Paths are relative to the apktool project
(work/app), e.g. 'smali/com/samsung/musicplus/player/FullPlayerView.smali' or
'res/values/colors.xml'.
"""
import glob
import os
import re
import sys

_app = None


def init(app):
    global _app
    _app = app


def path(rel):
    return os.path.join(_app, rel)


def read(rel):
    with open(path(rel), encoding='utf-8') as f:
        return f.read()


def write(rel, text):
    with open(path(rel), 'w', encoding='utf-8') as f:
        f.write(text)


def fail(msg):
    sys.exit(f'feature patch failed: {msg}')


def replace_once(rel, old, new):
    """Replace text that must occur exactly once in the file."""
    s = read(rel)
    n = s.count(old)
    if n != 1:
        fail(f'{rel}: expected 1 match, found {n}: {old[:80]!r}')
    write(rel, s.replace(old, new))


def replace_all(pattern, old, new, regex=False):
    """Replace in every file matching a glob (e.g. 'res/values*/styles.xml'); returns the count.
    Fails if nothing matched at all."""
    total = 0
    for p in sorted(glob.glob(path(pattern))):
        with open(p, encoding='utf-8') as f:
            s = f.read()
        s2, n = (re.subn(old, new, s) if regex else (s.replace(old, new), s.count(old)))
        if n:
            with open(p, 'w', encoding='utf-8') as f:
                f.write(s2)
        total += n
    if not total:
        fail(f'{pattern}: no match for {old!r}')
    return total


def set_resource(kind, name, value, qualifiers=('',)):
    """Change an existing <color>/<dimen>/<string>/... value. qualifiers: values folder suffixes
    to change (default: just res/values); every folder that defines it must be listed or it
    keeps its old value there."""
    for q in qualifiers:
        rel = f'res/values{q}/{kind}s.xml'
        s = read(rel)
        pat = re.compile(rf'(<{kind} name="{re.escape(name)}">)[^<]*(</{kind}>)')
        if not pat.search(s):
            fail(f'{rel}: no {kind} named {name}')
        write(rel, pat.sub(lambda m: m.group(1) + value + m.group(2), s, count=1))


def insert_at_method_start(rel, method_header, smali):
    """Insert smali right after the .prologue of the method whose .method line is given exactly."""
    s = read(rel)
    i = s.find(method_header + '\n')
    if i < 0:
        fail(f'{rel}: method not found: {method_header}')
    j = s.find('    .prologue\n', i)
    end = s.find('.end method', i)
    if j < 0 or j > end:
        fail(f'{rel}: no .prologue in {method_header}')
    j += len('    .prologue\n')
    write(rel, s[:j] + smali + '\n' + s[j:])
