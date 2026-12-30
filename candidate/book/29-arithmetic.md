# 29. The first four-slot experiment

The [technical supplements](../notes/README.md), in particular the [experiment](../notes/experiment.md) and [arc estimates](../notes/arcs.md), form part of this proof. The sampling and second-moment methods come from OpenAI Codex and Cinna Davis, [*Sampling*, §§2–6](https://github.com/1337isnot1337/solved-conjectures/blob/43c68bf241d34a130975e3b04fb53048053a3d6a/results/erdos-301-density/transfer/sampling.md) and [*Second moment*, §1](https://github.com/1337isnot1337/solved-conjectures/blob/43c68bf241d34a130975e3b04fb53048053a3d6a/results/erdos-301-density/ordinary/second-moment.md). The mixing assertion for the modified weights requires a further argument.

**Arithmetic Proposition 57.** Over $`X`$ take an ergodic compact group extension and a family of reciprocal phases of at most countable dimension with independent Haar law over this layer. The twist has the form $`j_{sx}(a(s))`$, where $`a`$ is a homomorphism from the positive multiplicative rationals to the additive adele group, with the readings legal almost everywhere for each arrow. Use the weak and strong directions defined below. Assume there is no nonzero strong direction and allow a preliminary change of a basis of weak directions to diagonal terms, using corrections from the preassigned compact layers and transfer functions. Then [§4.1](04-tables.md) admits finite fitting with endpoints conditionally independent given the base points, retaining the signed two-point inner products and (5.1). General nonadditive valuation tails enter separately in Chapter 30.

For one rational direction write $`A_{pq}=a_p(q)`$ with output place $`p`$ and input prime $`q`$. The direction is *weak* if all the following hold.

* For some $`c\in\mathbb R`$ and, at each fixed finite place $`\ell`$, some $`L_\ell\in\mathbb Z`$,
  ```math
   \sum_q\frac{\min(1,|a_\infty(q)-c\log q|^2)}q<\infty,
   \qquad \sum_{q:\,a_\ell(q)\notin\ell^{-L_\ell}\mathbb Z_\ell}\frac1q<\infty .
  ```
* Off the diagonal, after deleting finitely many rows and a sparse set of columns, $`A_{pq}\in\mathbb Z_p`$ everywhere.
* After deleting sparse sets of rows and columns, the remaining off-diagonal entries satisfy
  ```math
   \sum_{p\ne q:\,A_{pq}\notin p\mathbb Z_p}\frac1{pq}<\infty .
  ```

A *strong* direction is weak and has a sparse set of primes with $`A_{pp}\notin\mathbb Z_p`$. These conditions define rational subspaces, since nonzero rational scaling changes valuations in only finitely many rows and sparse sets are closed under finite unions.

## 29.1. Genuine tables and single-endpoint weights

First fix the separating margin, matrix coefficients, frequencies and common dilations of §29.3. Choose real and small-prime boxes and $`d_i,b_i,\tau_i,a_i,q_*`$ as in the [experiment](../notes/experiment.md). The entries $`b_i=h c_i/d_i`$ form a primitive integer vector. The private and main prime ranges supply $`A_i,E_*`$ and the six edge factors $`x_{ij}`$. Put
```math
 W=\prod_{i<j}x_{ij},\quad U_i=W/\prod_{j\ne i}x_{ij},\quad
 Y_i=A_iU_i m_i,\quad D'=E_*W\prod_i A_i m_i.
```
For the semiprimes $`m_i`$, the bound $`w_i\ll H/m_i`$ on the weights $`w_i`$ holds after averaging over the dyadic bin of one prime. Use the weight and multipliers
```math
 Q\,1_{\sum b_iY_i=0}\prod_i w_i(m_i),\qquad N_i=d_i D'/Y_i .
```
All multipliers are integral, $`\sum c_i/N_i=0`$, and each pairwise ratio has a large prime witness. The genuine root time is $`Qu/D'`$. For fixed integer data the root law has bounded density. Outside the two ranges forced to be units, keep geometric valuations wherever the small-prime boxes impose no condition. Normalize the total mass $`Z`$ just once.

1. For each fixed private configuration $`\lambda`$ we have $`0<c\le Z_\lambda\le C`$. The constants depend only on the previously fixed boxes, although the threshold may depend on the configuration. Use the [arc estimates](../notes/arcs.md) with grid exponent $`5/2`$ in the four slots. For nonzero shifts sum $`L^{4/5}L^{-9/10}`$ over dyadic ranges. Apply the divisibility rate only after conditioning on the edges not containing the slot. A large denominator in two vacant slots comes from their common omitted edge. A large grid value in the third slot gives boundedly many candidates, to which the divisibility rate applies. Use the prime number theorem only after fixing the modulus.
2. Both the [single-endpoint density](../notes/experiment.md) and the colored density after removing and resampling one witness have second moments bounded by $`C_\lambda`$. When a root edge prime common to both observations changes labels, pay its reciprocal weight once. Given that it has entered the root, the probability of different colors in the two observations can be as large as $`2/3`$. Keep this overlap. If $`\Delta_j=0`$ while the other two determinants are nonzero, after excluding same-color nonroot coincidences at large primes the two nonroot witnesses must satisfy $`s_k\mid B'_l,s_l\mid B'_k`$ simultaneously. In the original observations the root products agree. In the observations with one deletion at most one root edge changes. Internal coprimality rules out the simultaneous divisibilities in either case. For the fully proportional part choose $`\gamma>2/\log3`$ and impose $`\gamma<2`$ to retain positive mass.
3. Let $`\nu_\lambda`$ fix only the private valuations and let $`\nu`$ denote the original product. Approximate the single-endpoint omission rate $`f`$ by a cylinder in $`L^2(\nu_\lambda)`$. Once the main range lies beyond that cylinder its integral agrees with that under $`Z_\lambda\nu_\lambda`$. For $`\nu'=\int (Z_\lambda/Z)\nu_\lambda\,d\mu(\lambda)`$, the private activation probability $`1/(p+1)`$, the reciprocal weights of the large witnesses and part 1 give $`\|d\nu'/d\nu\|_2\ll_{\rm box}1`$. Thus we can move the private range beyond a second cylinder in $`L^2(\nu)`$. In practice choose the second cylinder first, then the private pool, and finally the first cylinder separately for each configuration. This avoids circular dependence of $`C_\lambda`$ and the initial omission rate.

## 29.2. Signed terms and independent actions

First restrict the two-point terms to the essential-intersection projection $`P_*^\dagger`$. For the actual endpoints pay the real-window error $`O(\eta)`$ before transporting back the fixed small multipliers and private atoms. First remove the shared factor, then resample the frozen colors. The [pair estimates](../notes/pairs.md) justify both changes. If either iterated upper limit fails to vanish, concatenate disjoint ranges into a fixed partition and apply the essential-intersection projection, intertwining and cylinder approximation. Only then fix $`P,\epsilon`$ on the finite arcs and let $`R_0\to\infty`$. If the decreasing projections have nonzero intersection, [Lemma 37](17-freezing.md) with fixed frozen proportion $`1/3`$ produces a nonzero equivariant section of the original bundle. The cylinder approximation requires only uniform absolute continuity of the four colored marginals. This controls the mean signed inner product. It gives no bound after multiplication by an unknown function of the entire table.

For a product separated slot by slot we can replace the exclusive private law by independent slot laws **while retaining the integer equation and the weights**. The cost is $`O_{\rm box}((\sum_{p>P_0}p^{-2})^{1/2})+o_H(1)`$ by the density for primitive integral solutions and the [second-moment calculation](../notes/graphs.md). Combine $`A_i m_i`$ into a univariate mixed weight. For each denominator expand the sieve using $`d=q/(A_i,q)`$, allowing square factors in $`q`$. The [arc estimates](../notes/arcs.md) bound the fourfold convolution of the normalized weight pointwise by $`O(1/B)`$, where $`B=Q/U_i`$. If the integral of the circle-frequency supremum for one slot against the fixed common external parameter law tends uniformly to zero, the zero-shift moment of order $`3/2`$ and the remaining arc bounds force the full expression to tend to zero.

For (5.1) first specify one slot outside the finite part. The independent probability-preserving action absorbs the common multiplier $`sD'`$. Incorporate the small multipliers into the sections to obtain the equation
```math
         \sum_i M_{Y_i}(R_{1/Y_i}w)v_i(R_{1/Y_i}w)=0 .
```
Represent equality by Haar measure on the additive dual. Each color reads only $`Y_i`$ and the common parameters. If the original nonnegative term fails to vanish, the preceding argument gives a positive lower bound for the integral of the frequency supremum in this specified exceptional slot. Transport away its $`U_i`$ and form the graph of the integer $`n=A_i m_i`$ and the transported label. The sixteenth moment gives a sum of squares $`\gg 1/B`$ for the eightfold convolution, while the first-coordinate fourfold convolution is $`O(1/B)`$. The [vertical projection argument](../notes/graphs.md) places the labels of a positive mass of points in a subspace of bounded rank. It takes only one lift of an integer projection generator and hence works over prime fields as well.

In the [limiting coloring argument](../notes/independent.md) include a Boolean test for linear independence for every finite tuple of indices. This preserves the rank bound even when rational coefficients are unbounded. Restrict to subspaces not contained in $`V_f`$ before taking square roots of atoms. On the set of subspaces not contained in $`V_f`$ the matching argument gives a nonzero equivariant field. Its entries of largest absolute value form a nonempty finite family. Restrict to a positive-measure invariant part with bounded family size. Their sum gives a finite-rank equivariant subbundle, a contradiction. Here $`V_f`$ itself reads only $`w`$, because it is covariant under both the independent action and synchronous transport. Composing them gives invariance under moving $`X`$ alone. Individual subbundles need not have this property.

## 29.3. Common dilations and phases

Treat the compact group and additive phases together. For the predictable abelian quotient $`\pi:K\to Q_K`$ let $`P_K`$ be the subgroup with all four quotient coordinates equal. In the orthogonal complement of the $`P_K`$-fixed space of the given finite representation, use the proper stabilizer of each unit vector, local detection and a finite cover to obtain a uniform contraction. At each step choose a row of largest norm in the current matrix and multiply on the right by a two-point average. The squared Hilbert–Schmidt norm decreases by a fixed proportion. Then dilute the weights by disjoint binary splittings near the identity. Require all common dilations $`s`$ to have compact group transports near prescribed matrices $`e_s`$ on a set of high relative density. The [supporting calculations](../notes/compact.md) give the classification of infinite-order characters, sampling of the full unit remainder, recurrence conditioning and preservation of the required hits under binary splitting. Choose the actual boxes and prime lower bounds of §29.1 only afterwards.

Haar measure at a genuine root forces $`\sum \xi_i/N_i=0`$. Reduce modulo the large witness on each edge. Only the two endpoints of this edge have unit values of $`Y_i`$. Elimination with $`\sum b_iY_i=0`$ leaves only $`\xi_i=c_i\xi`$ among the fixed finite frequencies. Write $`H(\xi)=\sum_i c_i\beta(N_i,y)(\xi)`$. The extra completely additive increments after a common dilation cancel in the row sum. In a matrix term with nonzero $`\xi`$ use unitarity to remove the unknown root transport. Square before removing the hit indicator. The normalized upper bound becomes
```math
 \left(\sum_s w_s^2+
   \max_{s\ne s'}|\mathbb E e(H((1/s-1/s')\xi))|\right)^{1/2}.
```
Dilution makes the first term small. For the second, integrate the genuine root first and then test the numerator $`\sum b_iY_i(a_j(d_i)-a_j(Y_i))`$. At a fixed real place majorize the bounded window by a squared sinc with compact frequency support. At a fixed finite place integrate over the unit ball. For many places first use the private-range unit integrals to reduce to an integrality event. Only now apply the change of law in §29.2. For a purely diagonal term with a nonsparse nonintegral diagonal, keep the original law and use the probability of a single private hit directly. The [graph estimates](../notes/graphs.md) and [supporting calculations](../notes/joint.md) give the inverse arguments for these cases. At zero frequency only quotient characters remain on the $`P_K`$-fixed space. Nontrivial terms are controlled by the nonpretentious multiplicative estimate and the constant term gives precisely the conditional product of endpoints.

## 29.4. Removing the two-point projection restriction

First fix the common dilations and boxes, $`P_0`$, the private pool and the precision for each configuration. Only afterwards choose the start $`P`$ of the main range, the moving endpoint $`R_0`$ and $`H`$. Control each of the finitely many signed terms by its mean and the nonnegative cost by the upper bound obtained on removing the hit condition. Substitution in the same separating inequality gives a contradiction.

Finally enlarge from the essential intersection one pair at a time. Enlarge the old allowed subbundle $`J`$ to $`\overline{J+\ker P_\lambda^\dagger}`$. Use two independent frozen groups with large-prime units cancelling pairwise within each group. The active averaging of §28.2 yields a two-endpoint contraction $`K_{ij}`$ whose old compression vanishes. Take the direct integral over the common external parameters, integrate over the frozen data of the other group and multiply by arbitrary cylinders in those data. The range lies in $`P_\lambda`$, and likewise for the adjoint. Consequently
```math
        K_{ij}=P_\lambda^\dagger(x_j) K_{ij}P_\lambda^\dagger(x_i).
```
This annihilates the newly added kernel at either endpoint without requiring $`P_J`$ to commute with the new projection. If the active intensity vanishes at a place, extend only to the saturation and use zero elsewhere. Exhaust the six pairs and the countable essential intersection, controlling the error by single-endpoint projection differences. This removes the restriction and completes the argument for Proposition 57 subject to the full arithmetic and localization estimates in the [supplements](../notes/README.md), with the order of choices in [joint fitting](../notes/joint.md). ∎

---

[28](28-system.md) ← [Contents](README.md) → [30](30-original.md)
