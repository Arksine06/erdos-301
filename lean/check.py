"""Elaborate the finite substitution proof and check every reported dependency."""

from pathlib import Path
import re
import subprocess


HERE = Path(__file__).resolve().parent
ALLOWED = {"propext", "Classical.choice", "Quot.sound"}
EXPECTED = {
    "Erdos301." + name
    for name in (
        "Window.ge", "Window.raise", "Rough.coprime", "coprime_small_primes",
        "rough_mono", "support_cap", "recover", "Multi.excludes", "chosen",
        "singleton_or_multi", "partition", "recip_mul", "assemble", "weightedD",
        "pointwiseWeighted", "pointwise", "Witness.enlarge", "monotone_status",
    )
}
REPORT = re.compile(
    r"'([^']+)' (?:does not depend on any axioms|depends on axioms:\s*\[([^\]]+)\])"
)


def audit(output):
    seen = set()
    for line in output.splitlines():
        if not line.strip():
            continue
        match = REPORT.fullmatch(line.strip())
        if match is None:
            raise SystemExit(f"Unexpected Lean output: {line}")
        name, deps = match.groups()
        if name not in EXPECTED or name in seen:
            raise SystemExit(f"Unexpected or duplicate report: {name}")
        seen.add(name)
        axioms = set() if deps is None else {s.strip() for s in deps.split(",")}
        if axioms - ALLOWED:
            raise SystemExit(f"Unexpected axioms for {name}: {sorted(axioms - ALLOWED)}")
    if seen != EXPECTED:
        raise SystemExit(f"Missing axiom reports: {sorted(EXPECTED - seen)}")


def main():
    source = (HERE / "Closure.lean").read_text(encoding="utf-8")
    if re.search(r"\b(?:sorry|admit|axiom|native_decide|unsafe)\b", source):
        raise SystemExit("Forbidden declaration or proof shortcut in Closure.lean")
    result = subprocess.run(
        ["lake", "env", "lean", "-DwarningAsError=true", "Closure.lean"],
        cwd=HERE, capture_output=True, encoding="utf-8",
    )
    if result.stderr:
        print(result.stderr, end="")
    print(result.stdout, end="")
    result.check_returncode()
    audit(result.stdout)
    print(f"Checked {len(EXPECTED)} axiom reports.")


if __name__ == "__main__":
    main()
