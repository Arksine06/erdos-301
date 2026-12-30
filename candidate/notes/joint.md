# Joint fitting of the phase and compact factors

[Supplements](README.md) · [Arithmetic](../book/29-arithmetic.md) · [Original system](../book/30-original.md)

## 1. Choosing directions before choosing a row

Take a basis of the strong subspace, extend it through the weak subspace, then through the full space. At the real place the weak condition asks for truncated square summability after removing a multiple of the logarithm. At a fixed finite place it asks for containment in a fixed ball off a sparse set of columns. For many places use the two off-diagonal conditions of [the graph test](graphs.md). The strong condition adds sparsity of the nonintegral diagonal.

Represent strong directions by a potential and one compact group. At the real place sum the centered independent square-summable series. Only finitely many sparse exceptions activate almost surely. At finite places split off the integral diagonal $`A_{pp}`$ by the potential $`(v_p-1)A_{pp}`$. After division by $`z_p`$ this is integral outside finitely many places almost surely. Remove sparse columns, compact balls on finitely many rows and integral balls on sparse rows. The remaining off-diagonal edges with coefficients outside $`p\mathbb Z_p`$ have $`\sum 1/(pq)<\infty`$. Almost surely only finitely many activate at both input and output, giving a legitimate potential by row summation. Absorb the remaining product of balls by compact translation. In the weak complement to the strong directions retain just the diagonal. Leave all other directions unchanged. This choice precedes all four-position rows. Only the finite truncations for tests depend on the row.

## 2. Finite separation

Work with the nonpure part and an arbitrary ergodic compact companion. The actual root has independent Haar phase and compact coordinates. If the target fails, partition the base for one-position $`L^1`$ approximation. Replace bounded functions by finite sums of matrix coefficients and phase Fourier terms. Refine also for the base coefficients of pair inner products and for the endpoint potentials of quotient characters. Haar marginals control the errors one endpoint at a time. Reserve a strict negative margin before fixing the finite list and its coefficient budget. For each direction irreducible at a fixed place, include one such place among the low places.

Use the [compact companion argument](compact.md) on the direct sum of the finitely many representations. It gives the maximal predictable abelian quotient $`\pi:K\to Q_K`$ and the normal subgroup $`P_K`$ where all four images agree. Contract on $`(V^{P_K})^\perp`$, combine duplicate multipliers and split with new primes until $`\max_s w_s`$ is small. This fixes the common multipliers $`s`$, weights $`w_s`$, approximants $`e_{si}`$ to $`k(s,x_i)`$ and hit sets. Enlarge the low cutoff to contain all exceptional factors of $`1/s-1/s'`$ for distinct multipliers. Only then choose the final centers and widths of [the experiment](experiment.md).

## 3. Removing the unknown compact coefficient

Haar averaging over the root phase forces $`\sum_i \xi_i/N_i=0`$. Clear fixed denominators. Modulo a sufficiently large witness on the edge $`ij`$, only $`Y_i,Y_j`$ are units. Eliminating by $`\sum b_iY_i=0`$ gives $`\xi_i/c_i=\xi_j/c_j`$ since the frequency list is finite. The witnesses connect the four positions, so only $`\xi_i=c_i\xi`$ remains. Common scaling preserves this restriction. For the completely additive twist $`\beta(s,x)=j_{sx}(a(s))`$, the reciprocal relation at each place gives $`\sum_i c_i\beta(s,x_i)=0`$. Put $`H(\xi)=\sum_i c_i\beta(N_i,y)(\xi)`$ and $`h_i=k(N_i,y)`$. At nonzero frequency the expression is
```math
 1_{\mathcal E}\sum_s w_s e(H(\xi/s))
            \langle u,\rho(e_s)\rho(h)v\rangle ,
```
where $`\mathcal E`$ denotes hits. Bound the unknown vector $`\rho(h)v`$ by unitarity, use Cauchy–Schwarz and drop the indicator from the resulting nonnegative square. The absolute mean is at most
```math
 \|u\|\|v\|\left(\sum_s w_s^2+
   \max_{s\ne s'}|\mathbb E e(H((1/s-1/s')\xi))|\right)^{1/2}.
```
The graph estimate can now be applied without an unknown multiplier.

## 4. Estimating every difference

Absorb the rational multiple into each difference frequency. Use the finite-place plus sign of [Chapter 21, (21.1)](../book/21-homogeneous.md). The common $`a_j(D')`$ cancels in the integer identity. Conditional on the integers the root is absolutely continuous. At the real and finite places respectively the numerator and parameters are
```math
 L_j=\sum_i b_iY_i\{a_j(d_i)-a_j(Y_i)\},
 \qquad 1/(hQu),\qquad 1/(hD'y_p).
```

