# Erdős #301 · Does the extremal density converge?

**Arksine · AI-generated manuscript · v0.2.0-rc.1 · Candidate proof for review**

[English guide](candidate/README.md) · [Contents](candidate/book/README.md) · [Corrections and review](candidate/REVIEW.md) · [Lean scope](candidate/lean/README.md) · [Sources](candidate/SOURCES.md)

For [Erdős Problem 301](https://www.erdosproblems.com/301), let $f(N)$ be the largest size of a subset of $\{1,\ldots,N\}$ containing no solution of

```math
\frac{1}{a}=\sum_{i=1}^k\frac{1}{b_i},\qquad k\ge 2,
```

where **all** the denominators, including $a$, are distinct members of the set. The number of summands can grow with $N$.

[OpenAI Codex and Cinna Davis](https://github.com/1337isnot1337/solved-conjectures/blob/43c68bf241d34a130975e3b04fb53048053a3d6a/results/erdos-301-density/proof.md) identified the upper limit with the infimum $C_*$ of smooth-column bounds. Their exceptional-set estimate allows infinitely many exceptional sizes. **Can we attain density arbitrarily close to that bound at every sufficiently large size?**

The manuscript proposes the matching lower bound

```math
\forall\varepsilon>0\quad\exists N_0\quad\forall N\ge N_0,\qquad
f(N)\ge (C_*-\varepsilon)N.
```

Together these statements would give $f(N)=(C_*+o(1))N$. The manuscript also proposes a finite search for rational enclosures and a threshold, with no efficiency claim. It gives no new decimal evaluation.

> [!IMPORTANT]
> This is an unrefereed, AI-generated candidate. External verification is pending. The strongest [Lean endpoint](candidate/lean/Upper.lean#L103-L104) assumes **both** `LowerCert C` and `UpperCert C`. Constructing these certificates at arbitrary precision is part of the written argument. Passing the tests does not settle the problem.

## Read or challenge the argument

The English manuscript comprises 31 chapters, two appendices and a set of technical supplements. The reading guide introduces the definitions, proof strategy and open review questions. Keep the whole `candidate/` directory together.

| To check | Start here |
| --- | --- |
| The uniform integer lower bound | [Chapters 1–2 and the two appendices](candidate/README.md#the-last-step-first) |
| Whether the arithmetic estimates hold under a single sampling law | [Proposition 57](candidate/book/29-arithmetic.md) and [the corrected second moment](candidate/notes/experiment.md) |
| Whether changing the law preserves all required tests | [Chapters 28–31](candidate/README.md#the-main-review-questions) |
| The exact scope of computation | [Reproduction instructions](candidate/lean/README.md) |

A useful report identifies the chapter, equation, failing implication and hypotheses in force. A counterexample to a discarded version is particularly helpful if it also survives the [listed corrections](candidate/REVIEW.md).

## Earlier numerical result

The [v0.1.0 note](https://github.com/Arksine06/erdos-301/tree/v0.1.0) gives a **conditional** upper bound below 0.649517 using the four-position sampling lemma. Its [proof](proof.md), [certificate](certificate/README.md) and [Lean companion](lean/README.md) are preserved separately. This bound plays no role in proving the proposed limit.

## Authorship and reuse

Arksine initiated the project, set the research goal and authorized release. OpenAI Codex agents developed the mathematical arguments, wrote and edited the manuscript and software, and performed the internal reviews. Arksine has not revised or independently verified the proof. No external endorsement or priority claim is implied. Please cite the [specific version](CITATION.cff) and the [upstream work](candidate/SOURCES.md) separately.

Copyright © 2026 Arksine. Original text and data are under [CC BY 4.0](LICENSE-CC-BY-4.0.md). Software and workflows are under [MIT](LICENSE). Third-party material retains its own terms.
