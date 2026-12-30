# 9. Participating labels and measurable subspaces

[Chapter 8](08-fields.md) leaves a criterion for genuine relations over two types of fields. This chapter and the next two reduce the **infinite-rank** difficulty to transport in a fixed abelian group. We need all rows with one negative and three positive coefficients. We take one original net per row and eventually use two layers of genuine tables with different coefficients.

## 9.1. Assumptions on the original nets

Fix $`k=3`$ or 4. For each primitive four-position row $`c`$ take a diagonal net. For three slots include all four three-element subsets $`I`$, with the net itself independent of $`I`$. Assume each original net satisfies the following.

1. Every weakly mixing extension over an ergodic base satisfies $`P_{k-1}`$. In any ergodic system $`B/X`$ any two positions have conditional product law given the common $`x`$. This follows from the distal targets and $`P_2`$ by [§4.4(3)](04-tables.md).
2. Take any weakly mixing countable vector bundle $`A/B`$ over an ergodic base, with field $`\mathbb F=\mathbb Q`$ or $`\mathbb F_p`$. For $`k=4`$ and $`\mathbb F=\mathbb Q`$ use $`T`$ and the frame from [§8.1](08-fields.md), with $`R_0`$ given by (8.1). In every other case put $`T=0,\ R_0=0`$. Over the single-axis environment $`R/R_0`$ is weakly mixing, meaning no nonzero finite equivariant label family under ordinary $`L_s`$ transport. For $`T=0`$ this is automatic by the injection of $`R`$ into each weakly mixing endpoint bundle.
3. **Commuting transport.** If on a fixed countable vector space all $`L_s(b)`$ belong to one countable abelian linear group, then $`R=R_0`$. In the rational four-slot case one may impose this after choosing the frame. The group need not be the positive rational multiplicative group. Its elements may be chosen measurably in $`s,b`$.

Parts 2 and 3 remain to be proved below. The next two chapters explain retention of the specified system and other experiment targets. Choose the original nets **before** selecting $`A/B`$ or its base extensions. Now fix such an $`A/B`$, with frame as needed. All conclusions use the same countable family of pairs $`(c,I)`$.

## 9.2. Algebraic saturation

The saturation $`S^*`$ of an equivariant subbundle $`S\le M`$ is the smallest subbundle containing $`S`$ with weakly mixing quotient, as in [Lemma 7](03-systems.md). Call it **saturated** when $`S=S^*`$ and **dense** in $`M`$ when $`S^*=M`$. Through the next two chapters density of subbundles always has this meaning, independent of real topology. Write $`\operatorname{sat}_M(S)`$ to indicate the ambient bundle.

* Stationary pullback commutes with saturation. Successive quotients covered by finite equivariant families retain that property on pullback. The remaining weakly mixing quotient stays weakly mixing by averaging uniform laws of new finite families over the original base.
* For any equivariant $`S,H\le M`$,

```math
                \operatorname{sat}_M(S)\cap H
                         =\operatorname{sat}_H(S\cap H).
```

Intersect the saturation chain with $`H`$. Each successor quotient embeds in the original successor quotient and thus remains covered by finite equivariant families, giving inclusion from left to right. For the reverse use $`H/(H\cap S^*)\hookrightarrow M/S^*`$. In particular if $`H`$ is weakly mixing and $`H\cap S=0`$ then $`H\cap S^*=0`$.
* If $`H`$ is saturated in $`M`$ and $`S\subset H`$, the saturations of $`S`$ in $`H`$ and $`M`$ coincide. Equivalently an extension of two weakly mixing bundles is weakly mixing, by projecting any finite family to the quotient then returning to the kernel. Saturation of finite direct sums is componentwise by combining the chains. Finite intersections of dense subbundles are dense by the intersection identity and transitivity of density. Equivariant homomorphisms pull dense subbundles back to dense subbundles by intersecting first with the image and pulling the chain back.
* For $`D`$ dense in $`M`$ each saturated $`S\le M`$ has $`(D\cap S)^*=S`$. Hence saturated subbundles agreeing in membership on $`D`$ coincide.

Compute these operations on the respective stationary systems. If passing to an ergodic component changes the original base marginal, equality of recomputed saturations cannot be assumed.

