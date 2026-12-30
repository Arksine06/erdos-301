# The compact companion and common dilations

[Supplements](README.md) · [Joint fitting](joint.md) · [Chapter 29](../book/29-arithmetic.md)

Let $`k(a,x)`$ be the cocycle of an ergodic compact metrizable group extension with group $`K`$. Use a compatible bi-invariant metric. We describe why a **finite list** of common multipliers can be selected before sampling the table.

## 1. Localizing increments

In an admissible sequence let the finite prime set $`R`$ recede to infinity. Draw valuation vectors $`B,B'`$ on $`R`$ with arbitrary coupling, each marginal dominated by a fixed multiple of the geometric product. Put $`a=\prod_{p\in R}p^{B'_p-B_p}`$ and require uniformly $`a\to1`$ at the real place and eventually $`a\equiv1`$ modulo each fixed integer. Given the pair draw $`x`$ with the base law $`\mu_B`$ conditional on $`v_R=B`$. Both endpoints have bounded average densities, ignoring $`o(1)`$ real boundary loss. Conditioning on both vectors being squarefree costs $`O(\sum_{p\in R}p^{-2})`$ with the domination constant.

Call a quotient predictable if the distance between two conditionally independent copies of the projected increment tends to zero in mean for **every** such sequence. Equivalently every fixed continuous real test has vanishing mean conditional variance. The intersection $`N`$ of all such closed normal kernels still works. Off any neighborhood of the diagonal modulo $`N`$, finitely many quotients separate the compact set of remaining pairs.

For arbitrary weights $`|w(B,B')|\le1`$, pass to a weak-star limit of the weighted increment kernels over $`x`$ on a countable dense family of continuous tests. Their variation is uniformly bounded. For a fixed partial dilation $`d`$, eventually $`R`$ misses its support and the slice measures are preserved on the domain. The commuting square and $`k(d,ax)-k(d,x)\to0`$ in the sense of group distance give

```math
 \rho_{dx}=(\operatorname{Ad}_{k(d,x)})_*\rho_x .
```

The distance assertion follows by approximation with time intervals and low cylinders, accounting separately for the boundary. The kernel $`(\operatorname{Ad}_{g^{-1}})_*\rho_x`$ on the extension is invariant and therefore constant. Weak continuity in $`g`$ and full Haar support make $`\rho_x`$ constant and conjugation invariant. Taking the sign of a conditional discrepancy as weight shows that conditioning $`x`$ further on any fixed positive box changes conditional means by $`o(1)`$ in averaged absolute value. This applies to $`f,f^2`$ and to differences under fixed conjugations. In a predictable quotient, vanishing conditional variance now gives asymptotic commutation with each fixed element. Compactness gives approach to the center.

Here is why increments cannot approach any proper closed subgroup $`J<K`$ along all admissible sequences. In an interior time band fix a low head up to $`L`$, its valuation data, a unit residue modulo $`m`$ and a log-time cell of width $`\delta`$. Resample uniformly along the smooth column with primes $`(L,M]`$, keeping $`n'\equiv n\bmod m`$ and $`tn'/n`$ in the cell. The endpoints are equidistributed by piecewise measure preservation. Remove times within $`\delta/A`$ of either cell boundary at cost $`O(1/A)`$ in cell average. Group the integers by residue and log bins of width $`\delta/A`$. For a retained pair both bins $`U,V`$ are available as candidate bins from the opposite endpoint. With $`w_n=\prod_{L<p\le M}(1-1/p)/n`$ and bin masses $`m_U,m_V`$, the joint weight is bounded by

```math
 e^{2\delta} w_n w_{n'}/\max(m_U,m_V)
```

on equal residues and bin indices differing by at most $`A+1`$. Without the exponential factor this majorant has total mass between 1 and $`2A+3`$ and both marginals at most $`(2A+3)w_n`$. For fixed $`A`$ increase the head and moduli through divisibility and decrease the cell widths, then let $`A`$ increase. The assumed distance estimate would transfer uniformly in $`M`$. Conversely, fixing the cells first and sending $`M`$ to infinity makes the column projections on each cell times the group decrease to the constant projection by ergodicity of the induced relation. Indeed any two orbit points in a given cell eventually lie in the same column. Product tests of $`g`$ and $`k(n'/n,x)g`$ with initial independent Haar $`g`$ therefore converge to independent Haar tests. Continuous approximation and summation over cells give a strictly positive limiting distance to $`J`$. This contradiction applied to the preimage of the center proves that $`Q_K=K/N`$ is abelian. In particular

