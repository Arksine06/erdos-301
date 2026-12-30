# Machine checks · v0.2.0-rc.1

[Reading guide](../README.md) · [Integer interface](../book/B-integer-test.md) · [Review](../REVIEW.md)

The strongest formal endpoint is [ordinary_of_blocks](Upper.lean#L103-L104).

```lean
theorem ordinary_of_blocks {C : ℝ} (hl : LowerCert C) (hu : UpperCert C) :
    Tendsto (fun N => (extremal N : ℝ) / N) atTop (𝓝 C)
```

The two hypotheses require certificates at every precision, covering every sufficiently large integer. Constructing them for the proposed $C_*$, identifying the measurable capacity and proving termination of the search remain paper arguments. The Lean files do not import either external project's density theorem.

| Module | Checked implication | Supplied by the written argument |
| --- | --- | --- |
| [IntegerTransfer](IntegerTransfer.lean) | Two formulations agree, clearing denominators gives a polynomial test, the open band bounds the length, and deleting a cover produces an integer set. | Admissible columns, a cross-column cover and a long-relation test. |
| [LocalTest](LocalTest.lean) | Cancel in an enlarged modulus and derive the long-relation test from local exclusion. | Interval and residue witnesses. |
| [Limit](Limit.lean) | Transfer a family of approximations to a lower bound and use a given upper limit. | The approximations and upper-limit identity. |
| [Upper](Upper.lean) | Define the extremal size, count mandatory omissions from disjoint columns, and combine the two certificate families. | `LowerCert C` and `UpperCert C`. |
| [Transport](Transport.lean) | Several transport and cancellation identities and a counterexample to an earlier formula. | Actual maps, labels and relations. |
| [Atoms](Atoms.lean) | Collision bounds for binary streams under specified independence and continuity conditions. | These conditions for the probability kernels in Chapter 9. |
| [TwoStage](TwoStage.lean) | Choose a common pair of indices for a finite list under iterated limiting hypotheses. | The collision, tail and cancellation estimates of Chapter 11. |

## Reproduce locally

Use Python 3.12, Lean 4.33.1 and the [existing Lake package](../../lean/lakefile.toml), which pins Mathlib to [0df444a](https://github.com/leanprover-community/mathlib4/tree/0df444a360eaa60ab8c11dca51a86af692955474). Start in the repository root with elan and Bash. Lake needs network access for missing dependencies.

```bash
python -B candidate/verify.py
python -B candidate/tests/check_interfaces.py
python -B candidate/tests/check_rounding.py
python -B candidate/tests/kernel-audit-check.py
cd lean
mapfile -t modules < <(awk '/^import Mathlib\./ {print $2}' ../candidate/lean/*.lean | sort -u)
lake exe cache get "${modules[@]}"
export LEAN_BIN="$(lean --print-prefix)/bin"
python3 -B ../candidate/lean/check.py --recheck
```

With a matching local build, set `LEAN_BIN` to the directory containing `lean` and `leanchecker` and `MATHLIB_PACKAGES` to the populated `.lake/packages` directory. Then run `python -B candidate/lean/check.py --recheck` from the root. The checker compiles fresh copies in a temporary directory and replays each module from its imports. It checks 12 named axiom reports against `propext`, `Classical.choice` and `Quot.sound`. These checks say nothing about the truth of hypotheses passed as theorem arguments.

## Finite regression cases

- [Integer interfaces](../tests/check_interfaces.py) check 184,320 label tuples, including 14,234 false positives of the old modulus test, five pairs of moduli with 80 multiplier checks, and 588 block cases.
- [Column counting](../tests/check_rounding.py) reproduces $206/225$ for a small upper example and two column densities before deletion. The latter do not give lower bounds for the full problem.
- [Arithmetic identities](../tests/kernel-audit-check.py) check 14,112 reference cases, 51,615 columns, 11,011 pairs and 64 weight cases. They test finite identities in Chapters 22–23.

The [earlier substitution proof](../../lean/README.md) and [earlier rational certificate](../../certificate/README.md) are separate.