## 9.3. Positive probability forces finite support

Each $`(c,I)`$ has a single-axis limit $`\Omega`$ with $`b_i`$ and $`R`$ as before. For $`m\ge1`$ define $`C_m(b)`$ in $`A^m`$ by including a tuple $`u`$ exactly when in at least one such limit some $`i\in I`$ satisfies

```math
                     \Pr\{u\in K_i^m\mid b_i=b\}>0,\qquad K_i=\pi_iR.
```

Here the $`m`$ relations must occur in the **same** environment. Membership in $`R^m`$ is the product of finitely many membership indicators for $`R`$. This is exactly the genuine relation on the direct sum $`A^m`$. By [§8.1](08-fields.md), $`C_m`$ pulls back under base extension.

Take any ergodic base extension $`H/B`$ and a sequence of equivariant saturated subbundles $`U^n\le A^m`$ over $`H`$. Write

```math
            F_h(u)=(1_{\{u\in U^n_h\}})_{n\ge1},\qquad
                  \nu_{b,u}=\mathcal L(F_h(u)\mid b).
```

For an original net and $`i\ne j\in I`$ use countable indices to define

```math
         p(b,u;b',v)=
           \Pr\{(u,v)\in\pi_{ij} R^m\mid b_i=b,b_j=b'\}.
```

The pair of endpoints here has conditional product law over the common $`X`$.

**Lemma 19.** For almost every $`(b,b')`$ and all $`u,v`$, if $`p=p(b,u;b',v)>0`$ then

```math
                 \nu_{b,u}=\nu_{b',v},\qquad
      \nu_{b,u}\text{ has at most }\lfloor1/p\rfloor\text{ support points,}
       \quad\text{each of mass }\ge p.                                    \tag{9.1}
```

Consequently for almost every $`b`$ and every $`u\in C_m(b)`$ the entire membership sequence has only finitely many possible conditional values.

**Proof.** Repeat the experiment on $`H`$ using the same net, retaining the old environment. Given that environment the individual $`h_i`$ has law $`H\mid b_i`$ since the actual old environment reads only the table and old root. Given only $`b_i,b_j`$, the endpoints $`h_i,h_j`$ are independent by §9.1(1) applied to $`H`$ since the common $`x`$ is known. This latter conditioning omits the relation.

For each $`U^n`$ all endpoints of every genuine relation have identical membership indicators. Otherwise projecting to the weakly mixing $`A^m/U^n`$ would give a nonzero proper submatch, contradicting $`P_{k-1}`$ as in [§4.5](04-tables.md). Impose this simultaneously for all countable indices and $`n`$. Given $`b_i=b,b_j=b'`$ and a hit of $`(u,v)`$, the two membership sequences thus agree and each retains its single-endpoint conditional law. Denote that common law by $`\nu`$. For any finite binary cylinder $`D`$,

```math
                         p\,\nu(D)\le\nu(D)^2,
```

since the right side requires only that both sequences lie in $`D`$, without the hit. Each positive cylinder therefore has probability at least $`p`$. Taking nested limits gives (9.1). For a participating tuple fix a participating $`i`$ and any other $`j`$. A positive-measure set of $`b'`$ and countably indexed choices of $`v`$ must yield $`p>0`$. Taking a countable union over rows proves the last assertion. ∎

## 9.4. A base determining all subsequent membership indicators

**Lemma 20.** There exists an ergodic stationary extension $`H/B`$ such that on every further ergodic extension $`Y/H`$ membership in any equivariant saturated subbundle $`S\le A^m`$ restricted to $`C_m`$ reads only $`H`$, simultaneously for every $`m`$.

**Proof.** Multiply the $`B`$ law by strictly positive summable weights of total mass at most one on tuple indices and restrict to $`C_m`$, giving a measure $`\lambda_m`$. For each $`m`$ on the current extension choose a sequence of subbundles as in §9.3, initially possibly empty, and set

```math
      Q=\sum_{m\ge1}2^{-m}\int
      \big[1-(\nu_{b,u}\otimes\nu_{b,u})\{\text{the two sequences agree}\}\big]\,
                                                          d\lambda_m(b,u).
```

