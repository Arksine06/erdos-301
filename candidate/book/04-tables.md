# 4. Finite fitting by genuine tables and diagonal nets

We continue [§2.1](02-density.md) and [Chapter 3](03-systems.md). Henceforth rows $`c=(c_0,c_1,c_2,c_3)`$ have four positions, also called slots $`i,j`$, with arbitrary relabeling. We often abbreviate $`U_s y`$ to $`s y`$.

## 4.1. Experiments and separation

A finite experiment is a joint probability on finitely many genuine tables $`a`$ and a base point $`x\in X`$. Each table samples only where all $`x_i=a_i x`$ are defined, with bounded density relative to $`\mu`$. The bound may depend on the experiment. For a fixed stationary system $`Y/X`$ draw $`y\sim Y\mid x`$ once, giving endpoints $`a_i y`$. Unless stated otherwise each system uses its own common root. For bounded measurable $`F_i`$ the product moment given $`a,x`$ is

```math
        M_Y(F_0,\ldots,F_3)=\int\prod_i F_i(a_i y)\,d\nu_x^Y(y).
```

For $`Y`$ containing $`X\times\Sigma`$ define the **target**

```math
        M_Y^{\rm tar}((x_i)_i)=
            \int \prod_i \mathbb E(F_i\mid x_i,\eta_i)\,dm_c(\eta).
```

For trivial $`\Sigma`$ this is the conditional product given the respective base points. We may specify targets separately for several factors. Targets always include finite product tests on $`X`$. Each slot has the original conditional law both for genuine tables and for targets. No such convention fixes correlations between slots.

Two other kinds of quantities will be used.

* **Two-point inner products.** Let $`E`$ be a measurable unitary bundle on $`X`$ without nonzero equivariant sections. For $`i\ne j`$ and bounded-norm sections $`f,g`$ read

```math
        [f,g]_{ij}(a,x)=\langle L_{a_j/a_i} f(x_i),g(x_j)\rangle,
```

The inner product is linear in its first argument. We allow multipliers that are finite sums of products of bounded single-slot base functions. These signed quantities have target zero.
* **Nonnegative errors.** For specified bounded nonnegative measurable $`e(a,x)`$ the target is zero. Examples include conditional squared deviations, conditional label matching probabilities and equality events for real readings. When thresholds occur we specify the order of limits.

Use only defined rational ratios. Rerooting at the first position and replacing $`a_i`$ by $`a_i/a_0`$ preserves all genuine table moments by conditional transport. It also preserves two-point inner products. Apply the same convention to additional errors only when invariant under rerooting. For label matches given by measurable sections rerooting carries the equality to another fiber, preserving the event.

A collection of tests admits **finite fitting of compatible laws** if for every height threshold, compatible law, finite list and tolerance there is a finite experiment bringing every signed integral within tolerance of its target integral and every nonnegative error integral below tolerance. Write $`\mathcal T^\Sigma(Y)`$ for this property for all product moments of $`Y`$, with superscript $`+`$ to include all two-point inner products. Other errors will be specified separately.

**Lemma 8 (separation).** Finite fitting is equivalent to the following implication for every height threshold. Let $`H`$ be a real linear combination of constants, product moments and the required two-point inner products, taking real and imaginary parts. If every genuine table satisfies at almost every admissible root

```math
                 H(a,x)+\sum_\ell \alpha_\ell e_\ell(a,x)\ge0,
                          \qquad \alpha_\ell\ge0,                    \tag{4.1}
```

then $`H^{\rm tar}((x_i)_i)\ge0`$ almost surely under every compatible law. In particular fitting $`X`$ gives Input A of Chapter 2.

**Proof.** In finite dimensions take the set of experiment integral vectors, add the positive orthant in the error coordinates and take the closure. This closed convex set admits strict separation from any target outside it. The orthant forces the coefficients in (4.1) to be nonnegative on errors. A single table may use normalized restriction to any admissible positive-measure subset, so separation gives precisely (4.1) after adjusting the constant. Conversely if a target is negative with positive probability, restrict and renormalize the compatible law there. Marginal absolute continuity persists, and fitting now contradicts the averaged table inequality. For Input A use positivity of the target integral of $`\prod_i1_{B_i}(x_i)`$. ∎

