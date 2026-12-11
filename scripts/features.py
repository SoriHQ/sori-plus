#!/usr/bin/env python3
"""Apply the features listed in features/enabled.txt to the apktool project.

    features.py <work/app> [--java-dirs]

A feature is a folder features/<name>/ with any of:
  res/       files copied over work/app/res (new files, or whole-file replacements)
  java/      Java sources compiled into the app together with the shim
  patch.py   defines apply(lib); lib is scripts/patch/lib.py, already pointed at work/app

With --java-dirs, only print the java/ folders of enabled features (used by build.sh).
"""
import importlib.util
import os
import shutil
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
FEATURES = os.path.join(ROOT, 'features')
sys.path.insert(0, os.path.join(ROOT, 'scripts', 'patch'))
import lib  # noqa: E402


def enabled():
    names = []
    with open(os.path.join(FEATURES, 'enabled.txt'), encoding='utf-8') as f:
        for line in f:
            name = line.split('#', 1)[0].strip()
            if not name:
                continue
            if not os.path.isdir(os.path.join(FEATURES, name)):
                sys.exit(f'features/enabled.txt: no folder features/{name}')
            names.append(name)
    return names


def main(argv):
    app = argv[1]
    names = enabled()
    if '--java-dirs' in argv:
        for n in names:
            d = os.path.join(FEATURES, n, 'java')
            if os.path.isdir(d):
                print(d)
        return
    lib.init(app)
    for n in names:
        d = os.path.join(FEATURES, n)
        res = os.path.join(d, 'res')
        if os.path.isdir(res):
            shutil.copytree(res, os.path.join(app, 'res'), dirs_exist_ok=True)
        patch = os.path.join(d, 'patch.py')
        if os.path.isfile(patch):
            spec = importlib.util.spec_from_file_location(f'feature_{n.replace("-", "_")}', patch)
            mod = importlib.util.module_from_spec(spec)
            spec.loader.exec_module(mod)
            mod.apply(lib)
        print(f'feature: {n}')


if __name__ == '__main__':
    main(sys.argv)
