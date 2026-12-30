# Signed pair tests and removal of the projection restriction

[Guide to the supplements](README.md) · [Experiment](experiment.md) · [Chapter 29](../book/29-arithmetic.md)

## 1. A common representation

For a separable unitary bundle $`E`$ without a nonzero equivariant section, extend the base to positive real time. Write $`x=(v,d)`$ for the geometric valuations and the external coordinate in $`H_0=\mathbb R_{>0}\times\widehat{\mathbb Z}^\times`$ with Haar measure $`m`$. The multiplier $`\Delta(s)`$ has real component $`s`$ and finite components $`s p^{-v_p(s)}`$. Use

```math
 {\cal H}_v=\int_{H_0}^{\oplus} E_{v,d'}\,dm(d')
```

with transport $`M_s`$ moving both the section and its index $`d'\mapsto\Delta(s)d'`$. Even over a base with another external variable $`d`$, this bundle has no invariant section. Set $`d'=hd`$ and use Fubini to fix $`h`$ with a nonzero contribution, giving an invariant section of the original bundle after translating the external coordinate. One may use an equivalent probability on the external base, retaining Haar in the fiber.

Write $`N_p(t)`$ for the law with generating function $`((1-1/p)/(1-z/p))^t`$. Given rates $`0\le\lambda_p\le1`$, take independent

```math
u\sim\bigotimes_pN_p(1-\lambda_p),\qquad
a,b\sim\gamma=\bigotimes_pN_p(\lambda_p),\qquad
D_u=\int^\oplus{\cal H}_{u+b}\,d\gamma(b).
```

Both $`u+a,u+b`$ have the original geometric law. Active arrows move $`(u,d)`$ to $`(u+v(s),\Delta(s)d)`$ with both endpoints legal and no change where $`\lambda_p=1`$. Transport in $`D_u`$ is the integral over $`b`$ of the given transports. Take the essential closed span of the images of all jointly measurable contractive intertwiners $`T(a,u,d):D_u\to{\cal H}_{u+a}`$ for these arrows. Its projection $`P`$ can be realized by countably many $`T_n`$. For finite families maximize the integral of $`\sum_j2^{-j}\|P_F e_j\|^2`$ over their span projections, with a measurable basis padded by zeros. The union of a maximizing sequence works, since adjoining any further image cannot increase the integral. Gram–Schmidt on images of source basis vectors supplies measurability.

Translation of $`d`$ preserves the class of intertwiners, so Fubini removes $`d`$ from $`P`$. A finite change $`a'=a+v(t)`$ transports an intertwiner by $`M_t(u+a)`$ on the image of the change, with zero elsewhere. The cocycle law and independence of the active-arrow domain from $`a`$ give covariance in both directions. Use the actual supports when a rate is zero. Given $`v=u+a`$, the splittings are independent across primes. Two splittings differing at finitely many primes are connected by changing $`u`$ and then $`a`$, with identity composite on the target. The conditional tail law makes each matrix entry a function of $`v`$ alone. This projection $`P_\lambda(v)`$ is equivariant for the original arrows, by assigning a positive increment to a color with positive parameter and removing negative increments from available counts.

Changing finitely many rates does not affect the projection. For their index set $`F`$ restrict to $`u_F=a_F=0`$. The source is a sum over $`b_F`$ of copies of the tail representation, by transport through $`\prod_{p\in F}p^{-b_p}`$ and the square roots of the atomic weights. Intertwiners on the cylinder restrict to tail intertwiners on each copy. Conversely use the $`b_F=0`$ copy, transport along the unique multiplier for $`u_F`$ including motion of $`d`$, and put zero off $`a_F=0`$. This proves equality on the cylinder and hence by covariance everywhere.

Target multipliers $`1_C(d'/d)`$ preserve the class. Commuting with the projections for a countable generating algebra and fixing almost every $`d`$ gives commutation with all multipliers in $`d'`$. Thus $`P_\lambda=\int^\oplus P_\lambda^\dagger(v,d')\,dm(d')`$. Put $`P_*=\bigwedge_\lambda P_\lambda`$ and similarly for $`P_*^\dagger`$. The essential intersection is attained by countably many rates, by the same argument on complements.