Thus a contradiction to (4.1) may start from tuples with target $`\le-\delta`$. Partition all single-slot conditional means on the finite list into small cells as $`L^1(\Sigma)`$-valued functions. Keeping each slot in its cell preserves half the negative margin. Single-slot base functions can also be included. Fitting passes to increasing limits of factors. For uniformly bounded $`L^1`$ approximations include each slot's conditional absolute error given $`X`$ among the base tests in advance to control both table and target. For marginal densities relative to $`\mu`$ that may be unbounded, first fix uniform function bounds and then use absolute continuity. For phase averages only the Haar marginals of the plane are needed. Signed two-point inner products cannot automatically be multiplied by functions arising only after passage to the limit.

## 4.2. Joint conditional laws and transport

To test a larger system $`Y`$ we often take an intermediate limit. Each such construction uses a fixed countable collection of actual systems. The same method handles joint observations of countable measurable label bundles, closed graphs and conditional laws.

**Lemma 9.** Suppose a collection admits fitting. In the same experiment also observe the endpoints of arbitrary systems, auxiliary coordinates in at most countably many compact metrizable spaces, and a larger system occurring in a proposed (4.1). For auxiliary coordinates pass only continuous cylinder tests, closed constraints and properties separately proved to pass. Fix a compatible law and include the following observations using countable determining families and the specified functions.

1. All rectangle tests of the smaller factors with base rectangle multipliers. Pure phases can be included when present. Specify only the desired targets for the respective additional systems.
2. Functions at each endpoint with their conditional means given $`X`$, the necessary conditional moments, domain indicators and pullbacks by every fixed rational arrow.
3. Two-point inner products and nonnegative errors already known to vanish, including versions moved by each fixed common multiplier $`s`$. Allow base rectangle multipliers for two-point terms. Unweighted upper bounds suffice for nonnegative errors. These pullbacks must remain within the known fitting assertions.

Then there is a limiting joint law with the given compatible base law. Conditional on all base points, each endpoint has its original single-slot kernel and each specified smaller projection has its target kernel. If $`Y`$ is ergodic and all two-point terms are available, every pair of $`Y`$ endpoints may be made conditionally independent given the full base tuple. When moments of the larger system occur in (4.1), we may require the transported inequality for the limiting kernel at almost every base tuple and every admissible common $`s`$, dropping the vanishing terms. This gives neither stationarity yet nor pairwise independence conditional on all pure phases.

**Proof.** Encode standard spaces in countable products of compact real intervals. Include coordinates for all required measurable readings, generators and prescribed bounded functions, using bounded injections for unbounded real readings. Integrals of the coordinate polynomial algebra determine compact-space laws. For each original single slot include its functions, their conditional means given $`X`$ and products of these means with base rectangles. Its limit marginal is thus the required pushforward probability, concentrated on the original Borel image. After listing the required coordinates add base conditional means of all finite rational polynomials and all arrow pullbacks, repeating countably often. On decoding, transport, readings and domain indicators retain their meanings. Encode any required compact-space probability kernel by integrals of continuous cylinder functions. Continuity preserves marginal projection identities.

Almost sure identities on one original endpoint persist by its marginal. Open conditions involving several endpoints need a separate argument. To recover extra coordinates in a noncompact standard space one must prove concentration on its coded image, for example by a fixed marginal. Escaping multiplier heights illustrate the danger. Preserve conditional marginals of joint kernels by closed identities equating single-endpoint continuous cylinder integrals of the kernel with the specified conditional means. Checking the averaged kernel alone is insufficient.

