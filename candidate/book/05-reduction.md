# 5. Selecting one affine reciprocal factor

We reduce Input B of [Chapter 2](02-density.md) to classification of homogeneous phases, arithmetic approximation of a specified system and cancellation of functions outside the chosen factor on the same tables. The extension and pure phases must be fixed before choosing diagonal nets for individual rows.

## 5.1. Three propositions

Write $`S=\widehat{\mathbb Q}`$. An **affine reciprocal coordinate** $`\theta\in S`$ satisfies

```math
               \theta(sy)=\theta(y)/s+\beta(s,b),
```

where $`\beta`$ reads only the specified base $`B`$ and obeys the composition law for division. Unless we specify a Haar layer, no conditional distribution is prescribed. In expressions $`\mathbb E(f\mid A)=0`$, the function $`f`$ may live on other factors of the same joining.

**Proposition H (one phase).** Over any stationary base $`B/X`$, if the total system generated over the base by an affine reciprocal coordinate is ergodic, then the coordinate is Haar given $`B`$ or the extension is distal over $`B`$.

For a weakly mixing extension $`W/B`$ of an ergodic base $`B/X`$ define the orthogonality condition $`\mathcal O(f;W/B)`$ as follows. In every stationary joining satisfying both conditions below we require $`\mathbb E(f\mid A_1)=0`$.

* $`H\supset B`$ and given $`H`$ the law of $`W`$ is still $`W\mid B`$.
* $`Q/H`$ is one affine reciprocal Haar layer of at most countable dimension and $`A_1/Q`$ is distal.

Either layer can be trivial and $`H`$ need not be ergodic. Dimensions can vary on invariant pieces or be padded with independent phases. The first condition specifies relative independence of $`W`$ and $`H`$, leaving the dependence of $`W`$ on $`Q`$ open.

**Proposition S (specified system).** For every ergodic tower

```math
                 X\subset B\subset C\subset A
```

with $`B/X`$ distal, $`C/B`$ a single affine reciprocal Haar layer and $`A/C`$ distal, there is an ergodic system $`\widetilde A`$ covering $`A`$ and a pure reciprocal phase system $`X\times\Sigma`$. For every four-position row we can fit the $`\mathcal T^{\Sigma,+}`$ targets of $`\widetilde A`$. Any finite list may include the following further tests.

1. All product moments of other ergodic distal systems $`D/X`$, with independent endpoints given the respective $`X`$ coordinates.
2. Product moments of individual extra reciprocal phases over these $`D`$, provided the twist is nonzero by the criterion modulo compact classes below. The target makes endpoints $`(D,\theta)`$ independent given $`X`$ and the phase Haar given its own $`D`$. Only the respective projected targets of these extra extensions are required.
3. Independent action errors. Take a standard probability-preserving $`G`$-action $`(W',\rho,R_s)`$ and a bundle $`V`$ of countable vector spaces over the rationals or a prime field, with $`G`$-transport $`M_s`$. Over $`X\times W'`$ let $`V_f`$ be the essential span of all equivariant subbundles of bounded rank. It reads only $`W'`$ as proved below. Draw $`w`$ from $`\rho`$ and put $`w_i=R_{a_i}w`$. For four fixed measurable sections $`v_i(w_i)`$ the probability of the following event must fit zero.

```math
          \sum_i M_{a_i}^{-1}v_i(w_i)=0,\qquad
              v_j(w_j)\notin V_f(w_j)\text{ for some }j.                \tag{5.1}
```

Sections may vanish identically. This probability depends only on the table, and $`W'`$ need not be ergodic. Systems arising only in a limit are not presumed available as readings in a finite experiment.

**Proposition R (remainder).** Under the finite fitting of Proposition S and the phase and observation criteria proved below, for each $`c`$ one can choose a [diagonal net](04-tables.md) retaining the targets of the specified $`\widetilde A`$ and satisfying the following. For any ergodic base $`B_1/X`$ and weakly mixing extension $`W_1/B_1`$ take bounded tests $`f_j`$. If at some slot $`i`$ we have $`\mathcal O(f_i;W_1/B_1)`$, then

```math
                  \lim\mathbb E_{a,x,b}
                   \left|\int\prod_j f_j(a_j w)\,d\nu_b^{W_1}(w)\right|^2=0 .
                                                                        \tag{5.2}
```

Here $`b\sim B_1\mid x`$. The net depends only on $`c`$ and the specified system and must work simultaneously for all these weakly mixing extensions.

We next select the input of S using H and relative ergodic theory alone. The quantifier over all independent base extensions $`H`$ in $`\mathcal O`$ requires special attention when using a countable sequence of constructions.

## 5.2. Descending a correlated phase to a distal base

**Lemma 13.** Assume H. Let $`B`$ be ergodic, $`W/B`$ weakly mixing and $`f\in L^\infty(W)`$. Suppose $`W,H_0,\theta`$ are joined with $`H_0\supset B,\ W\mid H_0=W\mid B`$ and $`\theta\in S`$ an affine reciprocal Haar coordinate over $`H_0`$. If for some $`q\ne0`$

