# 24. A dichotomy for one phase and classes modulo compact subgroups

We derive [Proposition H](05-reduction.md) from [Theorem 43](21-homogeneous.md) and establish the criterion modulo compact subgroups used in [Proposition S](05-reduction.md). In both cases the base may have additional fibers. We distinguish ergodicity of the base from ergodicity of the extension by a phase kernel. For H, additive coordinates on a single sparse coset suffice.

## 24.1. Phase differences and the dichotomy

Let $`B/X`$ be stationary, with $`X`$ carrying the original law or the positive-intensity law of §21.2. Consider one affine reciprocal coordinate
```math
           \theta\in S,\qquad \theta\mapsto\theta/s+\beta(s,b)
```
We call $`\beta`$ a twisted cocycle. Its composition law is $`\beta(hs,b)=\beta(h,sb)+\beta(s,b)/h`$. If the conditional phase kernel $`\nu_b`$ is not almost everywhere Haar, some fixed $`q\in\mathbb Q\setminus\{0\}`$ satisfies
```math
                       \int|\widehat\nu_b(q)|^2\,d\Pr_B(b)>0 .
```
Given the **full** $`b`$, take two independent copies $`\theta,\theta'`$. The averaged coefficient of the difference at the same frequency is the positive quantity above. The difference transforms by pure division. Projecting to $`X`$ and using Theorem 43 gives
```math
              \Pr(\theta-\theta'\in\mathcal S)>0 .                    \tag{24.1}
```
This conclusion does not require ergodicity of the joint law.

**Proposition 47.** If $`(B,\theta)`$ is ergodic, the conditional law given $`B`$ is Haar or the extension is relatively compact. In particular Proposition H holds.

**Proof.** In the non-Haar case $`\nu_b(\theta+\mathcal S)`$ is invariant with positive mean, hence almost everywhere equal to a constant $`1/m>0`$. Indeed, $`\mathcal S`$ is Borel, so each fiber has at most countably many cosets of positive mass. These have equal mass and exhaust the law, giving exactly $`m`$ cosets. Record the conditional probability on the coset containing the sample,
```math
                     \kappa=m\,1_{\theta+\mathcal S}\nu_b .
```
This gives a finite extension $`B_1/B`$ without taking a section of the quotient by all sparse cosets. On $`B_1`$ choose measurable $`F`$ with $`\theta-F\in\mathcal S`$ almost surely. One can sample from $`\kappa`$ with an independent seed and then fix a typical seed by Fubini. Discard a common null set for the countably many arrows.

Take the unique sparse representative $`\theta-F=[r,w]`$. Read the coordinates
```math
                        (t r,(z_p w_p)_p)
                               \in\mathbb R\times\prod_p\mathbb Q_p .
```
Along an arrow these undergo a translation depending only on $`B_1`$. Indeed, $`\beta(s,b)+F/s-F'`$ is a difference of two elements of the sparse group. Addition is coordinatewise in sparse representatives, and multiplying by the output coordinates $`st,sz_p`$ cancels the factor $`1/s`$ on the original coordinates. These readings together with $`B_1`$ recover $`\theta`$. A countable separating family of real characters at rational frequencies and additive $`p`$-adic characters at the individual finite places generates the system. Transport multiplies each character by a base phase, giving rank one over $`B_1`$. To descend to $`B`$, split the function according to a measurable numbering of the $`m`$ points of each $`B_1`$ fiber. The pieces span an equivariant family of rank at most $`m`$. The finite extension itself is compact, so the system is relatively compact over $`B`$. ∎

**Lemma 48.** Every single-layer affine reciprocal Haar extension of at most countable dimension over a stationary base is relatively weakly mixing.

**Proof.** Almost every point of any positive-measure base set returns infinitely often. First consider $`X`$. A positive-measure wandering set could be split into two positive-measure pieces with disjoint saturations, contradicting ergodicity. If a positive-measure part of a set had only finitely many returns, choosing the point of least time in each finite orbit intersection would give a positive-measure wandering set, again impossible. In any extension preserving the conditional probabilities, a positive-measure wandering set would have fiber mass exceeding a positive constant on a base set of positive measure. Transport the slices at infinitely many returns to that base set back to one fiber. They would be disjoint with divergent total mass. This also rules out finitely many returns by the same selection argument.

For a nonzero finite-rank family in the centered space of the Haar fiber, the equivariant projection has nonnegative diagonal entries in the basis of nonzero Fourier characters. Their sum is the rank. Under transport by $`s`$ the index $`\xi`$ becomes $`s\xi`$ and translation phases cancel on the diagonal. Restrict to a positive-measure set where the rank is bounded and one fixed nonzero diagonal entry exceeds a fixed positive threshold. At a recurrent point infinitely many distinct indices then satisfy this same lower bound, contradicting the finite trace. ∎

## 24.2. Products of balls and transfer functions