At the real place first integrate in $`1/u`$. On $`|L_\infty/(hQ)|>R_*`$ integration by parts costs $`O(1/R_*)`$. Majorize the remaining window by a fixed multiple of a squared sinc. At a fixed finite place $`(D'y_p)^{-1}`$ is uniform on a fixed ball coset. The modulus of its average character is the annihilator-ball indicator. Both majorants have bounded compactly supported Fourier densities. Now [change the law](graphs.md). Absorb linear terms into circle frequencies at each position. Graph parameters are multiplied by $`-b_i/h`$ and $`-b_i U_i/h`$ respectively. The former is fixed and the latter has fixed valuation at the tested place. This keeps density bounds uniform.

When the weak condition fails across many places, first integrate independent units on the private low block in the actual experiment. If any $`v_p(L_p)<v_p(D')`$, the modulus is at most $`1/(p-1)`$. It remains to bound the event $`L_p\in p^{e_p}\mathbb Z_p`$ throughout $`P_0<p\le T_0^\xi`$, with $`e_p=0`$ or $`1_{p\mid E_*}`$. Now change the law and use independent Haar characters on the corresponding direct sum. Pullback by $`-b_i U_i`$ preserves Haar there because this is a unit on the private block. Apply the graph estimate. This order avoids treating $`1/(D'y_p)`$ as an independent external parameter.

For a pure diagonal with nonsparse nonintegral rows keep the actual law. A prime of this set hitting exactly one $`A_i`$ gives $`v_p(D')=1`$ and $`v_p(L_p)\le0`$. Before the bounded tilt the probability of no such hit is at most
```math
 \exp\left(-\tfrac46\sum_{\text{nonintegral in block}}1/(p+1)\right)\longrightarrow0.
```

At zero phase the restricted operator controls the orthogonal complement. On the fixed space expand in characters of $`Q_K^4/\operatorname{diag} Q_K`$. For positions two through four use predictable representatives $`\chi_i(r)f_i(x)/f_i(rx)`$ and use the inverse product for the first. The common root potentials and $`sD'`$ cancel. The endpoint potentials were frozen in the initial cells. After dropping indicators at the missed-hit cost we have $`\prod_i\chi_i(d_i/U_i)\overline{\chi_i(A_i m_i)}`$. A nonconstant character has a nonpretentious component by ergodicity, so the multiplicative test applies. The constant term gives the desired independence conditional on the endpoint bases.

## 5. Order of choices and removal of restrictions

1. Fix the system, direction decomposition, auxiliary layer, finite separation, margin and approximation budgets. Complete the compact table and freeze all base cells and difference frequencies. Cover the coefficients, fixed-place witnesses, multipliers and exceptional primes before choosing high-density cells, centers, $`\eta`$ and the real and modular boxes. Add the non-completely-additive directions separately using the compatible-law argument of [Chapter 30](../book/30-original.md).
2. With the pool-independent constants $`c,C`$ in the [arc estimates](arcs.md) choose $`R_*`$. Take the second cylinder $`g`$ of the experiment and fix $`P_0`$ for the private density, law change and unit tails. Increase $`T_0`$ for the graph tests, [independent-action matching](independent.md), diagonal activation and witness collisions. Failure for any one item would give a sequence $`T_0\to\infty`$ with arbitrarily large subsequent $`P,H`$ violating the corresponding estimate. The list is finite.
3. The private pool is now finite. For each configuration choose the first cylinder and the [backward section](pairs.md). For positive mass and each pair vector choose the arc cutoff $`L`$, triangle width $`B_*`$, modulus $`M`$ and real translation tolerance $`\epsilon`$. Take finite maxima of thresholds. Next let $`P`$ cover all cylinders, moduli and used primes and control the nonzero shifts, main-block law change and root iteration. With $`P`$ fixed choose $`R_0`$ depending on $`P,\epsilon`$, then $`H`$ sufficiently large that $`T^\xi>R_0`$, $`A_i\le T`$ and $`\log\log P=o(\log H)`$ along the sequence. This covers fixed-modulus prime estimates, periodic counts, smooth cutoff shifts and all configuration errors. No projection rate uniform in $`P`$ is used.
4. Return to one actual table, dividing only by $`Z`$. Charge each hit error against its bounded integrand. Estimate signed terms and pair terms in their own means, and use unconditional upper bounds on nonnegative matching terms. Given the finite integers, absolute continuity of the root makes the almost-everywhere separating inequality valid on hits for every $`s`$. Adding gives the strict negative contradiction. This yields the first usable affine test and pair elimination inside $`P_*^\dagger`$.
5. Enlarge one pair at a time by [the compression argument](pairs.md), then run through countably many partitions. For pure directions, a given compatible law might charge additional real hyperplanes. In the negative cell choose a new compatible law of relative density first. Test small rectangles off the finitely many extra frequency hyperplanes. Root Haar removes the other frequencies and the surviving $`c_i\xi`$ terms agree with plane Haar. Common moves only scale frequencies by the same rational. Subsequent relabeling, activation and [ascent](../book/31-ascent.md) start again with the result for **each** compatible law. The finite table need only serve its own prior list of moments.