```math
          \mathbb E[f(w)e(\theta(q))\mid H_0]\ne0 ,
```

then there is an ergodic joining of $`W`$, an ergodic distal extension $`D/B`$ and an affine reciprocal Haar coordinate $`\psi`$ over $`D`$ with $`W\mid D=W\mid B`$ and

```math
                    \mathbb E[f(w)e(\psi(q))\mid D]\ne0.             \tag{5.3}
```

**Proof.** Choose a bounded $`H_0`$ multiplier witnessing a nonzero integral. Pass to a typical ergodic component of $`C_0=(W,H_0,\theta)`$ preserving a nonzero integral. By [Lemmas 5 and 7](03-systems.md), $`W\vee H_0`$ and $`H_0\vee\theta`$ are separately weakly mixing over $`H_0`$, so their individual conditional laws persist. Now $`H_0`$ is ergodic too. Put

```math
                 H=D(C_0/H_0),\qquad D=D(H/B).
```

where $`D(\cdot/\cdot)`$ denotes the maximal distal factor. By Lemma 6 the individual conditional laws of $`W`$ and $`\theta`$ given $`H`$ remain unchanged. Both $`C_0/H`$ and $`H/D`$ are weakly mixing. Since $`\theta`$ given $`(w,h)`$ is not identically Haar, H gives

```math
                           C_0/(W\vee H)\ \text{is distal}.               \tag{5.4}
```

The twist of $`\theta`$ still reads only $`H_0`$, so H applies even if $`H`$ contains some phase information.

Write

```math
 \eta_{w,h}=\mathcal L(\theta\mid w,h),\quad
 v(w,h)=\int e(\theta(q))\,d\eta_{w,h},\quad
 \rho_d=\mathcal L(w\mid d),\quad \tau_d=\mathcal L(h\mid d).
```

Given $`(w,d)`$ take two independent copies $`(h_i,\theta_i)`$ for $`i=1,2`$. Then $`w,h_1,h_2`$ have product law given $`d`$. For $`u=\theta_1-\theta_2`$,

```math
      \mathbb E[e(u(q))\mid h_1,h_2]
          = \int v(w,h_1)\overline{v(w,h_2)}\,d\rho_d(w).
```

The right side is not identically zero since $`v`$ is a nonzero Hilbert–Schmidt kernel on a positive-measure set of $`d`$ and the right side is its product with its adjoint.

Pass again to a typical ergodic component, using a fixed $`(h_1,h_2)`$ multiplier to retain this nonzero correlation. The individual laws of both $`C_0`$ copies persist. The law of $`(w,h_1,h_2)`$ also persists since the independent product of $`W\vee D,H_1,H_2`$ over $`D`$ is relatively weakly mixing and $`D`$ is ergodic. Within this component we replace the independent drawing formula by two applications of disjointness of weak mixing and distality.

1. Given $`(w,h_i)`$ the other endpoint $`H_{3-i}`$ is a weakly mixing pullback of $`H/D`$. By (5.4) it is conditionally independent of copy $`i`$ of $`C_0`$. Hence the law of $`\theta_i`$ given $`(w,h_1,h_2)`$ remains $`\eta_{w,h_i}`$.
2. Given $`(h_1,h_2)`$ each $`(w,\theta_i)`$ has the pulled-back law of $`C_0/H_i`$, hence is relatively weakly mixing. The coordinate $`u`$ transforms by division plus the difference of the twists and is not identically Haar given this pair of bases. Its joining with the pair is ergodic, hence relatively distal by H. Thus $`u`$ is conditionally independent of each individual $`(w,\theta_i)`$.

Given $`h_1,h_2,u`$, therefore, $`w`$ still has law $`\rho_d`$. Conditioning further on $`w`$ leaves the individual phase laws $`\eta_{w,h_i}`$ with their difference fixed. Thus

```math
                \eta_{w,h_1}=(+u)_*\eta_{w,h_2}
                        \quad(\rho_d\text{-almost every }w).              \tag{5.5}
```

For almost every $`d`$, independent draws $`h_1,h_2`$ consequently give two laws $`\lambda_h=\mathcal L(w,\theta\mid h)`$ differing by a single phase translation common to all $`w`$.

Embed the standard space of $`W`$ by a Borel map with Borel inverse on its image into a compact metric space. Translation orbits under $`S`$ in the probability space are compact. By (5.5) the orbit is constant given $`d`$. Use compact selection as in [§3.3](03-systems.md) to choose a representative $`\lambda_d^*`$ with $`\lambda_h=(+F(h))_*\lambda_d^*`$. It retains the original conditional law of $`w`$ and the Haar phase marginal. The modulus of the conditional integral in (5.3) agrees with that of the original integral conditional on $`H`$. For every admissible $`s`$, the law $`\lambda_{sd}^*`$ differs by a translation from the image of $`\lambda_d^*`$ under $`(w,\psi)\mapsto(sw,\psi/s)`$ since the original $`\lambda_h,\lambda_{sh}`$ have this property. Choose translations measurably along arrows and use the tree construction of [§3.1](03-systems.md) to ensure composition.

