# 17. Freezing valuations and finite-rank intertwiners

To prove [Proposition D](16-orbits.md) we first study invariant vectors and finite-rank blocks when some prime factors are held fixed at random and only the others move. The results will also apply to distal layers.

## 17.1. Freezing adds no invariant vectors

On the full positive-time base $`x=(v,d)`$ of [§1.2](01-base.md) use the Poisson product with intensities $`\lambda_p`$ bounded above and below by positive constants and the Haar class on the external group $`H`$. One may also omit $`d`$ throughout. An arrow goes from $`x`$ to $`x'=(v+\mathbf v(s),\Delta(s)d)`$. Write $`U(x,x')`$ for transport in this direction in a measurable separable unitary bundle. Split $`v=I+u`$ independently with intensities $`a_p\lambda_p,(1-a_p)\lambda_p`$, where $`0\le a_p\le1-\delta,\ \delta>0`$. *Freezing* fixes $`I`$ and allows only $`u,d`$ to move. Statements that total points belong to an original conull set apply for almost every $`I`$ and almost every active sample.

**Lemma 37.** Let $`g(I,x)`$ be a jointly measurable equivariant vector field after freezing, satisfying $`g(I,x')=U(x,x')g(I,x)`$ on active arrows. Then almost everywhere

```math
                   g(I,x)=\sum_j c_j(I)e_j(x)                        \tag{17.1}
```

where $`e_j`$ form an orthonormal basis of all original equivariant sections. The original base is ergodic, so inner products are almost everywhere constant. We can choose a countable basis in $`L^2`$ for any equivalent probability and it is pointwise orthonormal. Commutant bundles, direct integrals and operator bundles are also allowed whenever they give unitary bundles over the original base.

**Proof.** First suppose every $`a_p\le1/3`$. Project $`g`$ onto the common orthogonal complement of $`e_j(x)`$. If nonzero, normalize wherever nonzero, leaving zero unchanged, and continue to write $`g`$. Put $`\kappa=\mathbb E\|g\|^2>0`$. By active-base ergodicity the norm depends only on $`I`$.

Take $`J`$ independent with the law of $`I`$ and independent $`r`$ of intensities $`(1-2a_p)\lambda_p`$. Set $`v=I+J+r`$. Both marginals are correct. Ergodicity in $`r,d`$ gives

```math
                      \langle g(I,x),g(J,x)\rangle=F(I,J).            \tag{17.2}
```

On any finite initial range we can replace $`v`$ by any valuations dominating both $`I,J`$ coordinatewise and move the external coordinate by the corresponding dilation. If they do not dominate $`I+J`$, first increase them to do so, use the identity there and transport both vectors back. Feasible states on the initial range are countable atoms, so the changes preserve null sets. We use only initial laws of $`I,J`$ absolutely continuous relative to their independent law.

Let $`\beta_n`$ be the law where $`I,J`$ agree at the first $`n`$ primes and are independent thereafter. Use total counts $`v=I+u`$ on the initial range and $`I+J+r`$ on the tail, with common external coordinate. Both $`(I,x),(J,x)`$ have their original marginals and agree on the initial range. In measurable orthonormal coordinates approximate $`g`$ by functions of a finite initial range and $`d`$. This gives

```math
                    \epsilon_n=2\kappa-2\Re\int F\,d\beta_n\to0 .     \tag{17.3}
```

Take $`i_0`$ with the law of $`I`$ independently of the original $`x`$. Given $`v`$, mark each Poisson point in the tail independently with probability $`a_p`$. Take $`I`$ equal to the marked counts there and to $`i_0`$ on the initial range. Add the initial counts of $`i_0`$ to $`x`$ and translate the external coordinate by the corresponding dilation to get $`x_n`$. Define

```math
                H_n=U(x_n,x)g(I,x_n),\qquad
                h_n=\mathbb E(H_n\mid i_0,x).
```

The finite change allows evaluation of $`g`$, and $`I`$ has its original law, so $`\mathbb E\|H_n\|^2=\kappa`$. Each $`h_n`$ is covariant along original arrows changing only the initial range, since marks are confined to the tail and the active counts after freezing stay nonnegative through these changes.

