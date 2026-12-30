# 11. Composing tables with different coefficients

The hypotheses of [§9.1](09-membership.md) on the original nets suffice for the conclusions over both fields in [Theorem 18](08-fields.md). The new nets are chosen before the bundles to be tested.

**Theorem 25.** Fix $`k=3`$ or $`4`$. Assume the original nets for all rows satisfy §9.1 and have the phase-plane conditional product target for the same designated system. Whenever (5.1) is to be retained, each net must already test the corresponding independent actions on all measurable sections. Product tests for each additional projection include all bounded single-end observables and hence all fixed rational precompositions at individual endpoints. We assert preservation of $`P_2`$ over arbitrary bases and of all signed two-point inner products only when already available on each original net.

Then each row has a new diagonal net retaining the designated targets, required lower-order square properties and simultaneously prescribed independent-action errors (5.1), with $`R=R_0`$ for every weakly mixing countable vector bundle over every ergodic base. Use the chosen frame for four rational slots. For three slots include every three-element subset of positions. In particular, Theorems 18 and 16 give

* $`P_3`$ for weakly mixing extensions over all ergodic bases when $`k=3`$,
* (5.2) of [Proposition R](05-reduction.md) when $`k=4`$.

## 11.1. Order of sampling and common stationarity

Fix an outer experiment from the original net for $`c`$. Anchor at position zero, with dilation $`a_0=1`$. Each root density $`w_a`$ includes the mass of its table. For each table set

```math
          d=d(a)=\lambda(c_i/a_i)_i,\qquad \lambda>0,
          \qquad d\text{ a primitive integer row}.
```

The genuine table equation gives zero sum and the same sign pattern for $`d`$. For this $`a`$ take the original net for $`d`$ as the inner experiment, with dilations $`r`$, $`r_0=1`$, and root densities $`v_r`$ depending on $`a`$ and including table masses. Use

```math
                 b_i=a_i r_i,\qquad
                 w_a(x)v_r(x)\,1_{\{\forall i:\ b_i x\ \text{ is admissible}\}}\,d\mu(x).
                                                                         \tag{11.1}
```

Here $`b_i`$ denotes only a dilation. Sum and normalize by the total mass. The table $`b`$ satisfies the exact equation for $`c`$. With the outer experiment fixed, diagonality of admissibility indicators at $`r_i x`$ and $`x`$ makes the discarded mass tend to zero in the inner limit, so total mass tends to one. Inner heights can absorb the finitely many losses from dilation ratios for each fixed outer experiment. Every finite step still has bounded densities and finitely many tables.

First take the respective inner limits for the finitely many $`a`$ at a fixed outer index, then the outer limit. Each inner index occurs only in its own table's terms, so one may take a finite ultrafilter product followed by an outer ultrafilter sum. Equivalently, direct the choices by finite lists of established bounded test limits and error requirements, tolerance and height, choosing a finite experiment approximating them simultaneously each time. The explicit nonnegative upper bounds for total variation below may also be listed. This realizes a single diagonal net without uniform inner rates in $`a`$.

For base rectangles, fixed $`a`$ first gives the integral of the observables at $`a_i x`$ weighted by $`w_a`$. The outer limit gives the base diagonal. For common stationarity retain the dilations themselves. For any table $`t`$ write

```math
   D_t=\{x:\ \forall i,\ t_i x\in X\},\qquad
   E_t=\{x:\ x,sx\in D_t\}
```

including $`t_0=1`$. Extend densities by zero off their table domains. For fixed $`s,a`$, after the original partially measure-preserving change of variables, the total variation error retaining $`(a,r)`$ is bounded by

```math
    \sum_r\int_{E_b}|w_a(x)v_r(x)-w_a(sx)v_r(sx)|\,d\mu(x).
```