Take a diagonal sequence of tolerances tending to zero with weak convergence in the compact encoding. Limits of base rectangles and smaller factor rectangles determine the conditional projections given the base. Even without a target for the larger system, given a genuine table and root base point, a single-endpoint conditional mean reads only that endpoint's base. Its kernel thus persists given the whole base tuple. For ergodic $`Y`$ the bundle $`L^2_0(Y\mid X)`$ has no nonzero equivariant section. Correlations at a common root of two centered functions are two-point inner products. Include them with base rectangles to obtain conditional pair products.

Multiply (4.1) moved by a common $`s`$ by the indicator that all endpoints are defined and by any nonnegative base rectangle. Integrate first in the original experiment. The product part of $`H`$ uses fixed pullbacks. For vanishing inner products transport the moved sections back by inverse arrows and make the same substitution in the base multipliers. Bounded weights preserve vanishing of nonnegative errors. This gives the inequality conditional on the base in the limit. A new error under investigation must be retained as an event testable in the compact encoding and its interpretation justified. For instance record subgroups by membership indicators at all fixed indices in enumerated fibers, with the operation table at one slot. Group axioms are closed conditions on finite indices and variable single-slot indices can be truncated by their marginal law. A nonzero witness needs a surviving positive lower bound on fixed sections. Mere existence of some nonzero element in each experiment does not suffice. ∎

**Lemma 10 (simultaneous stationarization).** Write the compatible base tuple as $`x_i=x_i(\omega,z)`$. Given $`\omega`$ sample $`z`$ on an ergodic nonsingular base with law absolutely continuous relative to its reference probability. Common active arrows $`z\mapsto s z`$ induce $`x_i\mapsto s x_i`$. We may first extend each $`x_i`$ and all systems to the full positive time axis. Require the inequalities of Lemma 9 only at the original samples, but there require their transported versions for **all** admissible $`s`$ on the same coordinates. The kernel can then be replaced by one stationary under the common active arrows, preserving single-slot laws, smaller projections, established conditional pair products and the required inequalities. Discrete relations closed under common transport persist under the coding rules below.

**Proof.** Retain the parameter and active point without requiring their recovery from the tuple. Let $`C_\omega`$ be the positive-density set of the conditional sampling law, equivalent there to the reference law. Restrict the increasing finite relations of [§3.1](03-systems.md) to $`C_\omega`$. At each point transport the old kernels from every point in its column, including itself, back by common multipliers and average with equal weights. This convex average of probability kernels needs no invariance of the active sampling measure. It is exactly covariant on that finite relation. Since the original kernel satisfies all admissible transported restrictions simultaneously, the average satisfies the same linear restrictions on the section. Known conditional projections transport to their counterparts and common division preserves the pure phase plane.

Fix a reference measure on $`(\omega,z)`$ and take a subsequential weak-star limit in $`L^\infty`$ of kernel integrals against countably many continuous cylinders. Positivity, normalization and consistency give a probability kernel. For a fixed arrow change of variables uses only an integrable Radon–Nikodym derivative. Encode endpoint transports as in Lemma 9, so eventual membership in the finite relations passes equivariance to the limit. For closed operations, subspace conditions and equality tests involving countable index changes depending on the base, partition by finitely many changes at a time. If an index depends on an actual random endpoint, include the index function there and truncate rare indices using the fixed marginal. To specify a single additional endpoint law given a joint projection, multiply the identity by determining tests of that projection, with conditional means fixed on one endpoint or a fixed joint projection. Closed linear equations and inequalities thus persist.

For almost every $`\omega`$ ergodicity makes the saturation of $`C_\omega`$ conull. Extend via the first return arrow to the section. Equivariance within the section ensures consistency. No further inequalities are asserted off the sample. For original finite-band systems read only on the section, return to the band as in [§1.2](01-base.md). ∎

Ergodicity here serves only to extend from the section. Stationarity concerns transport of conditional laws. The sampling density need not be invariant. Nonlinear operations involving all random coordinates require the kernel coordinate conditions above before taking limits.

## 4.3. Diagonal nets

Anchor at position 0 with $`a_0=1,\ x=x_0`$ and write the experiment law as

