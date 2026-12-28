# Erdős 301 · A conditional upper bound of 0.649517

[Proof](proof.md) · [Exact certificate](certificate/README.md) · [Lean companion](lean/README.md) · [Research homepage](https://arksine06.github.io/#unit-fractions)

**Arksine · v0.1.0 · Partial result**

This note assumes the [four-position case of the sampling lemma, §1](https://github.com/1337isnot1337/solved-conjectures/blob/43c68bf241d34a130975e3b04fb53048053a3d6a/results/erdos-301-density/transfer/sampling.md#L7-L28) by OpenAI Codex and [Cinna Davis](https://itsdavis.com/). It is an unrefereed, AI-assisted proof.

For [Erdős Problem 301](https://www.erdosproblems.com/301), let $f(N)$ be the largest size of a subset of $[1,N]$ in which no member's reciprocal equals a sum of the reciprocals of two or more other distinct members. Under the stated input,

```math
 \limsup_{N\to\infty}\frac{f(N)}N
 \le\frac{163725636055858277276775043}{252073095120000000000000000}
 <0.649517 .
```

The existence of the ordinary limit and its exact value remain open here.

## What changes when the number of summands is unrestricted?

Even when a denominator is missing, its reciprocal may be a sum of reciprocals from the selected set. We track these representations through a sampled identity with three summands. Separating large and small prime factors keeps the substituted denominators distinct.

| Step | Upper bound | Evidence |
| --- | ---: | --- |
| Substitute and integrate across scales | $2/3$ | [Proof, §§2–5](proof.md#4-substitution-with-prescribed-valuations) |
| Add two explicit families of identities | $149/225$ | [Hand calculation, §5](proof.md#5-two-bounds-by-hand) |
| Combine 524,683 finite inequalities | $<0.649517$ | [Derivation, §§6–7](proof.md#6-the-finite-inequalities) and [exact weights](certificate/final5.json) |

The [earlier conditional bound below 0.736066 by backlands420](https://github.com/backlands420/erdos-301-larger-divisor-blocks/tree/ca0e7a8cca30fa660f87d0967c255ee1b201b0bb) applies even when only two and three summands are prohibited. Our substitution can produce longer sums, so our improvement concerns the original all-length question only.

## Reproduce the checks

Run from the repository root with Python 3.12 and the standard library. Each command checks the data hash and the exact fraction above.

```sh
python -B certificate/rational.py
python -B certificate/integer.py
```

The second implementation uses integer ticks and counts residue classes directly. Both verify the finite arithmetic. The [Lean 4.33.1 check](lean/README.md) proves the discrete substitution step and audits the axioms of 18 declarations. The sampling argument, passage to limits and asymptotic bound remain paper mathematics.

## Sources and credit

Our main input is [OpenAI Codex and Cinna Davis](https://itsdavis.com/), [*Solved conjectures in combinatorics and number theory*](https://github.com/1337isnot1337/solved-conjectures), [*A sharp density formula for unit-fraction-free sets*, results/erdos-301-density, commit 43c68bf](https://github.com/1337isnot1337/solved-conjectures/tree/43c68bf241d34a130975e3b04fb53048053a3d6a/results/erdos-301-density). See [§8 for antecedents and the scope of review](proof.md#8-attribution-and-review).

OpenAI Codex agents developed the mathematical argument, prose, code and Lean proofs, and carried out separate mathematical and computational reviews. The two certificate checkers were implemented independently against the same specification. We make no claim of priority or human peer review. Please cite the [specific revision](CITATION.cff) and acknowledge the upstream results.

Copyright © 2026 Arksine. Original text and data are available under [CC BY 4.0](LICENSE-CC-BY-4.0.md), software and workflows under [MIT](LICENSE). Third-party material retains its own terms.