Restrict further to $`E_r`$ with vanishing loss. For the term at $`x`$, use diagonality of the admissibility indicators for $`s`$ at the inner endpoints $`r_i x`$, since $`E_b`$ ensures $`s x`$ is admissible. For the term at $`sx`$, change variables by $`s`$ and use its inverse. The density $`w_a`$ is bounded. On this common domain inner stationarity allows replacement of $`v_r(sx)`$ by $`v_r(x)`$. For the remaining domain conditions use diagonality between $`r_i x`$ and $`x`$ of the indicators for fixed $`a_i,s a_i,s`$. The limsup of the error is bounded by

```math
                   \int_{E_a}|w_a(x)-w_a(sx)|\,d\mu(x).
```

After finite summation this tends to zero by outer stationarity. Pushing forward to $`(b,x)`$ does not increase total variation and both sides use the same normalization. This gives all three requirements of [§4.3](04-tables.md).

## 11.2. Retaining previous fits

For the designated system, replace the inner function at endpoint $`i`$ by $`F_i\circ U_{a_i}`$, extended by zero. The inner plane maps isomorphically to the $`c`$-plane by $`\eta_i\mapsto\eta_i/a_i`$, and the conditional laws are transported at each endpoint. This gives the $`c`$ target given $`(a_i x)_i`$, weighted by $`w_a(x)`$. Only base diagonality is needed in the outer limit. Indeed, partition the values of the finitely many conditional means $`x\mapsto h_i(x,\cdot)`$ into cells of small diameter in $`L^1(\Sigma)`$ and keep finitely many cells covering all but small probability. The plane marginals bound the cost of replacement by the sum of the single-end errors. The outer net converges on each cell indicator and the discarded part is also controlled by single-end marginals. This applies to each separately prescribed projection target, including other distal systems with trivial $`\Sigma`$.

For conditional square errors likewise precompose by $`U_{a_i}`$, since on admissible domains the genuine joint kernels and conditional means correspond individually. For the independent actions in (5.1) use the labels

```math
                  v_i'(w)=M_{a_i}(w)^{-1}v_i(R_{a_i}w).
```

Transport preserves membership in $`V_f`$. At a fixed outer experiment the weights are bounded, so these nonnegative errors still vanish without invoking any additional signed cancellation. This retains $`P_2`$ for arbitrary bases and the available $`P_{k-1}`$ over ergodic bases simultaneously.

## 11.3. A two-point test on the outer net

Take $`B,A,T`$, the $`H`$ of Lemma 20 and the $`\mathcal C_\infty`$ of Proposition 24. These are used only in the proof and leave (11.1) unchanged. For fixed measurable sections $`\ell_i`$ and $`j\in I`$ consider, with $`h\sim H\mid x`$, the event

```math
       \sum_{i\in I} L_{b_i}(h)^{-1}\ell_i(b_i h)=0,\qquad
                             \ell_j(b_j h)\notin T_{b_j h}.           \tag{11.2}
```

The labels are pulled back to $`H`$, so the probability is the same as over $`B`$. For fixed $`a`$ the inner sections are

```math
              u_i(h_i)=L_{a_i}(h_i)^{-1}\ell_i(a_i h_i),\qquad h_i=r_i h.
```

extended by zero. By composition of transport, the inner limit is read from the corresponding relation membership indicator on $`\Omega_{d,I}`$. Discrete indices can be truncated using single-end marginals even with fixed $`w_a`$ and admissibility indicators. Equivariance of $`T`$ puts the inner match corresponding to (11.2) outside $`R_0`$.

By Proposition 24 all $`[h_i,u_i(h_i)]`$ of that match have **one common** index in $`\mathcal C_{\infty,x}`$, in the same indexing system for all possible $`d`$. Fix $`n\in I,\ n\ne j`$. Retain only these two endpoints and drop the relation event and the other positions. Given $`x`$, $`h_j,h_n`$ are independent, so the limiting inner mass is at most

```math
      \int w_a(x)\left\langle P_{a_j}(x)^{-1}f_j(a_j x),
                             P_{a_n}(x)^{-1}f_n(a_n x)\right\rangle
                                                               \,d\mu(x),\tag{11.3}
```

where $`P_s`$ denotes transport on $`\ell^2`$ by the index bijection and