```math
                      \sum_a w_\alpha(x,a)\,d\mu(x).
```

Each $`a`$ has nonnegative density $`w_\alpha(x,a)`$. Each $`\alpha`$ uses finitely many $`a`$ with bounded densities. Direct the net by finite lists, increasing height thresholds and decreasing tolerances. Fix an ultrafilter containing all tails for limits. Standard systems and measurable real functions can be coded on a common standard Borel space as a set, so we may impose all lists proved finitely compatible. A **diagonal net** satisfies three requirements.

* All pairwise heights tend to infinity.
* Integrals of arbitrary bounded base rectangle tests approach those for one point $`x\sim\mu`$ repeated four times. Thus for each fixed base set all four membership indicators agree with probability tending to 1.
* For fixed $`s`$ restrict to simultaneous admissibility of $`s`$ and send $`x`$ to $`sx`$, **keeping all multiplier ratios $`a`$**. The resulting finite measure differs in total variation by a quantity tending to zero from the original experiment restricted to simultaneous admissibility of $`1/s`$.

**Lemma 11.** Finite fitting of the diagonal compatible law on $`X`$ as in §4.1 yields a diagonal net preserving all specified system targets and nonnegative error targets. Assume each error after fixed common transport can still be listed as an error or bounded by a bounded multiple of a finite sum of such errors. Two-point inner products can also be preserved with the prescribed base rectangle multipliers.

**Proof.** Given finitely many $`s`$ choose $`Z`$ containing their prime supports. For a fixed table $`a`$ restrict each $`Z`$-smooth column to $`x`$ where all $`a_i x`$ are defined. Given the original sample reselect the anchor uniformly in this subcolumn, keeping multiplier ratios. This is precisely the subcolumn of available common moves. The averaging retains finitely many $`a`$ and takes conditional expectations of bounded densities, still bounded, giving exact stationarity under these partial maps.

**Before** choosing the original experiment, select finitely many possible sets of within-column multipliers covering $`\mu`$-probability $`>1-\delta`$. Each set is finite and only countably many are possible. Include the indicators of these possibilities and all required pullbacks in the original fitting. Except with small probability the four slots then have the same multiplier set from this finite list. For each possibility the required average is an equally weighted sum of fixed simultaneous pullbacks with conditions expressible as base rectangles. The target is unchanged by uniformity of $`\mu`$ within columns, conditional transport and invariance of plane Haar under common division. Use the corresponding base multipliers for two-point terms. For nonnegative errors bound the sum of all pullbacks. Boundedness controls the exceptional points. Let $`\delta`$ tend to zero. ∎

Retaining only some positions and reanchoring at one of them preserves the corresponding three properties. Reanchoring commutes with common moves, and the original domain indicators agree asymptotically, controlling the domain difference from dropping endpoints. Conditional transport preserves the upper sample law under rerooting. Any fixed bounded measurable $`\phi(x)`$ may multiply the original diagonal target, and nonnegative errors still vanish after multiplication by $`|\phi|`$. This does not cover arbitrary varying multipliers or unbounded densities.

## 4.4. Conditional squares and genuine relations

Given $`Y/B/X`$ and $`a,x`$ sample $`b\sim B\mid x`$ and put $`b_i=a_i b`$. Define

```math
 \Delta_I(b,a)=
    \int\prod_{i\in I} f_i(a_i y)\,d\nu_b^Y(y)
                -\prod_{i\in I}\mathbb E(f_i\mid B)(b_i),\qquad
 P_l(Y/B):\quad \lim\mathbb E |\Delta_I|^2=0\quad(|I|\le l).          \tag{4.2}
```

Here $`f_i`$ are arbitrary fixed bounded tests. The nonnegative error integrates the square over $`b`$ given $`a,x`$. Every actual single-slot $`Y`$ marginal converges on all fixed bounded functions to the original law. Thus a uniformly bounded $`L^1`$-dense family suffices in (4.2). One may also approximate one slot at a time keeping the other bounds fixed. For both terms the absolute error is controlled by the corresponding single-slot conditional absolute error times the remaining bounds. Squaring costs a further fixed bound.