Take the polar decomposition of $`z\mapsto(2^{-n}T_n^*z)_n`$ into $`\bigoplus_n D_u`$. Its partial isometry is isometric on $`P_\lambda`$ and intertwines into a representation independent of $`a`$. Measurability follows by regularizing the positive square by $`\epsilon I`$ before taking the inverse square root.

## 2. Erasing a shared factor

Temporarily take both endpoint sections in $`P_*^\dagger`$. Fix the private data and the common dilation. On hits first replace prescribed base multipliers by constants and then pay for the misses using the original bounded functions. Pull the common dilation back into each section, extending by zero off its domain. In the first external variable use the density $`\zeta`$ of the fixed window and unit class. The other external variable follows from the actual ratio. Insert a compact band containing all actual second times before replacing the first time law. This costs $`O(\eta)`$ times the original norm bound. The resulting inner product in $`\mathcal H`$ uses $`\zeta F`$ and $`1_{\rm band}G`$ in $`P_*`$. Only now pull back the fixed multipliers $`d_iE_*\prod_{j\ne i} A_j`$ and restore the low atoms by indicators. The ensuing constants may depend on the private configuration. They do not multiply the original time error.

For positions 0 and 1 erase the common factor $`qm_2m_3`$, where $`q`$ is the witness of $`x_{01}`$. Then replace the valuations of $`x_{01}/q`$ by independent $`B_p^*\sim N_p(1/3)`$ for $`P<p\le T`$. In the first change use $`(T^{3/5},T^{R+2}]`$. Shifting the geometric reference by $`e\ge0`$ multiplies image mass by $`\prod p^{-e_p}`$, summable over these shifts with bounded total. The total exponent is tight there. Truncate it first, then compare via rate $`1/2`$, for which each of the finitely many splittings of a bounded count has uniformly positive conditional probability. For the second change use the [witness-deleted square estimate](experiment.md), forgetting the other two rough factors and combining the active colors to parameter $`2/3`$. Redrawing the frozen color preserves the bound.

For each change the four colored endpoint laws are uniformly absolutely continuous and the active arrow is unchanged. If the mean absolute difference of the inner products fails to vanish along a sequence, select disjoint offending blocks and splice their rates into one splitting. Off each block split common counts in the same way on both sides. The isometry of §1 moves the sections into one representation. Approximate there in a measurable basis by cylinders in the frozen data, using uniform absolute continuity and bounded norms. The cylinders agree once the changed block lies beyond the finite support. This contradicts the assumed discrepancy. This use of an arbitrary splitting requires only intertwiners.

## 3. The active projection

The new root $`v_*`$ has $`B^*`$ on the mark block, zero on the rough block and unchanged exterior, independently of the integer data. For $`L_i=x_{i2}x_{i3}`$ the two vectors are

```math
 U(v_*+v(L_0m_1),v_*)f(v_*+v(L_0m_1)),\qquad
 U(v_*+v(L_1m_0),v_*)g(v_*+v(L_1m_0)).
```

They occupy positions 1 and 0 respectively and each reads only edges missing its position. Expand the integer equation by circle integration. The [two-unweighted-position estimate](experiment.md) applies. Restrict to arcs with $`q'\le L`$, $`|s'|\le L`$, so $`Q\,d\alpha=ds'`$. Now drop the count cutoff and witness exclusions for $`o_H(1)`$ and replace the six low edge laws by independent $`N_p(1/3)`$ for $`O_L(\sum_{p>P}p^{-2})`$. Empty and single probabilities agree to this order and the multiple-hit probability has the same bound. Retain the smooth log cutoff. The fixed-modulus prime number theorem evaluates positions 2 and 3 with leading terms independent of the fine colors.

