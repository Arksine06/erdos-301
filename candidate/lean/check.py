"""Clean local replay of the Lean fragments. Does not fetch packages."""
from pathlib import Path
from tempfile import TemporaryDirectory
import argparse
import os
import re
import shutil
import subprocess
import sys

HERE = Path(__file__).resolve().parent
PKGS = Path(os.environ.get("MATHLIB_PACKAGES", HERE.parents[1] / "lean/.lake/packages")).resolve()
BIN = Path(os.environ["LEAN_BIN"]).resolve() if "LEAN_BIN" in os.environ else None
TARGETS = {
    'IntegerTransfer': ['assemble'],
    'LocalTest': ['local_congruence', 'local_to_long'],
    'Limit': ['ordinary_limit'],
    'Upper': ['finite_upper', 'ordinary_of_blocks'],
    'Transport': ['untransport_sum', 'forced_row_cancel', 'recombine', 'old_inverse_fails'],
    'Atoms': ['finite_streams'],
    'TwoStage': ['simultaneous'],
}
ALLOWED = {'propext', 'Classical.choice', 'Quot.sound'}

def replay(d, extra):
    env = os.environ.copy()
    paths = [p / '.lake/build/lib/lean' for p in sorted(PKGS.iterdir()) if p.is_dir()]
    env['LEAN_PATH'] = os.pathsep.join(map(str, [d] + [p for p in paths if p.is_dir()]))
    # leanchecker launches Lean from the temporary directory, outside the
    # project tree. Give its children the same toolchain as the compiler.
    env['ELAN_TOOLCHAIN'] = (HERE.parents[1] / 'lean/lean-toolchain').read_text().strip()
    if BIN is not None:
        env['PATH'] = str(BIN) + os.pathsep + env.get('PATH', '')
    def run(cmd, *args):
        exe = BIN / (cmd + ('.exe' if sys.platform == 'win32' else '')) if BIN else shutil.which(cmd)
        if not exe:
            raise RuntimeError(f"Missing {cmd}. Run under lake env or set LEAN_BIN.")
        res = subprocess.run([exe, *args], cwd=d, env=env, stdout=subprocess.PIPE,
                             stderr=subprocess.STDOUT, encoding='utf-8', errors='replace', timeout=360)
        print(res.stdout.strip(), flush=True)
        res.check_returncode()
        return res.stdout
    if 'version 4.33.1,' not in run('lean', '--version'):
        raise RuntimeError('Use Lean 4.33.1')
    if {p.stem for p in HERE.glob('*.lean')} != set(TARGETS):
        raise RuntimeError('untracked or missing source')
    for name, wanted in TARGETS.items():
        source = HERE / (name + '.lean')
        if re.search(r'\b(sorry|admit|axiom|native_decide|unsafe)\b', source.read_text(encoding="utf-8")):
            raise RuntimeError('Forbidden declaration or proof shortcut in ' + name)
        shutil.copyfile(source, d / source.name)
        out = run('lean', '-DwarningAsError=true', '-DautoImplicit=false',
                  '-o', name + '.olean', name + '.lean')
        entries = re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]", out)
        if [key for key, _ in entries] != ['Erdos301Audit.' + n for n in wanted]:
            raise RuntimeError('missing axiom report for ' + name)
        for key, axioms in entries:
            used = {a.strip() for a in axioms.split(',')}
            if not used <= ALLOWED:
                raise RuntimeError((key, used))
    if extra:
        for name in TARGETS:
            run('leanchecker', '--verbose', name)
    print('OK', len(TARGETS), 'modules,', sum(map(len,TARGETS.values())), 'axiom reports',
          'and import-based leanchecker replay' if extra else '')

if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--recheck', action='store_true', help='also replay each module from imports')
    args = parser.parse_args()
    with TemporaryDirectory(prefix='lean301_') as temp:
        replay(Path(temp), args.recheck)
