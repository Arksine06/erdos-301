# Finite substitution in Lean

[Closure.lean](Closure.lean) proves the discrete step that allows several representations of unit fractions to be combined. It applies to finite sets of positive integers and takes an exact reciprocal identity as input.

## Reproduce the check

Use Python 3.9 or newer and Lean 4.33.1. Run these commands in this directory with the toolchain on your PATH. The manifest pins [mathlib](https://github.com/leanprover-community/mathlib4/tree/0df444a360eaa60ab8c11dca51a86af692955474) and its transitive dependencies.

```sh
lake exe cache get $(awk '/^import / {print $2}' Closure.lean)
python3 check.py
```

The first command requests cached builds of the imported modules and their dependencies. If a cache is unavailable, use `lake build Closure` before running the check. An additional build is unnecessary when the imported modules are already compiled.

[check.py](check.py) runs `lake env lean -DwarningAsError=true Closure.lean` and checks the axiom reports of all 18 theorems. The allowed dependencies are `propext`, `Classical.choice` and `Quot.sound`. Missing, duplicate, malformed or unexpected reports fail the check.

## What the file proves

The namespace is `Erdos301`. The definitions use natural numbers. In the application the chosen set lies in the positive interval from 1 to the size parameter, and the head is positive. `Safe` forbids every reciprocal relation within the set with a distinct head and at least two distinct tails. A finite set of denominators enforces distinctness.

| Declaration | Content |
| --- | --- |
| `partition`, `monotone_status` | With a positive head and cutoff at least one, the indicators for chosen (`H`), unrepresented (`Bad`) and represented by at least two terms (`D`) sum to one for a safe set. As the cutoff grows, `Bad` decreases weakly and `D` increases weakly. |
| `recover` | A shared denominator in the two bounded windows forces equality of their rough factors, using cross-coprimality with the local multipliers. The two rough factors may share primes. |
| `support_cap`, `assemble` | A finite family admits a common enlarged cutoff. Substituting one representation per tail gives a disjoint union of witnesses for the head, each denominator strictly larger than the head. |
| `weightedD` | For any finite chosen set, the multi-term indicator at the head plus the sum of unrepresented indicators at the tails is at least one. |
| `pointwiseWeighted`, `pointwise` | For a safe set, the sum of the chosen and unrepresented indicators at the head is at most the sum of the unrepresented indicators at the tails. The second theorem sets every local multiplier to one. |

In the weighted statements the head is `g*x` and the tails are `g*(y*a y)` for distinct rough factors `y` in a finite set `S`. The exact identity, positivity, strict ordering above the head, roughness, coprimality and cutoff hypotheses are visible in the theorem statements. In the three-tail application `S` contains three elements.

## Scope

The construction and distribution of samples, passage to conditional means and limits, integration, finite optimization and the numerical density bound remain outside this Lean file. The separate certificate check concerns the finite inequalities and their rational combination.