```math
 P_K=\{(g_i)\in K^4:\pi(g_i)\text{ are all equal}\},\qquad \pi:K\to Q_K
```

is normal.

## 2. Predictable circle characters

For a character of $`Q_K`$ let $`\beta`$ be its composition with $`\pi k`$. Normalizing the conditional mean to modulus one costs at most twice the conditional variance in mean square. We seek a completely multiplicative phase $`\chi`$ and a measurable circle function $`f`$ with

```math
 \beta(a,x)=\chi(a)f(x)/f(ax).
```

Extend to all positive times by orbit representatives, possible since almost every point admits arbitrarily large integer divisors. Write $`D=\mathbb R_{>0}\times\prod_p\mathbb Z_p^\times`$. For fixed $`g\in D`$ choose an interior band that stays in the original domain upon multiplication by $`g`$. Both points read the same distant valuations with bounded relative densities. Hence $`\gamma(a,x)=\beta(a,gx)/\beta(a,x)`$ tends to 1 in the admissible experiments. Apply the preceding column comparison to $`|1-\gamma|^2`$. Twisted column projections of 1 have norms bounded away from zero on a positive-measure cell. Normalize a nonzero decreasing limit and extend along orbits to obtain $`u_g(ax)=\gamma(a,x)u_g(x)`$.

With multiplication $`(g,u)(h,v)=(gh,(u\circ h)v)`$, the solution pairs in $`D\times L^0`$ form a closed central extension by the constant circles, by ergodicity. A Borel section is obtained by projecting countably many dense tests on the full finite smooth columns, taking the first nonzero limit and normalizing. The projection is open by the countable translate covering and the neighborhood property of differences of positive-measure sets. Fixing the phase of the integral on the original band gives a continuous section near the identity. The commutator is a continuous alternating bicharacter. It vanishes on the real axis by density of rational ratios. Near the identity the commutators with the entire compact unit group form a subgroup in a semicircle and are trivial. Connectedness removes mixed terms and the compact part factors through a finite modulus.

Write $`s(g)s(h)=\kappa(g,h)s(gh)`$ for the section. In coordinates $`(v,d)`$ fix a common typical $`d_*`$ by Fubini, needing only countably many $`h=\Delta(a)`$ and almost every $`g=d/d_*`$. Put $`U(v,d)=u_g(v,d_*)`$ and, for $`w=v+v(a)`$, use the lift

```math
 A(v,w)=[\beta(a,(v,d_*))/u_h(w,d_*)]s(h).
```

Write $`c(v,w)=\beta(a,(v,d_*))/u_h(w,d_*)`$. With this order of composition we have $`\beta(a,(v,d))=c(v,w)\kappa(g,h)U(w,dh)/U(v,d)`$. Comparing the same admissible replacement in two environments with the same $`d`$ cancels the section multiplier $`\kappa(g,h)`$. Cylinder approximation makes $`U`$ close at the two ends. Predictability then makes the ratio of the two lifts tend to 1 in the central circle, including exterior laws dominated by fixed multiples of the reference.


