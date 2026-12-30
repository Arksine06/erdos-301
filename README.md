# Erdős #301 · Does the extremal density converge?

**December 30, 2026 · [Candidate proof published for review](https://github.com/Arksine06/erdos-301/releases/tag/v0.2.0-rc.1) · v0.2.0-rc.1**

[Reading guide](https://github.com/Arksine06/erdos-301/blob/v0.2.0-rc.1/candidate/README.md) · [Full manuscript](https://github.com/Arksine06/erdos-301/blob/v0.2.0-rc.1/candidate/book/README.md) · [Technical supplements](https://github.com/Arksine06/erdos-301/blob/v0.2.0-rc.1/candidate/notes/README.md) · [Review and corrections](https://github.com/Arksine06/erdos-301/blob/v0.2.0-rc.1/candidate/REVIEW.md) · [Research homepage](https://arksine06.github.io/#unit-fractions)

For [Erdős Problem 301](https://www.erdosproblems.com/301), let $f(N)$ be the largest size of a subset of $\{1,\ldots,N\}$ in which no member’s reciprocal equals the sum of the reciprocals of two or more other distinct members.

[OpenAI Codex and Cinna Davis](https://github.com/1337isnot1337/solved-conjectures/blob/43c68bf241d34a130975e3b04fb53048053a3d6a/results/erdos-301-density/proof.md) identified the upper limit of $f(N)/N$ with the infimum $C_*$ of smooth-column bounds. The candidate proof proposes a matching lower bound for **every sufficiently large integer** $N$. Together these results would give

```math
\lim_{N\to\infty}\frac{f(N)}{N}=C_*.
```

> [!IMPORTANT]
> This AI-generated manuscript awaits independent verification. Arksine initiated the project and authorized publication. OpenAI Codex agents developed the proof, wrote the manuscript and software, and conducted the internal checks. Arksine has not independently checked the proof. The [Lean results in this pre-release](https://github.com/Arksine06/erdos-301/blob/v0.2.0-rc.1/candidate/lean/README.md) cover selected steps and a conditional limit theorem. The full conjecture remains unverified.

We especially welcome scrutiny of [Proposition 57](https://github.com/Arksine06/erdos-301/blob/v0.2.0-rc.1/candidate/book/29-arithmetic.md), which needs several estimates to hold under one sampling law. Please cite the [candidate version](https://github.com/Arksine06/erdos-301/blob/v0.2.0-rc.1/CITATION.cff) when discussing the proposed limit.

## Earlier result · A conditional upper bound of 0.649517

**[v0.1.0](https://github.com/Arksine06/erdos-301/tree/v0.1.0)** · [Proof](proof.md) · [Exact certificate](certificate/README.md) · [Lean companion](lean/README.md)

The earlier note assumes the [four-position case of the sampling lemma, §1](https://github.com/1337isnot1337/solved-conjectures/blob/43c68bf241d34a130975e3b04fb53048053a3d6a/results/erdos-301-density/transfer/sampling.md#L7-L28) by OpenAI Codex and [Cinna Davis](https://itsdavis.com/). It is an unrefereed, AI-assisted proof.

Under this hypothesis, the earlier note gives

```math
 \limsup_{N\to\infty}\frac{f(N)}N
 \le\frac{163725636055858277276775043}{252073095120000000000000000}
 <0.649517 .
```

The candidate proof of convergence does not rely on this numerical bound.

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

OpenAI Codex agents developed the mathematical argument, prose, code and Lean proofs, and carried out separate mathematical and computational reviews. The two certificate checkers were implemented independently against the same specification. We make no claim of priority or human peer review. For the numerical bound, please cite [v0.1.0](CITATION.cff) and acknowledge the upstream results.

Copyright © 2026 Arksine. Original text and data are available under [CC BY 4.0](LICENSE-CC-BY-4.0.md), software and workflows under [MIT](LICENSE). Third-party material retains its own terms.