Fix $`P`$. For $`S=(P,R_0]`$ write $`a`$ for the part of $`L_0`$ in $`S`$. Its valuations there have independent law $`N_p(2/3)`$, denoted $`p_S`$. Remove this part from the total log cutoff at cost $`o_{P,R_0;H}(1)`$. Fix $`m=m_1`$ and $`v'=v_*+v(L_0m/a)`$. Add an independent external coordinate $`d`$ with equivalent probability $`h\,dm`$ and a mean-one multiplier $`\psi(d)`$ supported on $`|\log d_\infty|\le\epsilon`$ and $`d_f\equiv1\bmod M`$, where $`M=\operatorname{lcm}(q',q_*)<P`$. With $`r=d/\Delta(a)`$ replace $`a`$ in the scalar coefficient at position 1 by $`r_\infty^{-1}`$ at the real place and $`r_f^{-1}`$ modulo $`M`$. The finite substitution is exact. Real error costs $`O_{L,\lambda}(\epsilon)`$ after summation. With the actual $`m`$ unchanged, only the second prime weight, normalization and real phase require logarithmic differentiation. Even on enlarged supports $`\sum_{p\le x}\log p\ll x`$ suffices. Discard $`a>T^{.001}`$ and put zero off $`r_\infty^{-1}\in[1/2,T^{.002}]`$. Restoring the full law of $`a`$ then costs $`o_{P,R_0;H}(1)`$.

Conditional on $`r`$ the kernel is

```math
 k_r(a)=\frac{p_S(a)h(r\Delta(a))}{\sum_b p_S(b)h(r\Delta(b))}.
```

The denominator against Haar gives the marginal. Average $`\psi(d)U(v'+v(a),v')f(v'+v(a))`$ against this kernel. Its $`L^2`$ norm in the reference variables $`B^*_S,v'_{S^c},r`$ is the norm of the projection $`\Pi_S`$ onto invariants for the active arrows in $`S`$ after freezing one third. Indeed transport first to the fiber with zero active counts in $`S`$ and then condition. As $`R_0`$ increases the intersection allows all primes exceeding $`P`$. A nonzero vector on this intersection has a nonzero slice at a low active atom. Transport to every low atom, moving the external variable by the corresponding $`\Delta`$. This yields a nonzero field for the full active relation.

The two negative binomial products are equivalent to the corresponding Poisson products with means proportional to $`1/p`$, by full support and summable tail variation errors. Apply [Lemma 37](../book/17-freezing.md) with total intensity one and frozen fraction $`1/3`$ to the bundle with external coordinate $`d`$. Its index $`d'`$ is not frozen again. This would give an invariant field on the original base, contradicting §1. The projection norm therefore vanishes in the entire reference product. We need no rate on exceptional frozen slices. In the finite-head comparison of Lemma 37 the frozen colors may agree on the first $`n`$ primes since this joint law is absolutely continuous there. The middle block is transported to the same increased count on both sides, and the remaining mutually exclusive coloring leaves an independent common part. For rates up to $`1/3`$ the third-color parameter is bounded by $`a_p/(1-a_p)^2\le3/4`$. For larger rates bounded away from one, perform finitely many steps with positive remaining intensity.

For fixed $`m,r`$ the projected vector is independent of $`K`$ and $`H^{-1}\sum_K|\widetilde w_K(m)|\ll1/m`$, since only boundedly many scales fit. Integrate the other positions by total mass. On $`S`$ the frozen counts and $`r`$ have the reference marginal. Outside it the two low colors sum to the geometric law. The two high reciprocal insertions and the rough weight have bounded square densities as in the experiment. Cauchy–Schwarz on each arc gives

```math
 C_{L,\lambda}\left(\epsilon+\sum_{p>P}p^{-2}+\|\Pi_S(\psi f)\|_2\right)
       +o_{P,R_0,\epsilon;H}(1).
```

The constant is independent of $`R_0`$. For a fixed private pool choose $`L`$, then $`\epsilon,P,R_0,H`$. Any failure of the earlier changes in the iterated upper limit yields arbitrarily large failing $`H`$ for infinitely many $`P`$, so disjoint blocks can indeed be chosen.

## 4. Enlarging one pair at a time

