# Sources and scope

[Guide](README.md) · [Chapters](book/README.md) · [Review](REVIEW.md)

The manuscript proposes a new lower bound at **all** sufficiently large scales. It uses the ideas and inputs below. Citations to research manuscripts identify the versions used. They imply neither peer review nor endorsement of this candidate.

## 1. Problem and earlier density bounds

- P. Erdős and R. L. Graham, [*Old and New Problems and Results in Combinatorial Number Theory* (1980), printed p. 37](https://mathweb.ucsd.edu/~ronspubs/80_11_number_theory.pdf#page=33). We follow the all-distinct formulation of [Problem 301](https://www.erdosproblems.com/301).
- Donald Della Pietra, [*A positive-density improvement for all-length unit-fraction-free sets*, Theorem 1.1, revision 789c6f0](https://github.com/donalddellapietra/erdos-301-proof/blob/789c6f045dbc81da3811031247d186a7128dafce/paper/main.tex). The fixed improvement over one half addresses the particular half-density question. His [discussion of the infimum](https://github.com/donalddellapietra/erdos-301-proof/blob/789c6f045dbc81da3811031247d186a7128dafce/README.md#what-this-settles-and-what-it-does-not) motivates the question considered here.
- OpenAI Codex and Cinna Davis, [*Sharp divisor bounds for extremal sets closed under common division*, §§1–3, revision 43c68bf](https://github.com/1337isnot1337/solved-conjectures/blob/43c68bf241d34a130975e3b04fb53048053a3d6a/results/erdos-301-density/proof.md). This gives the upper limit, logarithmic mean and a weighted bound on exceptional scales. We use the smooth-column description in [Chapter 1](book/01-base.md). The prior work on passing from coupled choices to integer sets is described in their [transfer argument, §6](https://github.com/1337isnot1337/solved-conjectures/blob/43c68bf241d34a130975e3b04fb53048053a3d6a/results/erdos-301-density/transfer/transfer.md).
- The [v0.1.0 numerical note](../proof.md) is separate. The Davis project’s [comment on the deduction and finite arithmetic](https://github.com/1337isnot1337/solved-conjectures/issues/1487#issuecomment-8166620719) concerns that earlier note alone.

## 2. Sampling, second moments and arrays

[Chapter 29](book/29-arithmetic.md) adapts OpenAI Codex and Cinna Davis, [*Sampling one reciprocal equation in any number of positions*, §§2–6](https://github.com/1337isnot1337/solved-conjectures/blob/43c68bf241d34a130975e3b04fb53048053a3d6a/results/erdos-301-density/transfer/sampling.md) and [*Counting the identities and controlling repeated denominators*, §1](https://github.com/1337isnot1337/solved-conjectures/blob/43c68bf241d34a130975e3b04fb53048053a3d6a/results/erdos-301-density/ordinary/second-moment.md). The estimates for the changed weights and the simultaneous tests are obligations of this manuscript. The two upstream texts do not grant Proposition 57.

[Chapter 6](book/06-arrays.md) identifies the array and rectangle arguments taken from OpenAI, [*Rokhlin’s multiple-mixing problem for one transformation*, revision 0364b3e, §4, Common exact lines, item 1](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Rokhlins-multiple-mixing-problem-for-one-transformation-September-23-2026/build/sections/04-operators.tex#L559-L589). The relative argument and its hypotheses must be checked in the present setting.

## 3. Resampling and mixed differences

[Chapter 19](book/19-increments.md) uses finite direct-sum tests, including A. Bogdanov and G. Prakriya, [*Direct Sum and Partitionability Testing over General Groups*, Theorem 1](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.ICALP.2021.33). The two-freeze calculation and the passage to the activated coordinates appear in [the freezing calculation](notes/freezing.md) and [Chapter 30](book/30-original.md).

## 4. Base space and removal

The pairing argument in [§1.3](book/01-base.md) follows J. C. Lagarias and S. Neshveyev, [*Ergodicity of the action of K∗ on A_K*, §§2–3](https://arxiv.org/pdf/1211.3256#page=4), adapted there to the stated weights.

For the two-summand deletion cost in [§2.4](book/02-density.md), compare Howe, Huffman, Kohlmeyer and Kruer, [*An Explicit Removal Estimate for Reciprocal-Sum-Free Sets*, v1, Lemma 3.2, Proposition 6.3 and §7](https://hexagonmath.org/pdf/2611.00752v1#page=10), and OpenAI Codex and Cinna Davis, [*Removing reciprocal relations with compatible prime splits*, Theorem 1](https://github.com/1337isnot1337/solved-conjectures/blob/43c68bf241d34a130975e3b04fb53048053a3d6a/results/erdos-301-density/tree-removal.md). [Appendix A](book/A-removal.md) gives a direct alternative for the band needed here. A result for two summands alone does not control longer sums.

## 5. Sieve estimate

[Chapter 23](book/23-bilinear.md) uses Kevin Ford, [*Sieve Methods Lecture Notes*, Spring 2023, Theorem 2.7, p. 22](https://ford126.web.illinois.edu/sieve2023.pdf#page=22).

## 6. Measurable cohomology

[Chapter 25](book/25-cochains.md) and [Chapter 26](book/26-splitting.md) cite T. Austin and C. C. Moore, [*Continuity properties of measurable group cohomology*, Theorems A, B and E](https://arxiv.org/pdf/1004.4937#page=7). Distinguish real, discrete and circle-valued modules. See also [the change of base and transfer calculation](notes/representatives.md).

## 7. Formal statements and priority

Compare the [Formal Conjectures statement](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/ErdosProblems/301.lean#L41-L84) and [the Davis project’s formalization](https://github.com/1337isnot1337/solved-conjectures/blob/a2b04a098105780bb1c736a01076602bbf970865/results/erdos-301-density/FORMALIZATION.md). See [IntegerTransfer](lean/IntegerTransfer.lean) for the two local conventions on tail length and [the verification boundary](lean/README.md).

The literature check on 30 December 2026 covered public manuscripts, preprint and problem indexes, the [Davis discussion](https://github.com/1337isnot1337/solved-conjectures/issues/1487#issuecomment-8082495576), repository histories and recent formalization work. The problem forum and some submission indexes were only partially accessible. No claim of worldwide priority is made.
