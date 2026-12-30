# 12. Exact equalities and real affine pieces

We begin verifying the original-net properties required in [§9.1](09-membership.md) with tests that can be added to finite fitting. For the majority correction method see [Raskhodnikova and Rubinfeld, *Linearity and Group Homomorphism Testing*](https://cs-people.bu.edu/sofya/pubs/TestingLinearityEncyclopedia.pdf#page=2). We give direct proofs for local real intervals and infinite compact groups.

## 12.1. A real equality test

Let $`D/X`$ be ergodic and distal, and let $`f_i:D\to L`$ be four measurable functions into a separable real Hilbert space. We also allow $`L=\mathbb R^{\mathbb N}`$ with the product topology, checking continuity coordinatewise in the same proof. Write

```math
      E(f)=\bigcup_{u,v\in L:\ \Pr_D(f=u/t+v)>0}
                        \{d:f(d)=u/t+v\}.
```

Distinct parameter pairs can agree at only one time value, so the union is countable. Here $`t`$ always denotes the real time at the base point. We seek a [diagonal net](04-tables.md) on which, for each fixed set of observables,

```math
 \Pr\{\textstyle\sum_i f_i(d_i)=0,\quad
                  d_j\notin E(f_j)\text{ for some }j\}\longrightarrow0 ,
                      \qquad d_i=a_i d,\quad d\sim D\mid x .            \tag{12.1}
```

For each fixed rational quadruple $`h`$ not parallel to $`c`$ we also want to exclude a second rational equality,

```math
                         \Pr\{\sum_i h_i/t_i=0\}\longrightarrow0.      \tag{12.2}
```

These are probabilities of actual equalities. Since the $`t_i`$ agree in the limit, a limiting inequality cannot establish (12.2).

**Proposition 27.** Assume finite fitting for all compatible laws, including the designated system's projection target and conditional product targets for any finite list of ergodic distal systems, possibly with other jointly attainable tests as in [Lemma 11](04-tables.md). Then (12.1) and (12.2) may be required simultaneously when taking a diagonal net, retaining these tests. Only the separate projections are needed for the designated system and the additional distal layers. A new joining may be used for each finite list.

Choose the following class of compatible laws for $`c`$. Write $`s_i=c_i/t_i,\ h_{ip}=c_i/z_{ip}`$. Use independence across places, a real density on the zero-sum hyperplane, and, at each low prime $`p\le P`$, Haar measure on the zero-sum slice of equal-radius balls in reciprocal coordinates centered at a compatible point. Choose radii small enough to fix valuations and $`P`$ sufficiently large to include all primes involved in $`c`$. At each $`p>P`$ select all four positions or any triple, each of these five choices with probability $`1/(4p)`$, and the empty set otherwise. Selected positions have valuation $`v_{ip}=1`$, the others zero. Put

```math
    m_p=\max_i v_{ip},\quad b_i=p^{m_p-v_{ip}},\quad
            h_{ip}=p^{-m_p}b_i u_i,\qquad \sum_i b_i u_i=0 .
```

Take the $`u_i`$ with the normalized restriction of hyperplane Haar measure to units. The local symbols $`b_i,u_i`$ depend on the prime. At least three coefficients are one, so solving for one of these gives acceptance probability at least $`1-1/(p-1)`$. Invariance under common multiplication by a unit gives each $`u_i`$ the Haar marginal on units. At a single position $`v_{ip}=1`$ has probability exactly $`1/p`$. Thus the high-prime marginal is absolutely continuous relative to the original geometric product, with total variation distance tending to zero as $`P\to\infty`$ since the local errors $`O(p^{-2})`$ are summable. No uniform pointwise density bound is used.

**Lemma 28.** Under any such law, if conditionally on the base points the endpoints are sampled independently from $`d_i\sim D\mid x_i`$, the bad event of (12.1) has probability zero. Distality of $`D`$ is unnecessary here. Conditional independence over the respective base points and single-position absolute continuity suffice.

To start the proof remove the extra randomness. Given all $`x_i`$, almost surely on a fixed-sum event each $`f_i`$ takes an atom of its own conditional law, by fixing all other variables in turn. First restrict one offending position to the complement of $`E(f_i)`$, using a subprobability. Enumerate the atoms measurably. If the bad event has positive probability, fix an atom number at each position so that functions of $`(t_i,z_i)`$ alone still satisfy the equality with positive probability, with all chosen atom masses positive. Keep these single-end restrictions throughout.

## 12.2. Three facts about majorities

Below $`o(1)`$ applies to any sequence with vanishing failure probability, with constants independent of groups and functions. An atom of mass greater than half is called the majority value. Use zero provisionally when none exists. The choice is measurable by countable refining partitions or countable-section selection on atoms.

1. Suppose $`U,V`$ have maximal correlation at most $`\rho<1`$, meaning that all centered square-integrable single-end observables have absolute correlation at most $`\rho`$. If $`F(U)=G(V)`$ with probability $`1-o(1)`$, then $`F(U)`$ has a majority value of mass $`1-o(1)`$. For any finite partition with respective cell probability vectors $`p,q`$, the probability of occupying the same cell is at most

```math
  p\cdot q+\rho\sqrt{(1-\|p\|^2)(1-\|q\|^2)}
          \le\sqrt{\|p\|^2+\rho^2(1-\|p\|^2)} .
```

Sum the covariance bounds over cells and apply Cauchy–Schwarz. Refining the partitions forces the sum of squared masses to tend to one, so an atom has nearly full mass. For independent pairs of coordinates the product maximal correlation is bounded by the supremum of the individual bounds. Conditional averaging splits into constant and centered spaces, and each nonconstant tensor summand has at least one centered factor. Approximate infinite products by finite cylinders.

2. Suppose $`K`$ is compact metrizable abelian and $`a:K\to L`$ satisfies $`a(u+v)=a(u)+a(v)`$ with probability $`1-o(1)`$ for independent Haar $`u,v`$. Then $`a=0`$ with probability $`1-o(1)`$. For each fixed $`x`$ use independent Haar $`u,w`$ and compare two expansions of $`a(x+u+w)`$. This gives

```math
                     a(x+u)-a(u)=a(x+w)-a(w)
```

with probability $`1-o(1)`$ uniformly in $`x`$. Take the majority value $`b(x)`$ of this increment. Comparing successive increments and the total increment at the same starting $`u`$, all three majorities occur simultaneously with positive probability. Thus $`b`$ is exactly additive for all $`x,y`$. Measurable additivity implies continuity. Indeed, on some positive-measure set the map is bounded. Its difference set contains a neighborhood of zero by continuity of Haar translations. Applying this bound to arbitrarily large integer multiples gives continuity at zero. Use this argument per coordinate for a product space. Since $`L`$ has no nontrivial compact subgroup, $`b=0`$. The original test gives $`a=b`$ except with probability $`o(1)`$.

3. On the real hyperplane $`\sum_i x_i=0,\ |x_i|<1`$ take the uniform law. If $`\sum_i g_i(x_i)=0`$ with probability $`1-o(1)`$, then on a fixed common small interval $`(-\delta,\delta)`$ each $`g_i`$ agrees exactly with an affine function except on a relative $`o(1)`$ set. Fix $`i\ne j`$ and sample $`x_i,x_j,h`$ independently and uniformly on $`(-1/10,1/10)`$, with a third coordinate in the same interval and the fourth completing the zero sum. Replace $`x_i,x_j`$ by $`x_i+h,x_j-h`$. Both laws have bounded densities relative to the original slice. Thus

```math
                    g_i(x_i+h)-g_i(x_i)=g_j(x_j)-g_j(x_j-h)
```

except with probability $`o(1)`$. Given $`h`$ the sides are independent, so the left side equals a majority value $`a(h)`$ with the same asymptotic accuracy. Take independent uniform $`x_i,h,k\in(-\ell,\ell),\ \ell=1/40`$. Comparing three increments gives $`a(h+k)=a(h)+a(k)`$ except with probability $`o(1)`$, since the two-dimensional laws used have fixed density bounds.

For any $`|z|\le\ell/4`$, take independent uniform $`u,w\in(-\ell/2,\ell/2)`$ and compare two expansions of $`a(z+u+w)`$. As in part 2 the increment has a majority $`b(z)`$ of mass uniformly $`1-o(1)`$. When $`z,z',z+z'`$ all lie in this small interval, use a common starting $`u\in(-\ell/4,\ell/4)`$ for the successive increments. Thus $`b`$ is locally additive. Differences of a positive-measure set on which it is bounded give continuity, hence $`b(z)=zA`$. The original addition test gives $`a=b`$ except on a relative $`o(1)`$ set. Now take independent $`x_i,x'_i`$ in $`(-\ell/10,\ell/10)`$ and use $`h=x'_i-x_i`$. Then $`g_i(x_i)-x_iA`$ equals an independent copy with probability $`1-o(1)`$. Taking the majority proves the assertion. All three arguments allow conditioning parameters when the average failure rate vanishes, by first applying Markov's inequality to discard the small set of high conditional failure rates.

## 12.3. Removing dependence on units

Return to the positive-probability equality of Lemma 28. Enlarge the low range to $`p\le R`$, subdividing into reciprocal balls of common precision at each place sufficient to determine valuations. At low primes the conditional slice retains uniform zero-sum perturbations in a common ideal. The higher primes are unchanged. Replace the real density by the uniform law on a bounded hyperplane box, adding positivity of the old density to the event, still of positive probability. Use martingale density points for successively finer finite ranges, then real Lebesgue density points of the sections for the countably many cylinders. This gives low-prime cells and real hyperplane boxes of equal coordinate radii, with $`R\to\infty`$, where the equality and all restrictions hold jointly with probability $`1-o(1)`$. Indeed, at almost every fixed real point first take finite-place cells where conditional expectations converge to the event indicator, then choose sufficiently small real boxes. Work inside these boxes, ultimately keeping just one with small enough error.

Fix the real coordinates and all valuations. The finite-place variables at each position now consist of low-prime ideal perturbations and high-prime units $`u_i`$. Fix the target position $`i`$. At each $`p>R`$ choose $`j\ne i`$ with $`b_j=1`$. Group the primes by $`j`$ into at most three groups, assigning the low primes to any one group. Fix one group and hold the others fixed. At low primes translate $`i,j`$ oppositely by independent Haar shifts in the common ideals. At each high prime in the group start with an independent Haar $`h\in\mathbb Z_p`$ and set

```math
                         u_i'=u_i+h,\qquad u_j'=u_j-b_i h .
```

Condition at this place on both new values being units, then take the product of the conditioned laws. Conditioning the infinite product directly on simultaneous admissibility would be unjustified. The following estimates are uniform in the valuations.

* At one place both initial and final marginals differ from the original slice law in total variation by $`O(p^{-2})`$. For $`b_i=p`$ acceptance is constant $`1-1/p`$. For $`b_i=1`$ acceptance given the original tuple is $`1-2/p+1_{\{u_i+u_j=0\bmod p\}}/p`$. The exceptional event has probability $`O(1/p)`$ by solving at a unit coefficient outside $`i,j`$ and using the original lower bound for acceptance. Normalize to get the estimate, using inverse translation for the final tuple.
* The local joint law of $`(u_i,u'_i)`$ differs from independent Haar units by $`O(p^{-2})`$ in total variation. First require only that $`u'_i`$ be a unit, giving exact independence. This suffices when $`b_i=p`$. Otherwise for $`h\ne0\bmod p`$, given $`u_i,u_i'`$, failure of $`u'_j`$ has probability $`1/p+O(p^{-2})`$. Indeed it requires $`u_j=h\bmod p`$, whence $`u_i+u_j\ne0\bmod p`$. If only one remaining coefficient is a unit, solving there always succeeds. Otherwise the rejected fraction is $`O(1/p)`$. Before specifying $`u_j`$ the same solution has acceptance $`1-O(1/p)`$. For $`h=0\bmod p`$ failure has probability zero, and this exception has probability $`1/(p-1)`$. Normalization gives the claim.
* Given $`h`$, the maximal correlation of $`u_i,u_j`$ is $`O(p^{-1/2})`$. Use independent coordinates satisfying their individual old and new unit restrictions as reference. Sample the remaining variables freely up to a last coefficient one and solve there by zero sum. Let $`e`$ be the failure probability given $`u_i,u_j`$. Conditional on either one alone, the mean of $`e`$ is $`O(1/p)`$. When $`b_i=p`$ and $`u_j`$ is fixed another free unit coefficient remains. In all other cases one free term with unit coefficient suffices. Thus the true joint density relative to the product of its marginals is bounded and differs from one in $`L^1`$ by $`O(1/p)`$. Its $`L^2`$ deviation bounds the norm of conditional averaging on centered functions. At low primes the two coordinates are independent given the shift.

The first two total variation bounds sum to $`o(1)`$ for $`p>R`$. The third stays $`o(1)`$ under products by §12.2(1). Thus both tuples usually satisfy the equality simultaneously. The increment at $`i`$ equals the negative increment at $`j`$. Given the whole group of shifts, the increments still obey the maximal correlation bound. By the majority conclusion and the second estimate, for two independent samples $`u,v`$ of this group at endpoint $`i`$ we obtain

```math
                        f_i(v)-f_i(u)=a(v-u)
```

except with probability $`o(1)`$, with unchanged observables as parameters.

Draw a third independent sample $`w`$. At high primes the density of $`(h,k)=(v-u,w-v)`$ relative to additive product Haar measure is

```math
                \frac{1-\#\{0,h,h+k\bmod p\}/p}{(1-1/p)^3}.
```

The deviation is $`O(p^{-2})`$ outside coincident residues of probability $`O(1/p)`$, and $`O(1/p)`$ on those residues. Total variation is thus $`O(p^{-2})`$. At low primes the differences are independent Haar. Comparing the three increments gives the exact addition identity for $`a`$ with probability tending to one on the whole additive compact group. By §12.2(2), $`a=0`$ except with probability $`o(1)`$. Resampling this group therefore preserves $`f_i`$ with probability $`1-o(1)`$.

Given the reals and all valuations, the groups at position $`i`$ are independent. Resample them successively in at most three steps to obtain a fresh independent sample at that endpoint alone. The preceding single-end comparison has already integrated out the other endpoints outside the group, so these successive comparisons retain their marginals. Thus $`f_i`$ can be replaced with error probability $`o(1)`$ by a majority value $`g_i`$ depending only on the local real coordinate and valuations. Indeed, even given all valuations the single-end unit law depends only on local valuations.

## 12.4. Removing high valuations

For $`p>R`$, when the valuations of the other three endpoints are all one, the remaining valuation is conditionally uniform on zero and one. This conditioning event has probability $`1/(2p)`$, so the expected conditional variance of the valuation indicator is at least $`1/(8p)`$ while its variance is at most $`1/p`$. On a two-point space all centered functions are proportional, so the maximal correlation between this valuation and the other three is at most $`\sqrt{7/8}`$, also for the infinite product. Given the four reals, $`g_i`$ agrees with the negative sum of the other three terms except with probability $`o(1)`$. By §12.2(1) it therefore agrees up to error $`o(1)`$ with a majority depending only on $`t_i`$.

In the real hyperplane box subtract the center from $`s_i=c_i/t_i`$ and divide by the common radius. By §12.2(3), on a central box of fixed relative size each endpoint agrees with an affine function of $`s_i`$ except on a relative $`o(1)`$ set. The smaller box has mass bounded below by a fixed positive fraction. Choose a box with sufficiently small error to have positive probability of all original restrictions, the zero sum and all affine identities simultaneously. The chosen atom numbers also specify positive conditional masses, so each affine identity holds with positive probability on the original $`D`$. This contradicts the restriction of one endpoint to the complement of $`E(f_i)`$ and proves Lemma 28. ∎

## 12.5. Choosing the diagonal net

Given a finite list of diagonal target observables, partition $`X`$ by the single-end tests, small $`L^1(\Sigma)`$ cells of conditional means and the required extra base sets. Keep finitely many cells covering all but small probability. In each positive-measure cell take one density point as the center for all four positions. The centers are compatible since $`\sum c_i=0`$. By [§2.2](02-density.md), for a common sufficiently large $`P`$ and sufficiently fine low-prime and real boxes the density of the cell at every endpoint can be made arbitrarily close to one. Take the uniform real zero-sum slice. Each marginal has bounded density relative to the corresponding real interval by solving for the last term and using positive relative volume near the center. The low-prime uniform zero-sum perturbations give the correct conditional Haar marginals. The tail law of §12.1 is close in total variation to the original single-end law. Thus all four endpoints hit the cell simultaneously with probability arbitrarily near one. Mix with the original cell masses and renormalize after discarding the remainder to approximate all required diagonal targets. Haar marginals of the phase plane prevent amplification of the $`L^1`$ cell errors.

For this fixed nondiagonal compatible law the additional rational equality has probability zero by the real hyperplane density, and the event in (12.1) has probability zero by Lemma 28. Include the four $`f_i`$ and the corresponding bad-set indicators as endpoint coordinates, using the discrete topology for indicators. Fitting approximates their joint law weakly by testing all bounded single-end rectangles against the desired conditional product. More explicitly, truncate the finitely many marginals to high-probability compact sets, fitting their indicators simultaneously, and approximate continuous functions on these compact sets by sums of products. Both bad equality conditions are closed. The closed-set upper bound therefore makes their probabilities simultaneously arbitrarily small in a finite experiment.

Finally apply the common column averaging of [Lemma 11](04-tables.md). Include in advance the pullbacks $`f_i\circ U_s`$ and original bad-set indicators for each required fixed common dilation, recording admissibility separately. At the original endpoint the complement of $`E(f_i)`$ meets each equality $`u/t+v`$ in a null set. This persists under admissible precomposition because time changes to $`s t`$ and arrows preserve measure. Lemma 28 still applies. The second rational equality itself is invariant under common dilation. Taking the net over finite lists proves Proposition 27. ∎

---

[Previous · 11](11-composition.md) · [Contents](README.md) · [Next · 13](13-probes.md)