For weakly mixing $`Y/B`$, integrating the squared $`P_2`$ deviation over $`b\mid x`$ gives exactly a two-point inner product. Center both functions over $`B`$ and take

```math
            E_x=\int_{b\mid x}^{\oplus}
                       \mathcal H_b^0\otimes\overline{\mathcal H_b^0}\,d\nu_x^B(b).
```

Use sections $`f_i^0\otimes\overline{f_i^0}`$ and $`\overline{f_j^0}\otimes f_j^0`$. Transport includes moving the $`b`$ index. A nonzero equivariant section gives a nonzero covariant Hilbert–Schmidt operator on $`\mathcal H_b^0`$, contradicting [Lemma 5](03-systems.md). The full two-point targets thus yield $`P_2`$ for weakly mixing extensions over arbitrary bases, including nonergodic ones.

For an affine Haar layer with countable abelian labels $`\Lambda/B`$ take measurable sections $`\ell_i(b_i)`$ at the respective slots. Set

```math
 R_I(a,b)=\left\{(\ell_i)_i\in\bigoplus_{i\in I}\Lambda_{b_i}:
                    \sum_{i\in I} L_{a_i}^{-1}\ell_i=0\right\}.        \tag{4.3}
```

This is a subgroup. For the corresponding character tests $`|\Delta_I|^2`$ is precisely the indicator of membership with labels not all zero. Thus $`P_l`$ is equivalent to vanishing nonzero matching probabilities for fixed measurable labels in at most $`l`$ slots. For the converse use fiberwise Fourier expansions with finite truncations. The coefficients are bounded but there can be many terms, so approximate one endpoint at a time, letting subsequent tolerances depend on the bounds already chosen. This also explains why affine translations do not affect the criterion.

Every diagonal net gives a **single-axis environment** for suitable fixed countable determining families. Encode $`x_i,b_i`$ and the entire joint probability kernel of the $`Y_i`$ given the actual $`a,b`$,

```math
                  K_{a,b}=\mathcal L((a_i y)_i\mid a,b)
```

and take the ultrafilter limit in the compact encoding of Lemma 9, including all required pullbacks of bases, tests, factors and conditional moments. Here $`Y_i`$ are readings of the same system at different positions. For label bundles include all membership indicators of $`R_I`$ and the group operation tables at the endpoints. In the limit the base $`X`$ is common, each $`b_i`$ has its original marginal and the $`Y_i`$ outside the environment are resampled conditionally from the recorded joint kernel with single-slot projections exactly $`Y\mid b_i`$. Simultaneous stationarity follows from the third condition in §4.3 and transport of the actual kernel given $`a,b`$. Membership indicators of $`R_I`$ use countable indices, and arrow reindexing can be truncated slotwise, so these indicators are covariant too. A **genuine relation** in the limit refers to $`R_I`$ retained this way. It cannot be inferred from a vanishing mean alone.

Recording the whole kernel has three consequences.

1. $`P_l`$ holds exactly when, for almost every environment, any at most $`l`$ of the $`Y_i`$ have the product of their conditional laws given the respective $`b_i`$. Indeed each $`|\Delta_I|^2`$ becomes the squared modulus of a conditional moment difference, and a countable determining family suffices. For label tests $`\ell_i`$ take the countable intersection over endpoint enumerations. Under $`P_{k-1}`$ the $`k`$-slot $`R_I`$ for weakly mixing labels projects injectively to each coordinate.
2. If $`B`$ is extended to $`B'`$ with $`Y\mid B'=Y\mid B`$, the joint kernel of $`Y`$ endpoints given the actual new root is still the old kernel. This is the same probability coordinate in each experiment. Thus we may carry the old kernel into the limit and read old endpoints from it given the new environment. In the reverse direction only individual new endpoints retain their original conditional laws given the old relation and old endpoints. Indeed given old $`a,b`$ the law of $`b'_i`$ is $`B'\mid b_i`$. Multiply by any coded determining test of the old environment and pass to the limit. This gives no independence between new endpoints given old relations.
3. Suppose all ergodic distal systems $`D/X`$ have conditional product targets and $`P_l`$ holds for all weakly mixing extensions of ergodic bases. For any ergodic $`B/X`$ at most $`l`$ endpoints then have conditional product law given $`X`$. Take $`D=D(B/X)`$, apply (4.2) to $`B/D`$ and then use the target for $`D`$. Here we condition only on $`X`$, before conditioning on the whole environment.

