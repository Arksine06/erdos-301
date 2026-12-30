# A candidate proof of the limiting density in Erdős Problem #301

**English reading guide · v0.2.0-rc.1 · External verification pending**

[Overview](../README.md) · [Full manuscript](book/README.md) · [Technical notes](notes/README.md) · [Review](REVIEW.md) · [Sources](SOURCES.md) · [Lean](lean/README.md)

## The proposed theorem

A set is admissible if it has no member whose reciprocal is the sum of the reciprocals of at least two other distinct members. Let $f(N)$ be the maximum admissible size in $\{1,\ldots,N\}$. Let $S_Z$ consist of 1 and the positive integers with all prime factors at most $Z$. Write $g_Z(t)$ for the maximum admissible size in $S_Z\cap[1,t]$. Define

```math
d_Z=\prod_{p\le Z}(1-1/p),\qquad
c_Z=d_Z\int_1^\infty g_Z(t)\,\frac{dt}{t^2},\qquad
C_*=\inf_{Z\ge 2} c_Z.
```

The proposed conclusion is

```math
\lim_{N\to\infty}\frac{f(N)}{N}=C_*=C_{\rm det}.
```

Here $C_{\rm det}$ is the supremum of the measures of admissible events on the base space $X$ in [§§1.2–1.4](book/01-base.md). The distinction between $X$ and an extension of $X$ matters. Proposition 2 puts a maximizing event on an ergodic extension. It does not assert attainment on $X$.

The existing upper-limit theorem is due to [OpenAI Codex and Cinna Davis](SOURCES.md). The new question is whether a single integral selection meeting **all lengths at once** can achieve $C_*-\varepsilon$ for each sufficiently large $N$. Selections may differ between values of $N$.

## The last step first

For a fixed prime cutoff, divide out every prime up to that cutoff. Each remaining rough part indexes a column of smooth multiples. For example, with cutoff 3 the column rooted at 5 up to 30 is $\{5,10,15,20,30\}$. It contains the relation $1/5=1/10+1/15+1/30$. Optimizing the columns separately is valid for an upper bound. A lower bound must also control relations meeting several columns.

1. [Chapter 1](book/01-base.md) counts the compulsory omissions in finite column prefixes. Its upper certificate $B(Z,L)$ uses only the values of $g_Z$ up to $L$.
2. [Chapter 2, §§2.1–2.3](book/02-density.md) starts from two four-position statements. It combines positive positions to treat longer equations, then seeks finite rational interval and residue tests. With $y=N/n$ in the open band $(1,K)$, the equality $y_0=\sum_{i=1}^k y_i$ forces $k<K$. The tests may reuse labels even though the original denominators are distinct.
3. In §2.4 the finite tests exclude every forbidden sum with at least three terms on the right. Each column is then optimized subject to the remaining two-term constraints. [Appendix A](book/A-removal.md) bounds the cost of hitting the cross-column triples. The paper gives a second option using a preprint by Howe, Huffman, Kohlmeyer and Kruer. Either option has to cover the actual selected set.
4. Periodic counting gives a lower certificate of value $Q-D$, where $Q$ is the column integral and $D$ pays for deleting the remaining triples. [Appendix B](book/B-integer-test.md) explains why the modulus must be enlarged before cancellation in the Lean interface.

With parameters fixed, the two estimates in (1.3) and (2.10) read

```math
Q-D-\frac{2P_0J_0A}{N}
\ \le\ \frac{f(N)}{N}\ \le\
B(Z,L)+\frac{2^{\pi(Z)}b}{N}\qquad(N\ge V).
```

The upper error counts the smooth prefix of size $b$ using inclusion–exclusion. The lower error uses period $P_0$, the number $J_0$ of pieces including endpoints, and a column cutoff $A$. To reach tolerance $\tau$, enumerate both kinds of certificates until the gap between their leading terms is below $\tau/2$, then take $N_0\ge V$ large enough that the sum of the errors is below $\tau/2$. **Termination depends on the proposed approximation theorem.** The examples in the test suite cannot establish it.

## Where the two inputs come from

In [§2.1](book/02-density.md), a row has primitive integral coefficients $c_i$ with one negative entry, no zero entries and sum zero. A genuine table uses positive rational multipliers $a_i$ with $\sum c_i/a_i=0$ and all pairwise ratios of height exceeding a prescribed cutoff. A compatible law has absolutely continuous one-coordinate marginals and satisfies (2.1) at the real and every finite place.

- **Input A, base points.** If a product of four base sets has positive probability under a compatible law, some rational multipliers satisfying the equation hit all four from a common root on a set of positive measure.
- **Input B, diagonal.** Choose one ergodic extension covering the maximizing system and the pure phase system **before** choosing the row or tests. Vanishing of the genuine-table products in (2.2) must imply diagonal vanishing in (2.3). A different extension for each row would not suffice.

The following reading order follows the dependencies of the proposed proof.

| Chapters | Role in the argument |
| --- | --- |
| [3](book/03-systems.md), [4](book/04-tables.md), [5](book/05-reduction.md) | Define transport, finite tests and the diagonal limiting procedure. Chapter 5 reduces the problem to the phase classification H, approximation S and cancellation R. |
| [6](book/06-arrays.md)–[11](book/11-composition.md) | Pass from a surviving correlation to an abelian layer and then to rational or prime-field labels. Control support, paths and the order of two limits. |
| [12](book/12-real.md)–[16](book/16-orbits.md) | Test real relations, eliminate unwanted finite-rank components and derive R. The three-position conclusions must be retained when forming the four-position limit. |
| [17](book/17-freezing.md)–[20](book/20-characters.md) | Freeze part of the valuation data and use mixed differences to obtain a common system of prime increments. |
| [21](book/21-homogeneous.md)–[27](book/27-frozen-classes.md) | Classify phases, eliminate sparse alternatives and lift the additive classes. Check the hypotheses of the cohomology results in [Chapter 25](book/25-cochains.md). |
| [28](book/28-system.md)–[31](book/31-ascent.md) | Fix the system, construct the arithmetic experiment and lift it through the remaining directions. Section 31.3 returns to the integer problem. |

## The main review questions

**Can the estimates be used together?** [Proposition 57](book/29-arithmetic.md) requires one probability law for a finite list of tests. A different law for each inequality would leave the separation argument incomplete. Check the two cylinder approximations and shared-prime correction in [the sampling experiment](notes/experiment.md), then the [arc estimates](notes/arcs.md), [change of law](notes/graphs.md), [compact factors](notes/compact.md) and [order of choices](notes/joint.md).

**Which expectations survive a change of law?** The signed two-point estimates are estimates of means. An arbitrary multiplier depending on the entire table is outside their scope. Follow the [separation step](book/28-system.md), [signed pair estimates](notes/pairs.md), [two independent freezes](notes/freezing.md) and [lift](notes/lift.md). Check both the lower-level targets and the [independent-action event (5.1)](notes/independent.md) at every step.

**Is one choice enough for all rows?** Compare [§28.1](book/28-system.md) with [§5.1](book/05-reduction.md) and the use of Input B in [Proposition 3](book/02-density.md). Distinguish the fixed extension from the probability laws allowed to depend on a particular finite test.

These are requests for scrutiny. The [review record](REVIEW.md) describes the tests already attempted and their limits.