Apply this step **after** the simultaneous fit of [the remaining tests](joint.md) on the restricted subbundles. For each unordered pair use the same covariant subbundle $`J_{ij}`$ at both ends, initially $`\operatorname{im}P_*^\dagger`$. Assume the old fitting conclusion for every compatible law. For one pair and one rate enlarge only that pair to $`\overline{J_{ij}+\ker P_\lambda^\dagger}`$. Failure gives a finite separating functional with strictly negative target on some cell. Retain its negativity in mean on compatible small real and low-prime boxes. Change the low rates to zero, including all coefficient primes.

For remaining positions $`k,l`$ assign $`u+a`$ to $`i,k`$ and $`u+b`$ to $`j,l`$ at high places. Take independent Haar units at $`i,j`$ and their respective multiples by $`-c_k/c_i,-c_l/c_j`$ at $`k,l`$. Each pair cancels in the local reciprocal equation. Each marginal has its original high law, preserving the small losses. Use the compatible planar box measures at the low and real places. The new compatible law still has negative target.

Apply the old conclusion to this law. Take limits of the genuine-table mixtures using the countable coordinates of measurable bases, projections, test sections, base functions, all common moves and the corresponding transport entries. Finite corners give contractions and the tails are controlled by single-endpoint norms. Condition the entries on the full tuple of base points. Multiplication by base rectangles gives

```math
 K_{st}:E_{x_s}\to E_{x_t},\qquad
 P_{J_{st}}(x_t)K_{st}P_{J_{st}}(x_s)=0 .
```

The specified root moments have their target values and the separating inequality holds for every legal common move. Only sums of moments and matrix elements with base multipliers are involved. Test (5.1) survives common rerooting, and a fixed relabeling just adds an allowed section. Its nonnegative upper bound also handles restrictions by rectangles.

Pull each fixed low valuation back to zero. The positions are now $`(u+a_s,h_sd)`$ with $`a_i=a_k=a`$ and $`a_j=a_l=b`$. Use one external coordinate as $`d`$ and the ratios as parameters. Conditional on $`a,b`$ and these ratios the $`(u,d)`$ law is absolutely continuous against the active reference. The low zero cylinder has positive probability, the real and low planes have densities along common dilation, and the common high unit is Haar independent of valuations. The low unit factors translate by constants.

On the positive-density support average **all contractions together** over finite classes exhausting the active relation, transporting each tuple back to the current point. The compressions and pointwise inequality persist under this convex combination. In a joint weak-star limit every fixed arrow eventually joins points in the same class, with its integrable change-of-variable derivative absorbed into the test. Invariance of the reference probability is unnecessary. Extend by countable arrows to the saturation and put zero elsewhere. Require the inequality only on the original support.

Sample the ratios conditionally on $`a,b`$ by an independent uniform seed and fix almost any seed. Integrate the selected contraction over $`m(d)`$, indexing the two fibers by $`h_i d,h_j d`$. The resulting contraction $`V(a,b,u):\mathcal H_{u+a}\to\mathcal H_{u+b}`$ intertwines active arrows. Thus

```math
 T(b,u,d_0)F=\int V(a,b,u)F(a)\,d\gamma(a)
```

is allowed in §1. Its image lies in $`P_\lambda(u+b)`$. Test on basis sections times a countable generating algebra of $`a`$-sets to see this for $`V`$ almost everywhere. Apply the same argument to the adjoint, undo the integral and restore the low factors. This gives

```math
 K_{ij}=P_\lambda^\dagger(x_j)K_{ij}P_\lambda^\dagger(x_i).
```

The added kernel is killed at either end, so the old compression still vanishes on the enlarged subbundle without commuting the two projections. Other compressions are unchanged. Only the negative target remains, a contradiction.

Cycle through six pairs and a countable family realizing the essential intersection. The increasing subbundles have dense union. Projecting finitely many test sections costs at most a constant times a sum of marginal norm errors, which can be added positively to the inequality. Marginal absolute continuity and bounded convergence remove that cost. Each induction step may choose a new compatible law because the preceding conclusion holds for every such law. No composition law for weak limits of matrix entries has been assumed.