To eliminate a nontrivial commutator take three successively distant disjoint blocks $`I,J,L`$ and replace one prime in each by another in its logarithmic bin, with unit ratios $`g,h,g^{-1}`$ modulo increasing common multiples. Fix modulus and bin width first, then take whole consecutive bins of reciprocal mass between 1 and 2. Choose the first prime by reciprocal weight and the second similarly in the required class in the same bin. The [prime number theorem in progressions for a fixed modulus](https://kskedlaya.org/ant/chap-primes-in-ap.html) makes all reduced classes comparable to the bin mass divided by $`\varphi(m)`$. Thus both singleton probabilities are $`O(1/p)`$ with uniform constants. Approximate the fixed $`I`$ increment by cylinders before choosing $`J`$, then do the same before choosing $`L`$. Superscripts denote replacements. This gives $`A_I(v^J)\simeq A_I(v)`$ and $`A_J(v^{IL})\simeq A_J(v^I)`$. Apply admissibility only to $`I\cup L`$, giving $`A_L(v^{IJ})\simeq A_L(v^I)`$. The $`J,L`$ square would now force the fixed nontrivial commutator $`[h,g^{-1}]`$ to approach 1.

The extension is therefore abelian. Lift the local section defect to a real logarithm of size less than $`1/10`$ in turns. The integer error in the cocycle identity vanishes. Haar averaging on a compact open unit subgroup gives a coboundary. On the real axis convolve in the second variable against a smooth bump of integral one and subtract the coboundary of the average. By the cocycle equation the remaining defect is differentiable in the second variable with derivative $`A(t+u)-A(u)`$. Integrating gives another coboundary. Subdivide to extend on the line, combine with the open compact part and extend the identity character on the kernel over the finite quotient by taking roots one generator at a time. For this character $`\Lambda`$ set $`a_0=\Lambda(A)`$ and $`V(v,d)=U(v,d)/\Lambda(s(g))`$. Thus
```math
 \beta(a,x)=a_0(v,w)\frac{V(w,dh)}{V(v,d)}.
```

For arbitrary distant disjoint resamplings $`I,J`$, truncate to squarefree values at cost $`o(1)`$. Given the two $`I`$ configurations and their ratio $`b`$, compensate on a farther block $`L`$. Start with $`\log p\in[Y,2Y]`$, shift bins by the nearest whole number of widths to $`-\log b`$ and multiply residue classes by $`b^{-1}`$. Take $`Y>10\max|\log b|`$. Each class in each bin of width $`\eta`$ in $`[Y/2,3Y]`$ has mass comparable to $`\eta/(\varphi(m)Y)`$ once $`Y`$ is large. The shift is injective, so conditional marginal domination is uniform. Compare the $`I\cup L`$ increments predictably, then use the scalar square to express the comparison as a ratio of $`J`$ increments. First freeze the finitely many realizations on $`I,J`$ and approximate both $`J`$ increments by cylinders. Place $`L`$ outside them, removing both its switch and its initial bias. This proves vanishing mixed differences for arbitrary distant disjoint resamplings.

Approximation on a fixed prefix extends this estimate to an arbitrary disjoint second set, by removing the finitely many prefix changes using the square. Fix a typical environment with small sum of the exterior error and the random bipartition error. The truncated geometric law has mark probability $`1/(p+1)`$. Apply the product test in [Chapter 19](../book/19-increments.md). If the swap loss is $`\delta`$ and the largest first Schmidt weight is $`a`$, then $`\delta\ge(1-a)/2+a^2\delta_{\rm next}`$, so $`4\delta\ge1-\prod_j a_j^2`$. The rank-one tensor along this path, phase aligned and normalized pointwise, has mean square error $`O(\delta)`$. A third independent sample transfers the same coefficients to every subset. Fix a sufficiently late block start and let the end escape, passing to a coordinatewise subsequence. The weak-star limit $`P`$ of averages of the residual cocycle against resampling has integral of real part greater than $`9/10`$ and satisfies $`P(v)=a_{\rm res}(v,w)P(w)`$ for each fixed tail replacement. Normalize on a prefix slice and extend along orbits. This yields $`a_0=u(v)\xi(a)/u(w)`$ with $`\chi=\xi`$ and $`f=u/V`$.

If $`\xi`$ for a nontrivial character $`\lambda`$ were pretentious to a fixed unit character times a real power, these two factors could be realized on the base. The remaining arguments times centered geometric valuations form a square-summable series in $`L^2`$, handling finitely many exceptional primes separately. Exponentiation gives the remaining transfer, hence $`F(ax)/F(x)=\xi(a)`$. Then $`\lambda(\pi g)f(x)/F(x)`$ would be a nonconstant invariant. We only need representatives one character at a time.

## 3. Detecting proper subgroups with four rows

Use weighted reciprocal coordinates of a common absolute width and common low coset depths. Put $`Q=K/N`$ and $`P_K`$ equal to the inverse image of the diagonal of $`Q^4`$. Suppose $`L<P_K`$ is a proper closed subgroup. If some projection is proper, detect it by §1. At that coordinate use the original conditional law in an interior real cell. Choose two more independently in interior cells and solve for the fourth by zero sum. Do the same at low places. All single-point densities are bounded by fixed multiples of the original cell densities. Share one $`z_p`$ at high primes, conditional on $`B`$ on $`R`$, using $`\sum c_i=0`$. Localization gives positive probability of positive distance at the tested coordinate.

Otherwise the single-coordinate kernels $`N_i=\{t\in K:\iota_i(t)\in L\}`$ are normal by surjectivity. If each contains $`N`$, then $`L`$ contains $`N^4`$ and maps onto the diagonal, a contradiction. Choose $`i`$ with $`N_i`$ not containing $`N`$. On a sequence there is a continuous real test $`|f|\le1`$ on $`K/N_i`$ with mean conditional variance of $`F=f(k(a,x)\bmod N_i)`$ at least $`\epsilon>0`$.

Omitting one unchanged position $`n`$, use four rows in positions $`i,j,k`$.
```math
 \begin{pmatrix}
 A&D&E\\ X&D&E-h\\ qX&D'&E-h\\ qC&D'&E
 \end{pmatrix},
 \qquad X=C+v,\quad A=C-(q-1)v,\quad h=qv,\quad D'=D+(1-q)X .
```
The sums agree. For row increments $`g_m`$ form $`(g_2g_1^{-1})(g_3g_4^{-1})^{-1}`$. All coordinates except $`i`$ cancel in this order. By compactness, if every row is close to $`L`$, then $`B_X B_A^{-1}\simeq B_{qX} B_{qC}^{-1}`$ modulo $`N_i`$, writing $`B_Z=k(a,x_Z)`$. Scaling reciprocals by $`q`$ scales base points by $`1/q`$. The square
```math
 B_{qX}=k(1/q,T_a x_X)B_X k(1/q,x_X)^{-1}
```
and its counterpart for $`C`$ require both extra increments to be near the identity.

Partition $`K`$ into $`M`$ pieces of diameter less than $`\zeta/4`$. Use a fixed earlier pool of reciprocal mass between 1 and 2, drawing two primes in the same bin and class independently by reciprocal weight with largest atom below $`1/(10M)`$. Restrict to $`p<l`$ and set $`q=l/p`$. Given bin and class, use one $`y`$ such that each $`T_s y`$ lies in the interior cell with only $`s`$ marked in the pool. Scale an inner half-band by the bin midpoint, invert the common class at low places and use units in the pool. Each marginal is dominated by a fixed multiple of the cell law with its single mark. Given $`y`$, the two $`k(s,y)`$ land in the same piece with probability at least $`1/M`$. Remove coincidences and take the ordered half. Since $`k(p/l,T_l y)=k(p,y)k(l,y)^{-1}`$, the extra increment at $`C`$ is near the identity with positive probability bounded below by $`c_M`$. Approximate the finitely many candidates by cylinders and use
```math
 \mathcal R=\{\operatorname{dist}(k_q^*(x_C),1)<\zeta/2\}.
```

Take the prefix through $`P'`$ covering the pool, all prime factors of possible $`l-p`$ and the cylinder supports. Only now choose the main experiment. Take $`v`$ independently in a small real interval and in sufficiently deep balls at prefix primes so $`X,C`$ share the cylinder except with probability below $`\omega`$, including real boundary loss. At $`p,l`$, keep $`A,X,C`$ marked only at $`l`$ and $`qX,qC`$ only at $`p`$. Use the free unit $`E`$ to avoid boundedly many leading digits and align the layers of $`D,D'`$. Elsewhere in the added prefix use a common layer, excluding finitely many leading digits for $`D`$ to keep $`D',E,E-h`$ in it. Before conditioning on $`\mathcal R`$, unit symmetry gives exact within-layer marginals. Real and low coordinates use the free variables and zero sum, with bounded point densities by small translation averaging for $`A,X`$.

## 4. Contraction and density points

For $`s>P'`$ both $`q,q-1`$ are units. At $`s\in R`$ normalize by the common $`B_s`$ layer. Draw $`A,C,D`$ and position $`n`$ independently by additive Haar measure and solve the remaining equations. Requiring every entry to be a unit excludes only $`O(1/s)`$ by the linear forms. Marginals are exact by unit symmetry and the $`A,C`$ density is at most $`1+O(1/s)`$ relative to product. After subtracting 1 the absolute row and column integrals are $`O(1/s)`$, giving the same operator bound.

Elsewhere set $`r=1/(s+1)`$. Layer 1 denotes a mark in base coordinates. The following mixture has the exact marginal at each position in each row.

| Mass | Sampling rule | Mark contributions at $`i,j,k,n`$ in units of $`r`$ |
|---|---|---|
| $`r/2`$ | Designate one of $`A,X,C`$ uniformly as a unit, use independent layer-1 $`h`$ for the other two, mark $`j,k`$ and keep $`n`$ a unit | $`1/3,1/2,1/2,0`$ |
| $`2r/3`$ | Put $`h=0`$, mark $`i,n`$, make one of $`D,D'`$ a unit by a fair choice and mark the other, keep $`k`$ a unit | $`2/3,1/3,0,2/3`$ |
| $`r/6,r/3`$ | Put $`h=0`$ and mark respectively $`jk,kn`$ | $`0,1/6,1/2,1/3`$ |
| $`1-5r/3`$ | Sample by the full all-unit rule above, allowing $`h`$ to vary | $`0,0,0,0`$ |

The coefficient differences are units in the first case. In that case the transition from layer 1 at $`A`$ to a unit at $`C`$ has mass $`r/6`$ and independent endpoints. Write $`a_j,b_j`$ for layer means of tests $`f,g`$ and $`V_j`$ for layer variances. The all-unit term controls $`V_0(f)+|a_0-b_0|^2`$ up to a fixed factor. The transition adds $`r(V_1(f)+|a_1-b_0|^2)/6`$ to the lower bound on $`\mathbb E|f(A)-g(C)|^2`$. This controls $`\operatorname{Var} f`$. Optimize over $`g`$ for a uniform contraction on mean-zero functions. Tensorize on finite products and use cylinder density.

For fixed $`q`$ the prefix map $`(C,v)\mapsto(A,C)`$ has nonzero determinant. Even after restricting to $`\mathcal R`$, the prefix pair law is absolutely continuous relative to product and independent of $`B,B'`$. With prefix fixed, denote high-place means and variances by $`M_A,V_A`$ and similarly at $`C`$. Contraction gives
```math
 \mathbb E_{\rm high}|F_A-F_C|^2\ge
 \kappa(V_A+V_C+|M_A-M_C|^2).
```
Remove the squarefree restriction off $`R`$ at cost $`O(\sum_{s>P'}s^{-2})`$. Approximate the fixed joint density in $`L^1`$ by convex combinations of rectangle densities. Apply §1 to $`f,f^2`$ on each rectangle, replacing the cross term by the squared conditional mean. Restore the restriction. The right side averaged within $`\mathcal R`$ is at least $`2\kappa\epsilon-o(1)-O(\sum_{s>P'}s^{-2})`$. The variance bound is averaged over the event.

Choose a gap and conditional probability from $`\epsilon,\kappa`$, then $`\zeta`$ by continuity, then $`c_M,\omega`$, the initial low cutoff, pool, cylinders and main experiment. Cylinder errors for the extra increments are paid from both endpoint marginals. Commuting with $`a`$ for each fixed $`q`$ costs $`o(1)`$. Thus some row stays a fixed distance from $`L`$ with fixed positive probability. Given $`B,B'`$, the pool-averaged point density bounds are uniform by singleton probabilities $`O(1/s)`$ and bounded pool mass. Predictability therefore puts each row near $`P_K`$. Deduct $`O(\alpha)`$ for failures to hit the original sets before and after switching, using unconditional probabilities. Countably many group balls and rational multipliers suffice. Absolute continuity at each endpoint allows simultaneous density points of the hit sets in that row. Preserve zero sum at all places and use low-place martingale refinement followed by real differentiation for common widths and arbitrarily large low cutoffs.

## 5. Ordering the finite table

Normality of $`P_K`$ preserves the fixed space and its orthogonal complement. On the latter each unit vector has a proper stabilizer inside $`P_K`$. The test above and compactness give contraction on neighborhoods and a finite cover gives uniform constants. Use the normalized conjugate transpose of a longest row of the current restricted average matrix. Right multiplication by $`(1+\rho(e))/2`$ contracts this row via the adjoint, decreasing squared Hilbert–Schmidt norm by a fixed proportion. Traverse the new multiplier first, then the old table, so the left cocycle law gives this right multiplication. Skip this stage for zero complement. Freezing errors add over finitely many steps.

To reduce maximal weight, first combine duplicates. Use a distant pool disjoint from the old prime supports and a same-bin, same-class pair of distinct primes. Use the shared high-place row from §3, paying for missed hits **after averaging over the pool**. Obtain a nontrivial multiplier and new hit sets and freeze the increment in a small ball. The old and translated tables are disjoint, so maximal weight halves without increasing the complementary norm beyond the freezing error. After finitely many steps raise the low cutoff to include all exceptional difference frequencies. Only single-endpoint density bounds were needed.

On the fixed space the zero phase leaves characters of $`Q^4/\operatorname{diag}Q`$. Choose representatives from §2 for the last three coordinates and the inverse product for the first. Common root potentials and common multipliers cancel. Endpoint potentials are frozen in the initial sets. Remove indicators at the missed-hit cost. For nonzero phase first remove the unknown unitary vector by its norm, square and remove indicators from the nonnegative expression. The remaining cross coefficients are fixed and bounded. See [Joint fitting](joint.md).
