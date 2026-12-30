# 18. Translations, commutators and mixed differences of valuations

We remove the external coordinate from ordinary additive cocycles. For the structure of locally compact abelian groups and strict exactness of duality see [Remy van Dobben de Bruyn, *Locally compact abelian groups* (2022), §§1–2](https://guests.mpim-bonn.mpg.de/dobbendebruyn/doc/LCA.pdf#page=3).

## 18.1. Reduction target

Let $`C`$ be $`\mathbb R,\mathbb T`$ or a countable discrete abelian group, and $`b`$ an ordinary additive $`C`$-valued cocycle on the original base $`(v,d)`$. Use the constant-proportion splitting and all external translations of [§17.3](17-freezing.md). Suppose for some fixed active-base cocycle $`k`$ that $`b^{I,h}\simeq k`$ on a positive-measure parameter set. Lemma 38 gives $`b^h\simeq b,\ k^h\simeq k`$ for each fixed $`h`$, and $`b^{I,1}\simeq k`$ for almost every $`I`$.

**Proposition 40.** The cocycle $`b`$ is cohomologous to a homomorphism $`s\mapsto\xi(s)`$ from $`G`$ to $`C`$, allowing in the countable discrete case an embedding of $`C`$ as a finite-index subgroup of a countable abelian group $`C_1`$. In that case take both cohomology and homomorphism in $`C_1`$. Otherwise write $`C_1=C`$.

We first eliminate $`d`$ and derive a small mixed difference condition on valuations alone. [Chapter 19](19-increments.md) deduces the cohomology assertion.

## 18.2. The group of lifts of external translations

Take all pairs $`(h,D_h)`$ with measurable $`C`$-valued $`D_h(v,d)`$ satisfying

```math
        D_h(v+\mathbf v(s),gd)-D_h(v,d)=b(s,v,hd)-b(s,v,d),
                            \qquad g=\Delta(s).                     \tag{18.1}
```

Regard a pair as the transformation multiplying the external coordinate by $`h`$ and translating an added $`C`$ fiber by $`D_h(v,d)`$. Denote it also by $`D_h`$. Composition gives a group $`\widetilde H`$, with (18.1) expressing commutation with original cocycle transport. It is a closed Polish subgroup of $`H\ltimes L^0(X,C)`$. External translation is jointly continuous for convergence in probability by continuous cylinder approximation on compact bands of finite measure and exhaustion, using an equivalent positive continuous density in the external variable. The projection $`\pi:\widetilde H\to H`$ is onto with central kernel the constants $`C`$.

Here and below continuous surjective homomorphisms of Polish groups are open. Indeed the quotient by the closed kernel is Polish and the induced continuous bijection has Borel inverse by the Borel injection theorem. A Borel homomorphism is continuous since the preimage of an arbitrarily small symmetric open neighborhood has countably many translates covering the group. It has the Baire property and is nonmeager, so its difference set contains an identity neighborhood. To see this take an open set where the preimage is comeager and intersect with small translates. Openness of the quotient map concludes the argument.

The group $`\widetilde H`$ is locally compact. Choose a small symmetric open neighborhood $`O`$ with $`\overline{O^4}\cap\ker\pi`$ compact and $`\pi(O)`$ relatively compact. From a sequence in $`\bar O`$ extract a subsequence whose projections converge. The limit lies in $`\overline{\pi(O)}\subset\pi(O)^2`$, so has a lift in $`O^2`$. By openness, after dropping finitely many terms choose lifts of the projections in $`O^2`$ converging to that lift. Quotients of the two lifts lie in $`\overline{O^4}\cap\ker\pi`$ and have a convergent subsequence. Thus $`\bar O`$ is compact.

Centrality makes the commutator

```math
                      B(h,g)=D_hD_g(D_gD_h)^{-1}\in C
```

independent of the chosen lifts and a continuous bihomomorphism, using openness and surjectivity of $`\pi\times\pi`$. To show $`B=0`$, fix a lift $`D_h`$ of $`h`$ and a lift $`F_h`$ of the same translation for $`k`$. Choose measurable transfers $`S_I:k\to b^{I,1}`$ with convention

```math
     b(s,I+u,d)=k(s,u,d)+S_I(u+\mathbf v(s),gd)-S_I(u,d).
```

Both $`D_h S_I`$ and $`S_I F_h`$ give equivalences from the same active extension to the same target over the same translation, so they differ by a constant. Write

```math
                 D_h(I+u,d)+S_I(u,d)=S_I(u,hd)+F_h(u,d)+c_h(I).
```

If $`I'=I+\mathbf v(s)`$ stays nonnegative, let $`U_s`$ be original transport along $`s`$. Then $`S_{I'}`$ and $`D_g^{-1}U_s S_I`$ differ only by a constant, since this composite changes the frozen vector, leaves the external $`d`$ unchanged and intertwines the active arrows. Commuting $`D_h`$ through the composite gives no contribution from $`U_s`$ and adds $`-B(h,g)`$ at $`D_g^{-1}`$. Thus

```math
                       c_h(I')=c_h(I)-B(h,\Delta(s)).
```

Hence $`c_h(I)+B(h,d)`$ is invariant on the frozen skew product $`(I,d)`$. By Lemma 1 and independence, $`B(h,d)`$ is almost everywhere constant. Continuity and the homomorphism law force zero. This holds separately for every fixed $`h`$, so $`\widetilde H`$ is abelian.

## 18.3. Splitting off the kernel and eliminating the external coordinate

There is a continuous homomorphism $`r:\widetilde H\to C_1`$ restricting on the constant kernel to the given inclusion.

1. For real coefficients take an open subgroup $`\mathbb R^n\times K`$ with $`K`$ compact. The connected kernel $`\mathbb R`$ lies in it and has nonzero vector projection, since otherwise the closed real kernel would be compact. Its image is a line. Retract linearly and extend the homomorphism algebraically to the whole group by divisibility of $`\mathbb R`$. Continuity on the open subgroup suffices.
2. For circle coefficients extend the identity character of the closed kernel to the full group by strict exactness of duality.
3. For discrete coefficients projection on a sufficiently small identity neighborhood is a homeomorphism onto its image. On a smaller neighborhood its local inverse respects local multiplication, since a difference of two such lifts cannot be a nonzero kernel element. Along the logarithmic real axis extend the inverse to a homomorphism by adding the lift of $`t/n`$ to itself $`n`$ times for sufficiently large $`n`$. Comparison on common refinements gives independence of $`n`$ and additivity. In the finite-place unit group take an open subgroup contained in the small neighborhood. Together these give a continuous homomorphic section over an open finite-index $`H_1\le H`$, with open image meeting the kernel trivially. Quotienting by that image gives a countable discrete $`C_1`$ containing $`C`$ with $`C_1/C\simeq H/H_1`$. Use the quotient map as $`r`$.

Subtract $`r((h,D_h))`$ from $`D_h`$ in $`C_1`$ to obtain $`A_h`$, independent of lift and continuous in $`h`$ with values in $`L^0`$. Composition gives

```math
                  A_{gh}(v,d)=A_h(v,d)+A_g(v,hd).
```

Take a jointly measurable version. For a fixed external point $`d_0`$ define $`Q(v,d)=A_{d/d_0}(v,d_0)`$. Choose $`d_0`$ so that the following identities hold almost everywhere for every $`s`$ separately. Indeed for fixed $`g=\Delta(s)`$ and almost every $`h=d/d_0`$ apply composition and (18.1), then Fubini in $`v,d_0,h`$ and a countable intersection. With $`w=v+\mathbf v(s)`$ we have

```math
 \begin{aligned}
 Q(w,gd)&=A_g(w,d_0)+A_h(w,gd_0),\\
 A_h(w,gd_0)-Q(v,d)&=b(s,v,d)-b(s,v,d_0).
 \end{aligned}
```

Consequently

```math
             \alpha(v,w)=b(s,v,d)-Q(w,gd)+Q(v,d)
                          =b(s,v,d_0)-A_g(w,d_0)
```

depends only on the two valuation vectors differing at finitely many primes. This is an ordinary additive cocycle of the valuation tail relation, directed from $`v`$ to $`w`$.

## 18.4. Two disjoint distant blocks of counts

Subtract the corresponding $`Q`$ from $`S_I`$, keeping the notation $`S_I`$. For any admissible finite change $`I\to I'`$ the cocycle identity gives a transfer $`\alpha(I+u,I'+u)`$ from $`\alpha^I`$ to $`\alpha^{I'}`$. Thus

```math
           S_{I'}(u,d)=S_I(u,d)+\alpha(I+u,I'+u)+z(I,I'),
```

with constant $`z`$ by active-base ergodicity. Taking differences at two independent $`d,d'`$, the difference $`S_I(u,d)-S_I(u,d')`$ is tail invariant in $`I`$, hence independent of that variable. A typical external reference point gives $`S_I(u,d)=F(I,u)+Q_1(u,d)`$. Absorb $`Q_1`$ into $`k`$ to obtain

```math
       \alpha(I+u,I+w)=\kappa(u,w)+F(I,w)-F(I,u).                     \tag{18.2}
```

where $`\kappa`$ is independent of $`d`$ since the relabeled $`k`$ is independent of $`I`$ and the other terms are independent of $`d`$.

Write $`v^L`$ for independent resampling of $`v`$ on a finite prime set $`L`$ with the same law. Resample on disjoint $`L,R`$ to get $`v,v^L,v^R,v^{LR}`$ sharing the outside and respective unchanged coordinates. The *mixed difference condition* is the following convergence, uniform as all primes of $`L,R`$ tend to infinity,

```math
              \alpha(v^L,v^{LR})-\alpha(v,v^R)\to0
                          \qquad\text{in probability}.                       \tag{18.3}
```

First resample only $`I`$ on $`L`$ and only $`u`$ on $`R`$. Then (18.2) gives the claim. The two $`\kappa`$ terms coincide, and the four remaining $`F`$ terms have original marginals agreeing eventually on each fixed initial range. Approximation in probability by finite cylinders suffices. We now pass to independent full resampling.

## 18.5. Changing the intensity of resampling

**Lemma 41.** For independent Poisson counts retain each point independently with probability $`0\le\rho_p\le\rho<1`$ at its place and add independent Poisson counts restoring the means. The resulting self-adjoint conditional averaging has norm at most $`\rho`$ on centered $`L^2`$. Consequently for every square-integrable Hilbert-valued function of the totals, the expected squared distance under full independent resampling is at most $`1/(1-\rho)`$ times that under this partial resampling.

**Proof.** At one place of mean $`m`$, put $`F_z(n)=e^{-mz}(1+z)^n`$. Then

```math
               \mathbb E F_z(N)F_w(N)=e^{mzw}.
```

The coefficients in the expansion in $`z`$ are mutually orthogonal polynomials and complete. Indeed for a function orthogonal to them the entire power series $`\mathbb E[f(N)(1+z)^N]`$ vanishes identically. Read its coefficients in $`1+z`$. The conditional mean of the resampled $`F_z`$ given the old count is $`F_{\rho_p z}`$, so degree $`k`$ has eigenvalue $`\rho_p^k`$. In the tensor product each nonconstant term has a positive-degree factor. Use finite cylinder approximation for infinite products. Finally compare $`2\|f\|^2`$ with $`2\langle f,(1-T)f\rangle`$ for centered $`f`$ and sum over orthogonal coordinates. ∎

Return to (18.3). Use the unit vector encoding of §17.3, whose squared distance is bounded and translation invariant and tends to zero exactly when the group difference tends to zero. First fix the old and new totals in $`R`$ and all outside coordinates. Encode $`\alpha(v,v^R)`$ as a function of the totals in $`L`$. Resampling only the frozen color there has retention $`1-a`$ in Lemma 41, so it may be replaced by full independent resampling. The other color in $`L`$ was not fixed. Next use the cocycle identity to rewrite the mixed difference as

```math
                        \alpha(v^R,v^{LR})-\alpha(v,v^L),
```

and apply the same argument to the totals in $`R`$ with retention $`a`$. This proves (18.3). The argument allows varying proportions at different places if both proportions are uniformly bounded below by positive constants.

---

[Previous · 17](17-freezing.md) · [Contents](README.md) · [Next · 19](19-increments.md)
