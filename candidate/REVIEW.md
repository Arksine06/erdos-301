# Review status and corrections

[Guide](README.md) · [Manuscript](book/README.md) · [Technical notes](notes/README.md) · [Machine checks](lean/README.md)

**Assessment for v0.2.0-rc.1.** The manuscript proposes a proof. External verification is pending. Separate Codex sessions read the same source material and may share blind spots. No human referee report or complete formal verification is available.

## What was checked for this edition

| Focus | Finding and boundary |
| --- | --- |
| [Chapters 1–2](book/02-density.md) and [A](book/A-removal.md), [B](book/B-integer-test.md) | The integer transfer was reviewed assuming Inputs A and B. A fixed certificate gives a lower bound for every sufficiently large integer. The existence of certificates approaching the upper bound still rests on the two inputs. Attainment on an extension does not imply attainment on the original base. |
| [Chapter 29](book/29-arithmetic.md) | The arithmetic review traced the normalization, two cylinder approximations, shared witnesses, signed means, common dilation and six pair projections. It found no further obstruction in the parts checked after the overlap correction. The full simultaneous estimate in Proposition 57 remains a priority for independent review. |
| [Chapters 30–31](book/30-original.md) | A separate review checked the use of separation, resampling costs, conditional products, partial traces and retention of (5.1), conditional on the preceding approximation results. It identified two quantifiers worth making explicit in Chapters 28 and 31. |

The reviewers did not independently reconstruct every result in Chapters 3–27 or reprove the external inputs. Failure to find an error in one implication is limited evidence for the entire chain.

## Corrections that affect the argument

1. **Second moment.** A large prime shared by two root observations can cost a single reciprocal weight. Conditional on already observing that prime, a change of colour need not be rare. The [corrected second moment](notes/experiment.md) retains the overlap at the root and uses the two witnesses away from it. See §§3–4 for the count.
2. **Order of sampling.** Approximate the initial loss by a cylinder before fixing the private primes. Once the private pool is finite, refine separately for each configuration. A bound depending on that configuration cannot be used on the initial loss. The [signed pair calculation](notes/pairs.md) controls means. Nonnegative matches and squared phase tests permit different estimates. See also [the private sampling law](notes/graphs.md) and [common dilations](notes/compact.md).
3. **Open subgroups.** No nonzero rational multiple of diagonal 1 lies in $(-1/2,1/2)\times\widehat{\mathbb Z}$. The corrected [anchor argument](notes/anchor.md) and [Chapter 30](book/30-original.md) first take out the connected real axis and clear denominators only on the finite part. The [two-freeze argument](notes/freezing.md) restores the chosen representative before adding directions.
4. **Separation and quantifiers.** [Lemma 56](book/28-system.md) uses a strictly negative conditional mean on the positive-measure set hitting the negative cell. The condition of being measurable on the active base applies to the entire combined twist. In [§31.1](book/31-ascent.md) the sparse insertion is for the countable list of classes chosen in advance in the fixed system. It is not asserted for every divergent set of primes simultaneously.
5. **Transport and rank.** Use the corrected inverse transport in [Chapter 14](book/14-lift.md) and [Transport.lean](lean/Transport.lean). A simple largest singular value alone does not imply a rank-one kernel. Compare the matrix with diagonal entries 2 and 1. [§31.2](book/31-ascent.md) uses a four-corner identity for the unit-modulus kernel. Return to the conditional product before duplicating the anchor, as in the [lift](notes/lift.md).
6. **Integer labels.** With local test entries $(2,2,2,4)$ the numerator after clearing denominators is $-24$. It vanishes modulo 8, yet the normalized test is odd. Repetition here is in the test data. The original extremal problem requires distinct denominators. [Appendix B](book/B-integer-test.md) enlarges the modulus before removing nonunits.
7. **Earlier reductions.** Use the limited compact coordinates in [§4.2](book/04-tables.md), the actual truncated low-digit law in [Chapter 22](book/22-labels.md), and the corrected square-factor count in [Chapter 23](book/23-bilinear.md). The deletion loss in [§2.4](book/02-density.md) is $D$ in the limiting inequality. An earlier review allowed a larger loss.

## English edition

Arksine initiated the project, set the research goal and authorized release. OpenAI Codex agents developed the mathematical arguments, wrote and edited the manuscript and software, and performed the internal reviews. Arksine has not revised or independently verified the proof. The chapter and equation numbers follow the source manuscript. The [common representative argument](notes/descent.md) in §2 expands the account in §31.1 using Chapters 24–25. This passage warrants a separate check of the simultaneous choice of ball profiles. The [technical supplements](notes/README.md) consolidate the calculations needed in Chapters 29–31. They incorporate the corrections above. These checks of the source argument do not certify every intermediate step or the accuracy of every passage in this edition.