Passing to a further ergodic extension while retaining old sequences cannot decrease $`Q`$. Pullback preserves saturation by §9.2. At each step choose an ergodic extension and more sequences bringing $`Q`$ within $`1/n`$ of its current attainable supremum. The countable inverse limit with all sequences remains ergodic. Equality of sequences is the decreasing intersection of the finite-stage equality events. Thus the final value cannot increase strictly in any further extension. If a new indicator remained undetermined given $`b,u,F_h(u)`$, on a set of positive $`\lambda_m`$-measure it would split a positive old atom into two positive pieces by Lemma 19. This strictly lowers the collision probability, a contradiction. Positive weights on all indices give descent of membership on all participating tuples. ∎

## 9.5. Descending saturated subspaces from ergodic components

Using $`H`$ of Lemma 20, retake the relation limit along the same net for each $`(c,I)`$, again writing $`\Omega,R,K_i`$. Write $`\rho_x=H\mid x`$. Each pair $`h_i,h_j`$ given $`x`$ consists of independent samples from $`\rho_x`$. We decompose the actual stationary system $`\Omega`$ after taking the limit.

**Lemma 21.** For almost every ergodic component $`\omega`$ there is an equivariant saturated subbundle $`U\le A`$ over $`H`$ with the following properties.

1. Each $`K_i`$ has saturation in that component equal to the pullback of $`U`$ along the respective $`h_i`$. Within this component, for each $`m`$ and every equivariant saturated subbundle $`F\le A^m`$ over $`H`$ the membership indicators agree across all slots of $`R^m`$.
2. On every ergodic extension $`Y/H`$ any equivariant saturated subbundle of $`U^m`$ is pulled back from $`H`$.

The bundle $`U`$ may depend on the component. Statements for every subbundle hold almost everywhere for each given subbundle.

**Proof.** We first avoid reapplying $`P_{k-1}`$ on a newly chosen component. Equivariant saturated subbundles over $`H`$ form a separable metric space in symmetric difference measure, using the original law times positive summable index weights. Choose a countable dense subfamily for each $`m`$. By the quotient step of Lemma 19, in $`\Omega`$ these subbundles have identical membership indicators across all slots for all indices of $`R^m`$. Restrict to typical ergodic components retaining this simultaneously with $`K_i^m\subset C_m(b_i)`$. Single-slot marginals remain $`H`$. For any saturated subbundle choose a sequence from the dense family with almost sure convergence of all indexed indicators on $`H`$, hence also on the component. We may now specify subbundles according to the chosen component.

Via $`h_i`$ this component is an ergodic extension of $`H`$. Compute $`K_i^*`$ there. By Lemma 20 the set $`K_i^*\cap C_1`$ reads only $`h_i`$. On $`H`$ take its span and saturate. Pulled back to the component this gives a saturated bundle between $`K_i,K_i^*`$, hence exactly $`K_i^*`$. Denote it by the pullback of $`U_i`$. Applying the first paragraph to $`U_i`$ gives $`K_j\subset U_i`$ at endpoint $`j`$ and therefore $`U_j\subset U_i`$ after saturation. Reversing roles gives a common $`U`$.

Now take $`Y/H`$ and $`S\le U^m`$ as in part 2. Over $`H`$ form the relative product of $`Y`$ and this component via $`h_i`$ and take a typical ergodic component retaining both marginals. The subbundle $`S`$ is still saturated in $`A^m`$ and

```math
                    (K_i^m)^*=U^m,\qquad
                    (S\cap K_i^m)^*=S
```

by the finite direct sum and intersection rules respectively. Since $`K_i^m\subset C_m`$ we get $`S=(\operatorname{span}(S\cap C_m))^*`$. By Lemma 20 and §9.2 the right side can be computed over $`H`$, as the intersection itself is an equivariant measurable pullback admitting an equivariant version on $`H`$. The identity reads only the $`Y`$ point and its $`H`$ image, so preservation of the marginal gives the identity on $`Y`$. ∎

This yields density in $`U`$ without asserting that the participating labels already span it or that the actual two-endpoint subspace graphs are everywhere-defined isomorphisms. [Chapter 10](10-paths.md) uses part 2 to control these partial graphs on paths returning to their starting endpoint.

---

[Previous · 8](08-fields.md) · [Contents](README.md) · [Next · 10](10-paths.md)