Take an ergodic component of the new joining preserving a nonzero integral for (5.3). Both $`W\vee D`$ and $`\psi\vee D`$ are weakly mixing over $`D`$, hence ergodic, so these two marginals persist. No weak mixing assertion for the joint extension is needed. ∎

## 5.3. A single ergodic cover

**Lemma 14.** Assume H. Every ergodic $`W_0/X`$ has an ergodic cover $`W`$ with

```math
 X\subset B=D(W/X)\subset C\subset A=D(W/C)\subset W,\quad
                  C/B\text{ is one affine reciprocal Haar layer}.
```

Then $`W/B`$ is weakly mixing and every bounded $`f(W)`$ satisfying $`\mathbb E(f\mid A)=0`$ has $`\mathcal O(f;W/B)`$.

**Proof.** Starting with $`W_0`$ allow further ergodic extensions retaining at most countably many designated $`S`$ coordinates. Each transforms by division plus a twist reading only the maximal distal base $`B`$ at its designation. We may start with an empty list. In every further extension the old $`B`$ lies in the new $`B'`$, the extension $`B'/B`$ is distal and the old $`W`$ given $`B'`$ still has law $`W\mid B`$. For the current $`W`$ take $`C`$ generated by $`B`$ and all designated coordinates. Each fixed rational combination is Haar given $`B`$ or distal over $`B`$ by H. In the latter case it is already measurable on $`B`$ by maximality. Directions readable on $`B`$ form a rational subspace. Choose a basis of a complement. Its coordinates are jointly Haar given $`B`$ since every nonzero character evaluates some unreadable direction at 1. The old $`A`$ lies in the new $`A'`$ since the old $`C`$ is retained and its distal tower remains distal upon pullback.

These extensions compose and admit countable inverse limits. The limits are ergodic since an invariant function projects to constants at every stage. The stagewise distal bases still lie in the maximal distal base at the limit, where we repeat the construction with all designated coordinates. Saturate the projection norms of $`W`$ tests onto $`A`$ as follows. Register a countable $`L^2`$-dense family at each stage. Revisit every registered test repeatedly, choosing an allowed extension whose projection norm onto $`A'`$ approaches the supremum available at that step with errors tending to zero on revisits. Existing norms increase weakly and attainable suprema decrease weakly since later extensions remain extensions of earlier stages. At the limit no further extension increases the norm of a registered test. Nested projections and joint density give

```math
                    \mathbb E(f\mid A')=\mathbb E(f\mid A)
                              \quad(f\in L^2(W)).                    \tag{5.6}
```

This implements the projection increment method of [Austin, 1309.4315v4, Theorem 3.5](https://arxiv.org/pdf/1309.4315v4#page=13) for these extensions.

In this saturated system take $`f\perp A`$. If any joining of §5.1 has $`\mathbb E(f\mid H,Q)\ne0`$, some fixed nonzero rational direction yields the one-phase correlation of Lemma 13. The zero frequency already vanishes and padding varying dimensions by independent phases leaves the conditional mean unchanged. Lemma 13 gives an allowed ergodic extension with the new distal $`D/B`$ inside $`B'`$. Designate the new phase. Now (5.3) contradicts (5.6), proving every such $`f`$ orthogonal to $`H,Q`$.

For any bounded $`F(W)`$, multiplying $`F-\mathbb E(F\mid A)`$ by an arbitrary bounded $`A`$ function preserves orthogonality to $`A`$. Hence in the joining

```math
                   W\mid(A,H,Q)=W\mid A .
```

Since $`W/A`$ is weakly mixing, Lemma 6 preserves this identity after adjoining the distal layer $`A_1`$ over $`Q`$. This proves the orthogonality condition. ∎

## 5.4. Combining the propositions

Apply Lemma 14 to $`W_0`$ of [Proposition 2](01-base.md), fixing $`W,B,C,A`$. By S fix $`\widetilde A`$ and $`\Sigma`$. Take

```math
                      \widetilde W=W\times_A\widetilde A .
```

This is ergodic since $`W/A`$ is weakly mixing. For each $`c`$ take the net from R. Read bounded tests of $`W_0`$ on $`W`$ and replace them one slot at a time by conditional means over $`A`$. Each difference vanishes in the limit by Lemma 14 and (5.2). Indeed keep arbitrary fixed bounded tests at the other positions, condition first on the $`B`$ root and apply Cauchy–Schwarz. Fixed bounded base multipliers preserve the estimate.

The specified targets retained on this same net by S and R now give the product moment limit

```math
       \int_X\int_{\sum c_i\eta_i=0}
                  \prod_i\mathbb E_{\widetilde W}(F_i\mid x,\eta_i)
                                                        \,dm_c\,d\mu(x).
```

by definition of relative product since $`W\mid\widetilde A=W\mid A`$. Under (2.2) all sufficiently high genuine table moments vanish. The nonnegative target thus gives Input B. Base tests in S and Lemma 8 give Input A. [Chapter 2](02-density.md) now yields (1.2) and effective certificates, subject to H, S and R. This chapter establishes the reduction.

---

[Previous · 4](04-tables.md) · [Contents](README.md) · [Next · 6](06-arrays.md)