For $`n\le m`$ use two mutually exclusive colors beyond the $`m`$-th prime, each with probability $`a_p`$. In the intermediate range color only for the first sample, using $`i_0`$ for the second. The two frozen vectors have joint law $`\beta_n`$ by independence of disjoint Poisson color counts. Move the initial parts of $`x_n,x_m`$ to one common point dominating both frozen vectors, transporting external coordinates accordingly. The uncolored tail counts are precisely the independent $`r`$ in (17.2). Hence

```math
               \mathbb E\|H_n-H_m\|^2=\epsilon_n,\qquad
               \mathbb E\|h_n-h_m\|^2\le\epsilon_n.                  \tag{17.4}
```

The first equality uses this coupling. The inequality follows by Jensen conditional on $`i_0,x`$.

For the same $`n`$, at each tail point first draw two independent marks $`A,A'`$. Only when both miss, assign a third mark $`B`$ with probability $`a_p/(1-a_p)^2\le1`$. Both pairs $`A,B`$ and $`A',B`$ have the exclusive law of (17.4) for $`n=m`$, while the first two are independent given $`i_0,x`$. Thus

```math
       2\mathbb E\|H_n-h_n\|^2
            =\mathbb E\|H_n^A-H_n^{A'}\|^2\le4\epsilon_n .
```

The strong limit of $`h_n`$ therefore has squared norm $`\kappa`$. Take a pointwise converging subsequence. Every fixed original arrow eventually changes only the initial range and preserves null sets, so the limit is covariant along original arrows. It remains orthogonal to all original equivariant sections since transport back and averaging preserve this condition. Fixing an $`i_0`$ giving a nonzero field yields a contradiction.

In general split the frozen counts independently into $`k`$ equal colors with $`k\ge3/\delta`$. Each step freezes at most one third of the then remaining intensity. Work backwards from the last step, treating earlier colors as fixed extra parameters. A nonzero final frozen field orthogonal to all original equivariant sections would by the same construction give a nonzero field still orthogonal with one fewer frozen color. Take the strong limit of $`h_n`$ first over all parameters, using bounded convergence in (17.3), then fix the auxiliary parameters. Normalize nonzero vectors at each step for boundedness. Only the original $`e_j`$ component is subtracted, so no new parameterwise bases are needed. Removing every color gives a contradiction. Finally inner products with the $`e_j`$ depend only on $`I`$ by active-base ergodicity, proving (17.1). ∎

## 17.2. Operator bundles, ergodicity and measurable selection

The consequences below also apply to pullbacks replacing $`d`$ by $`hd`$. If single-end parameters have law absolutely continuous relative to the freezing law times the independent Haar class, change variables and sample any remaining random data using an extra independent uniform variable, then take slices. The extra data given the frozen parameters must be sampled independently of the active point. For a fixed external translation of an established parameterwise assertion use directly that $`d\mapsto hd`$ preserves null sets.

* Applying (17.1) to $`L^2(Y\mid X)`$ shows an ergodic extension remains ergodic after almost every freezing. For nonergodic extensions the invariant functions are generated by original invariants and parameters. Thus in the common parameter space we may first decompose by the original invariants.
* Apply (17.1) to $`\operatorname{HS}(E)`$ with conjugation transport. The range of any covariant finite-rank projection after freezing lies in the pointwise closed span of original finite-rank equivariant subbundles. Indeed this holds for the range of each original equivariant Hilbert–Schmidt operator $`L`$ by positive spectral cutoffs of $`LL^*`$, and persists under Hilbert–Schmidt norm limits. For an intermediate factor $`Z`$ use $`\int^\oplus_{z\mid x}\operatorname{HS}(E_z)\,d\nu_x^Z(z)`$. For unbounded ranks first truncate on invariant pieces.
* A finite-rank unitary bundle is irreducible exactly when every self-intertwiner is a constant scalar. A nonscalar intertwiner gives a proper subspace by spectral cutoff of a nonscalar self-adjoint part. Thus irreducibility persists after almost every freezing. A nonzero intertwiner between irreducibles is a constant multiple of a surjective unitary isomorphism since $`L^*L,LL^*`$ are positive constant scalars. The original finite-rank part decomposes into a countable orthogonal sum of irreducibles. Whenever a nonzero finite-rank subbundle remains in the orthogonal complement take one of least positive rank. Separability makes a maximal orthogonal family countable.

