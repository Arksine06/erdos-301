# 15. Excluding subbundles of positive finite rank in the relation quotient

Keep the hypotheses and notation of [Chapter 14](14-lift.md). Require also the zero targets of [§4.1](04-tables.md) for all two-point inner products on the original nets, retaining them in the refitting of [§11.4](11-composition.md). For real embeddings of Archimedean ordered groups see [Calderoni, Marker, Motto Ros and Shani, Theorem 2.1](https://arxiv.org/pdf/2010.08049#page=5). We use rational cuts directly.

**Proposition 32.** On any positive-measure invariant part of the single-axis environment or any stationary extension, $`R^\dagger`$ has no nonzero equivariant rational subspace bundle of finite rank. The same holds for $`R`$ over $`\mathbb F_p`$. In particular a nonzero witness at any endpoint cannot lie with positive probability in a countable union of equivariant finite-rank subspaces.

Over $`\mathbb F_p`$ positive finite rank yields a nonzero finite equivariant label family, excluded by Proposition 31. In the last assertion a rational witness must remain nonzero upon projection to $`A^\dagger`$. Intersect the relation with the inverse images of the subspaces. Injectivity gives finite rank. The quotient is essential for four rational slots. For instance $`A=\mathbb Q,\ L_s u=su`$ is weakly mixing but each genuine table has the relation spanned by $`(c_i)_i`$.

## 15.1. Minimal rank at one endpoint and resampling

Suppose a counterexample exists. Among all stationary extensions of this environment and all positive-measure invariant restrictions choose the least positive finite rank $`m`$ and a corresponding subbundle. Project to one endpoint to get an $`m`$-dimensional $`J\subset A^\dagger_b`$. Its base marginal is still the original ergodic law of $`B`$. Given $`b`$, only countably many $`J`$ are possible since finitely many basis vectors specify each. Take the finite family with conditional mass at least $`1/n`$ for $`n`$ making it nonempty, then a nonempty equivariant subfamily of least cardinality, possible since size is invariant. After normalization on this positive-measure branch, $`H_0=(b,J)`$ is an ergodic finite extension. Otherwise there would be a smaller nonempty invariant subfamily. The old branch projects onto it.

Over $`H_0`$ and any further extension of the base, $`J`$ has neither a positive-measure equivariant subbundle of rank strictly between zero and $`m`$ nor a nonzero finite equivariant label family for either transport. Otherwise take the conditional product with the old branch over $`H_0`$ and pull back along that endpoint projection, contradicting minimality or Proposition 31. If necessary extend trivially outside the branch and put the chosen subbundle equal to zero there.

Adjoin a random translation-invariant total order on $`J`$. Start with the lexicographic order in a measurable basis. Given a point of $`H_0`$, choose a starting point uniformly in its finite smooth column and transport that point's order back. As the prime range of the columns increases, take a common weak-star subsequential limit of conditional probabilities for the countably many sign cylinders. Order axioms are countably many finite sign constraints, so the limit is an order kernel. Each fixed arrow eventually lies in the column and the starting point is uniform there, giving transport compatibility. Partition according to new indices for finitely many relabeled entries on each arrow to preserve this compatibility in the weak-star limit. Take a typical ergodic component $`H`$ whose projection to $`H_0`$ retains its law. Over it $`J`$ has an equivariant total order and both exclusions above.

Now **resample tables over $`H`$ along the original net**, denoting the new relations by a subscript $`H`$. We claim that on a set of positive measure

```math
            \{u\in R^\dagger_H:\pi_i u\in J_{h_i}\}\ne0               \tag{15.1}
```

Indeed, on the old branch fix by countable enumeration original labels $`y`$ such that $`y\in R`$ and $`0\ne\bar y_i\in J`$ with positive probability, with bars denoting projection to $`A^\dagger`$. Put $`q(b)=\Pr_{H\mid b}\{0\ne\bar y_i\in J\}`$. Almost surely on this event in the old branch $`q(b_i)>0`$, so in the old environment $`\mathbb E[1_{\{y\in R\}}q(b_i)]>0`$ by absolute continuity of the branch projection. By [§4.4(2)](04-tables.md) this integral is precisely the corresponding resampling probability. Only the new single-end conditional law was used.

Take the saturation $`J^*`$ in $`A^\dagger`$. All endpoint images of the group in (15.1) lie in $`J^*`$. Otherwise projection of the original labels to the weakly mixing quotient $`A^\dagger/J^*`$ gives a nonzero genuine match on at most $`k-1`$ slots, contradicting $`P_{k-1}`$ over ergodic bases. Restrict from $`J^*`$ to $`J`$ at one endpoint at a time. At each step the image $`D'`$ at that endpoint is isomorphic to the current group, hence weakly mixing by Proposition 31. If the restriction killed it on an invariant part where it was nonzero, then $`D'\cap J=0`$, so $`D'\cap J^*=0`$ by [§9.2](09-membership.md), a contradiction. Hence

```math
        K=\{u\in R^\dagger_H:\pi_j u\in J_{h_j}\ \text{for all }j\in I\}
                                                                         \tag{15.2}
```

is nonzero on a positive-measure invariant event. There each endpoint still has the original ergodic law of $`H`$, so by minimality each projection is onto $`J_{h_j}`$. The original witness need not survive each restriction.

## 15.2. From order to a real embedding preserving values

In an ordered rational vector space, classify nonzero elements by mutual domination of absolute values by positive integer multiples. The elements up to any given class, together with zero, form a convex rational subspace. Strict increases of class increase dimension, so there are at most $`m`$ classes. The subspace below the highest is equivariant and proper, hence zero. Thus all nonzero elements have the same class. Choose a measurable positive $`e_h`$ and set

```math
           j_h^0(v)=\sup\{q\in\mathbb Q:q e_h\le v\}.
```

The cut is finite, positive on positive elements, and addition of upper and lower rational bounds gives rational linearity and injectivity. Changing the positive unit in the cut yields

```math
       j_{sh}^0(L_s v)=\exp(\rho(s,h))j_h^0(v),\qquad
       \rho(s,h)=\log j_{sh}^0(L_s e_h).
```

where $`\rho`$ is an ordinary real additive cocycle.

By (15.2) fix original label indices for which a genuine table match with all endpoint projections nonzero in $`J`$ has positive limiting probability. Write $`v_i(h_i)`$ for the projected measurable sections, set to zero when invalid. Transported back to the root they sum to zero in $`J_h`$. The largest absolute real value there is at most $`k-1`$ times the second largest. Writing $`z_i=\log|j_{h_i}^0(v_i)|`$ wherever nonzero, some two $`z_i-\rho(a_i,h)`$ differ by at most $`\log(k-1)`$.

Use the unitary bundle over $`X`$

```math
                    E_x=\int_{h\mid x}^{\oplus} L^2(\mathbb R)
                                                         \,d\nu_x^H(h),
```

with arrows transporting $`h`$ and translating the real coordinate by $`\rho(s,h)`$. At each endpoint take the indicator of an interval centered at $`z_i`$ of length $`2\log k`$, normalized by its $`L^2(\mathbb R)`$ norm, and the zero function at zero labels. Given the table and $`x`$, the two-point inner product is the integral over $`h\mid x`$ of the overlap fraction of the two intervals transported back to the root. It is nonnegative. On the matching event some pair has overlap fraction at least $`1/2`$. If $`E`$ had no nonzero equivariant section, all these averaged inner products would tend to zero, yet twice their sum bounds the match probability. This contradiction uses no multiplication of fitted signed inner products by the match indicator.

Thus a nonzero equivariant section exists. Its norm at $`h`$ is a positive constant by ergodicity. Take the left median $`u(h)`$ of its normalized squared density. Then $`u(sh)=u(h)+\rho(s,h)`$, giving an injection preserving real values exactly,

```math
               j_h=e^{-u(h)}j_h^0,\qquad j_{sh}L_s=j_h                 \tag{15.3}
```

## 15.3. Finite-dimensional conditional probabilities give a relatively compact layer

Let $`D=D(H/X)`$. In this section only, restrict the single-axis environment to $`K\ne0`$ and normalize. For two endpoints $`i,l`$, the isomorphisms in (15.2) give

```math
    \phi=\pi_l\pi_i^{-1}:J_{h_i}\longrightarrow J_{h_l},\qquad
    \ell=j_{h_l}\phi\in (J_{h_i}\otimes_{\mathbb Q}\mathbb R)^* .
```

using real-linear extension. The original pair law is $`H\times_X H`$. Its density after restriction is invariant, depending only on $`d_i,d_l`$ as in [§14.2](14-lift.md). Given $`h_i,d_l`$, the other endpoint $`h_l`$ still has law $`H\mid d_l`$, a weakly mixing pullback. The conditional law $`\nu`$ of $`\ell`$ given $`h_i,d_l`$ is transported by the inverse transpose at the first endpoint.

Such a finite-dimensional conditional probability determines a measurable equivariant metric on the real span $`E`$ of its support. Indeed $`E`$ is the image of $`\int zz^\top/(1+\|z\|^2)\,d\nu(z)`$. Dimension zero is trivial. Draw $`\dim E`$ independent samples conditioned on forming a basis $`B'`$, an event of positive probability by the definition of support. Set

```math
                       q(z)=\mathbb E_{B'}\exp(-\|(B')^{-1}z\|).
```

Transporting the basis and vector together preserves this quantity. Bounded convergence gives continuity, value one at zero and decay to zero at infinity. The open set $`q>1/2`$ is bounded and contains a neighborhood of zero. Its normalized Lebesgue second moment gives a positive definite quadratic form on the dual space, whose inverse gives the metric. In orthonormal frames transport is orthogonal. Polynomials truncated to balls give fiberwise dense finite-rank families indexed by degree and radius. Thus the extension by $`\ell`$ is relatively compact without any second moment assumption on $`\nu`$.

By [Lemmas 5 and 6](03-systems.md), $`\ell,h_l`$ are independent given $`h_i,d_l`$. Yet

```math
                            j_{h_l}(J_{h_l})=\ell(J_{h_i}).
```

The right side is countable for fixed $`\ell,h_i`$. Thus any measurably indexed value on the left has purely atomic law given $`d_l`$. A nonatomic part would give every such countable set measure zero, contradicting independence. For each endpoint and index this gives a countable list depending only on $`D`$, enumerating atoms by mass and real value. This is a single-end assertion and the single-end marginal was unchanged under the restriction.

## 15.4. Exact equality forces an excluded section

Return to the unrestricted net and the genuine matches of §15.2. By (15.3) the nonzero real endpoint values sum exactly to zero. Index them using the preceding lists, truncate tails by single-end marginal convergence and fix a tuple of indices retaining positive limiting probability. Use (12.1) for the corresponding fixed distal real functions, inserting zero at the unused position for three slots. At some active endpoint a nonzero $`u/t+v\in j_h(J_h)`$ holds on a positive-measure set for fixed real $`u,v`$. Indeed (12.1) first gives positive measure in a countable union of affine identities. Being nonzero and belonging to the image are single-end conditions, so one identity can be fixed.

Take a nonidentity return $`s`$ of positive measure to this set. The image is the same along the arrow. Subtracting the two values and dividing by the rational $`1/s-1`$ gives $`u/t`$ in the image and hence also $`v`$. Both membership events are invariant and therefore conull. At least one value is nonzero, and its unique measurable preimage is a nonzero equivariant section for $`s^{-1}L_s`$ or $`L_s`$, contradicting §15.1. This proves Proposition 32. ∎

---

[Previous · 14](14-lift.md) · [Contents](README.md) · [Next · 16](16-orbits.md)
