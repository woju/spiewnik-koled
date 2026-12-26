#!/usr/bin/python3 -O

# ConTeXt (at least in Debian 10) has non-working --result, which can't save
# the output in a directory other than $PWD.

import argparse
import os
import pathlib
import subprocess
import shutil

def path_resolve(value):
    return pathlib.Path(value).resolve()

def boolean(value):
    return value == 'true'

parser = argparse.ArgumentParser()
parser.add_argument('--context-prog',   required=True, type=path_resolve)
parser.add_argument('--private-dir',    required=True, type=path_resolve)
parser.add_argument('--input',          required=True, type=path_resolve)
parser.add_argument('--output',         required=True, type=path_resolve)
parser.add_argument('--path',           action='append', type=path_resolve)
parser.add_argument('--mode',           action='append', default=[])

def main(args=None):
    args = parser.parse_args(args)
    args.private_dir.mkdir(parents=True, exist_ok=True)
    subprocess.run(
        args=[
            'context',
            '--nonstopmode',
            '--path=' + ','.join(os.fspath(i) for i in args.path),
            f'--result={args.output.name}',
            f'--mode={",".join(args.mode)}',
            '--noarrange' if 'preprint' in args.mode else '--arrange',
            args.input,
        ],
        executable=args.context_prog,
        cwd=args.private_dir,
        check=True,
    )
    shutil.move(args.private_dir / args.output.name, args.output)

if __name__ == '__main__':
    main()