## 4.5. Passing the square criterion through an intermediate distal tower

**Lemma 12.** Suppose $`Y/B`$ is weakly mixing and $`Z`$ is intermediate. Then $`P_l(Z/B)`$ implies $`P_l(D(Y/Z)/B)`$.

**Proof.** First adjoin one compact layer $`K(Y/Z)`$. In a single-axis environment for fixed $`|I|\le l`$, the conditional law of $`(z_i)_{i\in I}`$ is $`\prod_i\nu_{b_i}^Z`$. At slot $`i`$ choose a bounded finite-rank basis $`v_{i,\alpha}`$ in $`Y/Z`$, with one slot centered over $`Z`$. Bases may vanish off invariant supports. Write

```math
 m_{\boldsymbol\alpha}=
       \mathbb E\left[\prod_i v_{i,\alpha_i}(y_i)\ \middle|\
                              \text{environment},(z_i)_{i\in I}\right].
```

Any nonzero moment gives, conditional on the environment, a nonzero vector in $`\bigotimes_{i\in I}L^2(Y\mid b_i)`$, namely

```math
             \sum_{\boldsymbol\alpha}
                 \overline{m_{\boldsymbol\alpha}((z_i)_i)}
                                \prod_i v_{i,\alpha_i}(y_i).
```

Its squared norm is the integral of $`\sum |m_{\boldsymbol\alpha}|^2`$ under the product law of $`z`$ above. The bases and moments transform by the same unitary matrices, so conjugate pairing gives an equivariant vector. The centered slot belongs to $`L^2_0(Y\mid b_i)`$. By [Lemma 5](03-systems.md) even after pullback from $`b_i`$ to the environment no such nonzero vector exists. Thus every moment with a centered basis vanishes. Density in [Lemma 6](03-systems.md) and single-slot approximation in §4.4 give the conditional product. Repeat at successor stages and approximate slotwise at increasing limits. ∎

For weakly mixing labels $`\Lambda/B`$ fix an equivariant subgroup $`T`$. By Lemmas 7 and 12, $`P_k(\widehat T/B)`$ implies $`P_k(\widehat {T^*}/B)`$ even with affine translations. If $`P_{k-1}`$ also holds for the weakly mixing quotient $`\Lambda/T^*`$, no endpoint label in a nonzero genuine relation in the $`k`$-slot limit belongs to $`T^*`$. Indeed, mixed membership would give a nonzero match on a proper subset after projection. Full membership is excluded by the preceding implication. This argument applies to comparisons after base extension, provided one checks each time whether $`P_{k-1}`$ and $`P_k`$ require ergodic bases.

There is also a grouped version. If $`P_{k-1}`$ applies to the quotient, membership indicators in $`T^*`$ agree at all endpoints of any nonzero genuine relation. When the enlarged base is pulled back at all endpoints, conditional on the old relation and old endpoints the common indicator has probability

```math
                   q_i(b_i,\ell_i)
                =\Pr\{\ell_i\in T^*_{b'_i}\mid b_i\}
```

with the same value for every $`i`$ by the single-slot assertion of §4.4(2). If this probability must vanish, exclude its positive support and even the essential union of any collection of such supports. Assigning summable positive weights to countable indices realizes each essential union by countably many sets. This avoids an uncountable intersection of exceptional-set complements from different extensions.

---

[Previous · 3](03-systems.md) · [Contents](README.md) · [Next · 5](05-reduction.md)