Call $`k=(k_p)_p,\ k_p\in\mathbb Z\cup\{+\infty\}`$ *admissible* if $`k_p<0`$ at only finitely many places and $`k_p<1`$ only on a sparse set. Write
```math
        K(k)=\prod_p p^{k_p}\mathbb Z_p,\qquad
        j_x(a_\infty,(a_p)_p)=[a_\infty/t,(a_p/z_p)_p],
```
An infinite exponent gives the zero subgroup. The notation $`j_x(a_f)`$ sets the real component to zero. Use the formula only when the output coordinates form an adele. For fixed admissible $`k`$ and almost every $`x`$ the formula applies on all of $`K(k)`$ with image contained in $`\mathcal S`$. Indeed the set where $`p\mid z_p`$ is almost surely sparse, square divisibility occurs at only finitely many places, and only finitely many primes in the sparse set where $`k_p<1`$ divide the base almost surely. Thus
```math
      e_p(x)=k_p-v_p(z_p)\quad\text{is negative at only finitely many primes and below 1 only on a sparse set}.
```
The image $`j_x K(k)`$ is compact since each rational character reads only finitely many places. Its intersection with $`\iota_\infty(\mathbb R)`$ is zero by uniqueness of sparse representatives. On the legal domain $`j_{sx}(a)=j_x(a)/s`$. Admissible profiles are closed under finite coordinatewise minima and subtraction of the valuation vector of any fixed nonzero rational.

For ergodic $`B/X`$ set
```math
 \begin{aligned}
 M&=L^0(B,S),& Z&=\{\text{twisted cocycles}\},&
          \partial F(s,b)&=F(sb)-F(b)/s,\\
 M_c&=\{F\in M:F(b)\in j_x K(k)\text{ for some admissible } k\},\\
 Z_c&=\{\beta\in Z:\beta(s,b)\in j_{sx}K(k)\text{ for some admissible }k\},\\
 H_c&=Z/(\partial M+Z_c).
 \end{aligned}                                                       \tag{24.2}
```
One profile per element must work almost everywhere for all arrows simultaneously. Different elements may use different profiles. Give $`M,Z`$ the topology of convergence in probability, using the product of the topologies on the individual arrow domains for the latter. Both are Polish abelian groups. Algebraically all groups in (24.2) are rational vector spaces. We call $`H_c`$ the space of classes modulo compact subgroups. It needs no Polish topology. For nonergodic bases work componentwise.

**Proposition 49.** On ergodic $`B/X`$ the class of $`\beta`$ in $`H_c`$ vanishes if and only if the affine transport has a stationary conditional phase kernel differing from pointwise Haar on a set of positive measure. Vanishing is Borel detectable and the decomposition modulo compact subgroups can be chosen measurably.

**Proof.** If $`\beta=\partial F+e,\ e\in Z_c`$, Haar probability on $`F+j_x K(k)`$ works since this is a coset of a proper compact subgroup. Conversely, given a non-Haar kernel, (24.1) gives sparse cosets of positive mass at a positive-measure set of base points. This property is invariant, so holds almost everywhere. For each $`b`$ take all the finitely many sparse cosets of largest mass. In each coset consider its conditional law and use sparse coordinates relative to an arbitrary reference point $`\theta_0`$ in the coset. At the real place take the midpoint of the median interval. At each finite place take the smallest closed ball containing strictly more than half the mass. If such balls exist at arbitrarily small scales, take the point of their nested intersection and write the exponent as $`+\infty`$. There is at most one such ball at a given radius. The balls are nested and exist for large radii. In the intersection case only the lower mass bound $`1/2`$ is needed.

Write these balls as $`y_p+p^{e_p}\mathbb Z_p`$. Almost every sample is integral outside a finite set, so for some fixed finite set the event of integrality everywhere outside it has mass $`>3/4`$. By the majority rule the balls outside it are contained in $`\mathbb Z_p`$. For each sample the reciprocal sum over primes whose coordinate lies outside $`p\mathbb Z_p`$ is finite. Bound that sum by a fixed finite cutoff on an event of mass $`>3/4`$. If the selected ball is not contained in $`p\mathbb Z_p`$, the probability of lying outside $`p\mathbb Z_p`$ is at least $`1/2`$. Indeed, if the ball intersects that subgroup and is larger, $`p\mathbb Z_p`$ itself cannot contain a strict majority. Thus the probability of lying outside on the cutoff event is at least $`1/4`$. Summation shows that such primes form a sparse set. The real midpoint and finite balls therefore embed as a compact coset in $`\mathcal S`$. After adding back $`\theta_0`$ the coset is independent of the reference point and covariant under arbitrary translations and nonzero rational dilations.

Take the Minkowski sum of the compact cosets obtained from the maximal-mass cosets and divide by their number. The result is a compact coset of the same kind, with ball exponents given by the coordinatewise minimum minus the valuations of that number. This operation is covariant under the original affine arrows. Select a measurable representative $`F(b)`$ and denote the ball exponents by $`e_p(b)`$. Covariance makes $`e_p(b)+v_p(z_p)`$ invariant and thus equal by ergodicity to a fixed $`k_p`$. This profile is admissible, giving $`\beta-\partial F\in Z_c`$.