For the parameterwise meaning fix an equivalent probability on the active base. Fiber bases embed square-integrable sections into one separable Hilbert space. Equivariance for each arrow is the kernel condition of a bounded linear operator. Weight the difference of the two endpoint values by a strictly positive weight controlling the change-of-variables density, for instance by integrating its square on the domain against the lesser of the original and pulled-back target measures. Include the condition of belonging to the fiber subspace. Matrix entries depend measurably on parameters. The orthogonal complement of the closed span of the adjoints applied to a fixed dense sequence gives a measurable projection onto the solution space. Thus if extra invariant sections occurred for a positive-measure set of parameters one could choose them jointly by taking the first nonzero projected vector and using countable $`L^2`$ approximations for a joint version. Active-base ergodicity gives constant norms of equivariant sections, so square integrability loses no solutions. The same selection gives finite matrix intertwiners and their normalizations. This avoids uncountable intersections over unselected sections.

## 17.3. Propagation of positive-probability equivalence

Use constant proportion $`0<a<1`$ and intensity one. Write

```math
          P^{I,h}(u,d)=P(I+u,hd),\qquad P^h(v,d)=P(v,hd)
```

for simultaneous pullback of fibers and transport. Here $`P`$ may be a finite-rank irreducible unitary bundle or an ordinary additive cocycle valued in the reals, the circle or a countable discrete abelian group. Write $`\simeq`$ for equivalence by a surjective unitary intertwiner in the former case and by a measurable ordinary coboundary in the latter. For ordinary cocycles test cohomology by the arrow difference map from $`L^0`$ modulo constants on the ergodic active base to the arrow $`L^0`$ spaces. It is a continuous injection, so the image is Borel and solution classes are measurable. Choose measurable representatives modulo constants, for example by successive approximation within closed fibers from a countable dense set using openness of the quotient map. Discard exceptional null sets of parameters and their saturations under countably many finite changes.

**Lemma 38.** Suppose a fixed object $`K`$ on the active base satisfies

```math
                       P^{I,h}\simeq K
```

for a positive-measure set of $`(I,h)`$ under independent freezing and a probability equivalent to Haar. Then for each $`h\in H`$ separately, $`K^h\simeq K`$ and $`P^h\simeq P`$. For almost every $`I`$, $`P^{I,1}\simeq K`$. These equivalences admit measurable choices in the parameters. In particular if $`P^{I,h}`$ and $`Q^{J,h'}`$ are equivalent with positive probability for independent parameters, fix one typical second endpoint with a positive-measure section.

**Proof.** The set $`H_0=\{h:K^h\simeq K\}`$ is a measurable subgroup. For fixed good $`I`$ the successful $`h`$, when present, form one coset. Thus $`H_0`$ has positive measure and is open. It contains the full real component and has finite index. Changing $`I`$ to $`I'=I+\mathbf v(s)`$ gives by original transport

```math
                       P^{I,h}\simeq P^{I',\Delta(s)h}.
```

Indeed if both frozen vectors are nonnegative, both total valuations are nonnegative for all active $`u`$, and the two orders of transport agree by composition. For ordinary cocycles use the increment along the original $`s`$ as transfer. Existence of a successful coset is thus a tail event and holds almost surely. Denote the coset by $`q(I)`$, read from success probabilities in the finitely many cosets. Then $`q(I')=[\Delta(s)]q(I)`$, so $`q(I)/[d]`$ is invariant on $`(I,d)`$. Lemma 1 and independence of $`d`$ force $`H_0=H`$. Thus for typical $`I`$ every external translation succeeds.

Fix $`h`$. In the unitary case apply Lemma 37 to $`\operatorname{Hom}(P,P^h)`$ to get a nonzero original intertwiner. Irreducibility gives equivalence. In the ordinary case put $`c=P^h-P`$. It has a transfer after almost every freezing. Encode elements of the coefficient group using its translation representation, taking the orbit of the zero-point indicator in the discrete case, of the unit interval indicator for the reals and of the complex number one under the standard character for the circle. This encoding is a homeomorphism onto a closed isometric orbit. The frozen transfer encoded as a vector gives a field equivariant under translation by $`c`$.