```math
           f_i(y)(\lambda)=
            \Pr_{h'\mid y}\{[h',\ell_i(h')]=\lambda\},
                          \qquad\lambda\in\mathcal C_{\infty,y}.
```

Unindexed labels contribute nothing. Each $`f_i`$ is nonnegative with $`\ell^1`$ norm at most one and is independent of the outer table $`a`$. The bound uses $`[s h,L_s u]=P_s[h,u]`$ and the known two-end marginal. Independence is used before conditioning on any inner relation.

Average (11.3) over the outer net. The free vector bundle $`\mathbb F_2^{(\mathcal C_\infty)}`$ over $`X`$ has transport by permutation of indices. It is weakly mixing, since otherwise the union of supports of a nonzero finite equivariant label family would give a finite equivariant index family still present. Apply $`P_2`$ to the dual Haar layer of this bundle. For any two measurable index sections the probability of equality after inverse transport along the outer table tends to zero. Use zero for missing sections and count only events with both nonzero. Truncate each $`f_i`$ to the first $`m`$ enumerated indices at its endpoint. A finite union gives zero limit. Bound the tails by the integrals of the two $`\ell^1`$ tails, using outer base marginal convergence before sending $`m`$ to infinity. Thus (11.2) has limit zero under (11.1).

Intersecting over the countable enumeration and all positions puts every genuine match of the final net in $`T`$. This gives zero for three slots or positive characteristic. For four rational slots the retained $`P_3`$ gives injective projections, and (8.1) yields $`R=R_0`$. This proves Theorem 25. ∎

## 11.4. Refitting any compatible law after the three-slot step

**Corollary 26.** Assume the fitting conclusion of [Proposition S](05-reduction.md). Suppose for each finite list of additional systems there, their targets, the designated target and (5.1) can all be retained on original nets for all rows satisfying §9.1 with $`k=3`$. Then the same fitting of compatible laws can incorporate three-slot square errors for weakly mixing extensions over all ergodic bases, retaining $`P_2`$ available on the original nets and any two-point inner product tests retained throughout.

**Proof.** For the finite list at hand first use Theorem 25 to obtain the three-slot conclusion for each row with the diagonal targets of the designated and additional systems. Given the desired four-end compatible law, take a finite outer experiment fitting just its base tests. If signed two-point inner products are needed, first retain all such tests on the three-slot original nets and carry them through Theorem 25 as explained below. As in §11.2 use finitely many small cells for all conditional means, first controlling the complement by the marginals of the given compatible law. Include the cell indicators in the outer fit. For each fixed outer table use the resulting three-slot net for $`d(a)`$ as the inner experiment. The inner limit in (11.1) gives the projection targets given $`(a_i x)`$ and all known nonnegative errors vanish. For the new $`P_3`$ use tests precomposed slotwise by $`U_{a_i}`$. The outer experiment is fixed with bounded densities. A single finite experiment in the combined limit thus achieves the prescribed accuracy.

If the original nets include all two-point inner products, for fixed $`a`$ in each composition replace $`f`$ at endpoint $`i`$ by $`L_{a_i}^{-1} f(a_i x_i)`$, preprocessing the base multipliers likewise and extending by zero. The inner expression weighted by $`w_a`$ is still a two-point term since $`w_a`$ reads only the base point at inner position zero. These inner integrals tend to zero, so the tests survive both the composition of Theorem 25 and this outer fitting. If only nonnegative $`P_2,P_3`$ and the additional system targets are subsequently needed, the other signed inner products may be dropped from Theorem 25 onward. ∎

Both constructions therefore require diagonal original nets for all rows satisfying §9.1(2)–(3) while preserving the specified projections, starting with the available compatible-law fitting at each stage. The three-slot stage assumes only $`P_2`$. The four-slot stage has $`P_3`$ over ergodic bases. We do not assume that the new three-slot nets already satisfy conditions (2)–(3) for the four-slot original nets.

---

[Previous · 10](10-paths.md) · [Contents](README.md) · [Next · 12](12-real.md)