We justify both measurable selections. Given the kernel, $`(b,\theta)\mapsto\nu_b(\theta+\mathcal S)`$ is Borel. The largest positive mass is its fiber essential supremum. The total mass of the maximizing set divided by this maximum gives the number of cosets. On this set take that many independent samples from normalized $`\nu_b`$, conditioning on all pairwise differences lying outside $`\mathcal S`$. This event has positive probability and selects one point from each maximal coset. Using each sample as reference point, compute the quantities above by countably many rational endpoints and ball masses, then average the compact cosets. This average is independent of the samples. It can be recovered from conditional expectations of distances to a dense sequence and the individual ball exponents. A point in a compact set can be selected by subdivision into successively smaller nested closed balls meeting the set. These operations are jointly measurable in the kernel and base variable.

To select a kernel from $`\beta`$, view probability kernels as positive unital operators $`C(S)\to L^\infty(B)`$ with pointwise weak-star convergence on bounded sets. A countable dense family and representation of positive normalized functionals by probabilities make the space of kernels compact metrizable. Stationarity has closed graph in $`(\beta,\nu)`$. Test along each fixed arrow by characters times $`L^1`$ weights. Change of variables uses a fixed integrable density, and phases converging in probability converge in $`L^1`$ after multiplication by a fixed weight. Failure to be Haar is a countable union of closed conditions requiring fixed moments to differ from their Haar values by at least $`1/j`$. Each closed graph has closed projection by compactness of the kernel space. Take the first feasible condition, then retain solutions in nested closed balls with nonempty intersection with the solution set. This gives a Borel selection. For pointwise kernels, conditional averages over a countable increasing sequence of generating finite partitions give joint versions of character integrals. The preceding selection now gives a measurable decomposition $`\beta=\partial F+e`$. ∎

For a nonergodic base the vanishing components and their decompositions are also measurably selectable. Given a component base probability $`m`$, adjoin a fixed independent uniform variable on which the arrows act trivially. Borel real coding, distribution functions and inverse quantiles identify this nonatomic law modulo null sets with $`[0,1]`$, measurably in $`m`$. Use the same kernel space and require independence of the extra variable by testing against countably many rectangle indicators centered in that variable. The stationarity moment conditions are measurable in the parameters and continuous in the kernel. A finite batch of closed conditions is feasible if the minimum violation on the compact set is zero. Compute this minimum by an infimum over a fixed dense sequence. Intersecting over all finite batches and using nested closed balls gives a joint selection. Only measurable components relative to the given equivalent probability are needed, without a quotient by individual orbits.

## 24.3. Pullback and the kernel of the decomposition

**Lemma 50.** Let $`B'\to B`$ be relatively distal. For a pulled-back twisted cocycle the event of belonging to a component with zero class is the pullback of the original event. If $`B/X`$ is ergodic and distal, then
```math
      \partial^{-1}Z_c= I_\infty\oplus M_c,\qquad
      I_\infty=\{b\mapsto\iota_\infty(r/t):r\in\mathbb R\}.           \tag{24.3}
```

**Proof.** Vanishing pulls back directly. Conversely, take a typical ergodic component of $`B'`$. Its $`B`$ marginal is an ergodic component of $`B`$. The distal tower remains distal there, since countably many bounded finite-rank generating families still transform with finite rank at each stage, and increasing limits are generated by countable unions. See [§3.1](03-systems.md) for covariance of component conditional laws. If $`\beta=\partial F+e`$ after pullback, adjoin on this component a Haar coordinate $`u`$ in $`K(k)`$, translating it by $`j_{sx}^{-1}e(s,b')`$ along the arrows. This is a compact extension since translation multiplies each character by a phase. The coordinate $`F(b')+j_x(u)`$ realizes the original affine transport. Its conditional law given $`B`$ cannot be Haar, since Lemma 48 would then make it a nontrivial relatively weakly mixing factor of a distal system, contrary to [Lemma 6](03-systems.md). Proposition 49 gives descent.

Now let $`\partial F\in Z_c`$ and set $`\theta=F+j_x(u)`$, translating $`u`$ by $`-j_{sx}^{-1}\partial F`$ so that $`\theta`$ transforms by pure division. Since $`\partial F`$ takes sparse values, $`\{F\notin\mathcal S\}`$ is invariant on $`B`$. Positive probability would imply full probability, and since the ball image is sparse, $`\theta\notin\mathcal S`$ would then also hold almost surely. The extension by the ball remains distal over $`X`$. But Theorem 43 would make $`\theta`$ Haar given $`X`$, contrary to Lemma 48. Hence $`F\in\mathcal S`$ almost everywhere. Take its sparse representative $`(r_b,w_b)`$. The invariant $`t r_b`$ is constant. At finite places
```math
                  \min(k_p,v_p(z_p w_{b,p}))
```
is invariant since the normalized increments lie in $`K(k)`$. The resulting constant profile is admissible, giving $`[0,w_b]\in M_c`$. The reverse inclusion and directness follow by definition and uniqueness of sparse representatives. ∎

---

[23](23-bilinear.md) ← [Contents](README.md) → [25](25-cochains.md)