To recover an original transfer from (17.1), for a countable dense family of coefficient vectors the distance of $`\sum_j u_j e_j(x)`$ to this orbit is invariant along original arrows, hence constant. Pointwise isometry and continuity extend this to all square-summable coefficients on a common conull set. At the total point $`x`$ of one good sample choose the coefficients of (17.1). There they give a vector in the orbit, so the same coefficients give vectors in the orbit almost everywhere on the original base. Decoding yields the original transfer. This uses the original total-point marginal and requires no absolute continuity for the total valuation law at fixed $`I`$. ∎

## 17.4. Interchanging two counts of equal intensity

**Lemma 39.** Under the hypotheses of Lemma 38 a finite-rank irreducible unitary bundle has rank one.

**Proof.** Write $`U_s,L_s`$ for the transports of $`P,K`$, let $`S_I:K\to P^{I,1}`$ be a unitary intertwiner and $`D_h(v,d):P_{v,d}\to P_{v,hd}`$ a unitary lift compatible with original transport. Lemma 38 and §17.2 give measurable choices. Write $`\doteq`$ for equality up to a scalar of modulus one. Uniqueness in this sense gives $`D_gD_h\doteq D_{gh}`$ without assuming the lifts form a representation. Fix versions at the countably many $`\Delta(s)`$. Elsewhere each identity below is needed for almost every parameter only.

Choose $`0<b<\min(a,1-a)`$ and independent counts $`r,A,B,t`$ of intensities $`1-a-b,b,b,a-b`$. Set

```math
      u=r+A,\quad I=t+B,\qquad u'=r+B,\quad I'=t+A,\qquad
      v=u+I=u'+I'.
```

Take independent external coordinates $`d,d'`$ and define

```math
        C=S_{I'}(u',d')^*D_{d'/d}(v,d) S_I(u,d):
                                      K_{u,d}\to K_{u',d'} .
```

All marginals are correct and $`d'/d`$ given $`d`$ has Haar class.

Change only $`A\mapsto A+\mathbf v(s)`$ and $`d\mapsto gd,\ g=\Delta(s)`$. Then $`u',d',I`$ stay fixed and $`I'`$ increases by $`\mathbf v(s)`$. Write $`v^+=v+\mathbf v(s)`$. We have

```math
 \begin{aligned}
 S_I(u+\mathbf v(s),gd)&=U_s(v,d)S_I(u,d)L_s(u,d)^*,\\
 S_{I'+\mathbf v(s)}(u',d')&\doteq
                   D_g(v^+,d')^{-1} U_s(v,d') S_{I'}(u',d').
 \end{aligned}
```

For the second identity the right side as a field on the whole active base is a surjective intertwiner with the same source and target for the new frozen vector, hence differs by a scalar by irreducibility. Composition of lifts and compatibility with $`U_s`$ give

```math
 D_g(v^+,d')D_{d'/(gd)}(v^+,gd)U_s(v,d)
                      \doteq U_s(v,d')D_{d'/d}(v,d).
```

For each fixed $`g`$ the composition rule for almost every $`d'/d`$ suffices. Finite valuation changes and $`d\mapsto gd`$ preserve null sets. Substitution gives $`C_{\rm new}\doteq C L_s(u,d)^*`$.

In $`K_{u',d'}`$ take the rank-one projection $`Q(u',d')`$ onto the first basis vector. Then $`C^*Q C`$ is an equivariant rank-one projection for motion in $`A,d`$. For almost every fixed $`B,t,d'`$ it is a self-intertwiner of $`K`$ after freezing $`r`$ in $`u=r+A`$. By §17.2 the bundle remains irreducible, so this rank-one projection is the identity. ∎

When two original finite-rank irreducible blocks intertwine with positive probability this makes both lines. Equivalence to a completely multiplicative line still requires the circle cocycle result developed next.

---

[Previous · 16](16-orbits.md) · [Contents](README.md) · [Next · 18](18-moving.md)
