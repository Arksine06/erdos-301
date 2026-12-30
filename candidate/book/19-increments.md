# 19. A common set of prime coefficients from mixed differences

Continue from [§18.4](18-moving.md). All small errors and limits below are uniform in the upper endpoint of the block.

**Lemma 42.** Let $`v_p`$ be independent with laws $`{\rm Pois}(1/p)`$. Suppose an ordinary additive cocycle $`\alpha(v,w)`$ on pairs of valuation vectors differing at finitely many primes takes values in $`C=\mathbb T,\mathbb R`$ or a countable discrete abelian group and satisfies (18.3). Then there are $`h_p\in C`$ and measurable $`P`$ such that

```math
          \alpha(v,w)=P(w)-P(v)+\sum_p (w_p-v_p)h_p.                \tag{19.1}
```

The identity concerns finite changes only, so the sum is finite. We use exact agreement for discrete coefficients and vanishing errors for real and circle coefficients.

## 19.1. Fixing the environment outside a block

Use a bounded translation-invariant distance, namely the discrete distance, real absolute difference truncated at one or chordal distance of unit phases. Convergence to zero in probability is equivalent to vanishing expected distance. First strengthen (18.3) to uniform small error for every finite $`L`$ disjoint from sufficiently distant $`R`$. Given a tolerance, choose a fixed initial range $`D`$ beyond which (18.3) gives this tolerance. For every $`L_0\subset D`$ approximate $`\alpha(v,v^{L_0})`$ in probability by a cylinder function. Take $`R`$ beyond all these cylinders and use the same resampling of $`L_0`$ before and after. The mixed difference is small. For general $`L`$ resample inside $`D`$ first, then outside. The two mixed differences sum to the full difference and the second starts with the original distribution.

Let $`I`$ be the primes numbered $`n+1,\ldots,m`$, where $`m>n`$. Take independent block samples $`x,x'`$ and write $`e`$ for the outside. Replacing the outside independently changes

```math
                        \alpha((e,x),(e,x'))
```

by an amount tending uniformly to zero in probability. First resample a finite outside set, then for fixed $`I`$ exhaust the outside by cylinder approximation with the same error bound. Fix a good environment $`e_0`$ and a reference block point. Let $`f_I(x)`$ be the increment from that reference to $`x`$ there. We can arrange simultaneously that

* $`\alpha((e,x),(e,x'))-(f_I(x')-f_I(x))\to0`$ in probability,
* assigning each coordinate independently and fairly to $`S,\bar S`$, and writing $`x_S,x_{\bar S}`$ for the samples obtained by replacing the respective coordinates of $`x`$ by those of $`x'`$, we have in probability

```math
               f_I(x)+f_I(x')-f_I(x_S)-f_I(x_{\bar S})\to0           \tag{19.2}
```

Indeed the two expected truncated distances sum to $`o(1)`$ averaged over $`e_0`$, the second directly by (18.3). For a typical outside environment the cocycle law holds for all block points since they are positive atoms. Condition both samples on every block count being at most one at cost $`O(\sum_{p\in I}p^{-2})=o(1)`$. The resulting independent binary coordinates have $`r_p=\Pr(x_p=1)=1/(p+1)`$.

## 19.2. From a rectangle test to a product

For discrete coefficients one can apply the direct sum test for finite product inputs and arbitrary abelian groups in [Bogdanov and Prakriya, *Direct Sum and Partitionability Testing over General Groups*, ICALP 2021, Theorem 1](https://drops.dagstuhl.de/storage/00lipics/lipics-vol198-icalp2021/LIPIcs.ICALP.2021.33/LIPIcs.ICALP.2021.33.pdf#page=3). To include real errors we give a common character argument with all necessary finite-dimensional estimates. We use the product test of [Harrow and Montanaro](https://arxiv.org/abs/1001.0017) and the Schmidt decomposition method of [Soleimanifar and Wright, Definitions 5–6 and Theorem 8](https://arxiv.org/pdf/2201.01824#page=6).

For a complex function $`f`$ of modulus one on the binary product define

```math
         1-\delta=\mathbb E f(x)f(x')\overline{f(x_S)f(x_{\bar S})}.
```

Use the actual $`L^2`$ space at each coordinate. This value is the squared norm of the simultaneous projection of $`f\otimes f`$ onto the swap-symmetric subspaces at every corresponding coordinate pair. Expanding the product of $`(1+\operatorname{Swap})/2`$ gives precisely the independent fair swaps. Separate the first coordinate in the Schmidt decomposition

```math
                       f=\sum_i\sqrt{p_i}\,u_i\otimes v_i
```

with $`a_1=p_1`$ maximal. Projection at the first coordinate alone loses $`(1-\sum_i p_i^2)/2\ge(1-a_1)/2`$. In the passing part the component with first factor $`u_1\otimes u_1`$ is orthogonal to the other first-coordinate components. The remaining projections leave this coordinate untouched, giving further loss at least $`a_1^2\delta(v_1)`$. Repeat on $`v_1`$ with successive largest weights $`a_j`$. Since $`2(1-a)\ge1-a^2`$,

```math
                           4\delta\ge1-\prod_j a_j^2 .
```

The product unit vector along this path has squared absolute inner product $`\prod_j a_j`$ with $`f`$. Adjusting a constant phase gives mean square error $`O(\delta)`$. Normalize each factor pointwise to unit modulus, assigning arbitrary phases at zeros. This increases distance by at most a factor two. Thus

```math
                \mathbb E\left|f(x)-c\prod_{p\in I}g_p^{x_p}\right|^2
                               \ll\delta,\qquad |c|=|g_p|=1 .        \tag{19.3}
```

with constant independent of the number of coordinates and binary weights.

## 19.3. Choosing coefficients simultaneously

For circle values take $`f=\exp(2\pi i f_I)`$. By (19.2) and (19.3) choose $`g_p=e^{2\pi i h_{p,I}}`$ so the difference of $`f_I`$ on two independent samples differs from $`\sum h_{p,I}(x'_p-x_p)`$ by a term tending to zero in probability. Taking the ratio removes the constant phase.

For discrete $`C`$ take $`K=\widehat C,\ f_t(x)=t(f_I(x))`$, writing characters as unit complex numbers and the parameter group additively. For real $`C`$ take $`t\in[0,2],\ f_t(x)=\exp(itf_I(x))`$. In both cases (19.2) gives $`\delta=o(1)`$ uniformly in the parameters used, by high-probability exact equality in the discrete case. Thus (19.3) gives products $`c(t)\prod_p g_p(t)^{x_p}`$ with mean square error $`\epsilon_n\to0`$. Allow a slightly larger error and enumerate finite tuples of rational angles for measurability.

For $`s,t\in K`$ or $`s,t\in[0,1]`$ compare the products for $`s,t,s+t`$. The third divided by the product of the first two has mean square distance $`O(\epsilon_n)`$ from one. The squared modulus of its expectation is

```math
                \prod_{p\in I}\left(1-r_p(1-r_p)
                       |g_p(s+t)-g_p(s)g_p(t)|^2\right).
```

This is at least $`1-O(\epsilon_n)`$. Take logarithms, use $`1-r_p\ge1/2`$ and integrate over $`s,t`$ to get

```math
          \sum_{p\in I} r_p\delta_p\ll\epsilon_n,\qquad
          \delta_p=\iint |g_p(s+t)-g_p(s)g_p(t)|^2\,ds\,dt.         \tag{19.4}
```

For a term $`g=g_p`$ on a compact group, normalized Haar integration and Fourier expansion give

```math
      1-\delta_p/2=\Re\mathbb E g(s)g(t)\overline{g(s+t)}
                   =\sum_{\ell\in\widehat K}|\widehat g(\ell)|^2
                                                          \Re\widehat g(\ell).
```

By Parseval there is a character $`h_{p,I}\in\widehat K=C`$ for which $`g_p`$ differs from $`t\mapsto t(h_{p,I})`$ in mean square by $`O(\delta_p)`$. For large errors choose arbitrarily.

For real parameters choose $`r\in[1/2,1]`$ such that the squared integral of $`g(t+r)-g(t)g(r)`$ over $`0\le t\le1`$ is at most $`2\delta_p`$. Take $`e^{iar}=g(r)`$ and define $`u(t)=g(t)e^{-iat}`$ on the circle of length $`r`$ using $`[0,r)`$. Its multiplicativity error has mean square $`O(\delta_p)`$. Without wrapping use the original error. With wrapping add the fixed $`r`$ translation error at $`s+t-r`$, whose density is bounded by $`1/r`$. Applying the preceding Fourier calculation to $`u`$ yields $`h_{p,I}=a+2\pi j/r`$ satisfying

```math
                 \int_0^{1/2}|g_p(t)-e^{it h_{p,I}}|^2\,dt\ll\delta_p .
```

Take the product ratio of two samples to cancel the constant phase. In this ratio replacing $`g_p(t)`$ by its character $`g_p'(t)`$ costs in total mean square at most $`2\sum_p r_p(1-r_p)|g_p(t)-g_p'(t)|^2`$ by the same product formula for the squared modulus of the expectation. Integration using (19.4) gives $`o(1)`$. Put $`y=f_I(x')-f_I(x)-\sum_{p\in I}h_{p,I}(x'_p-x_p)`$. The integrated squared distances of the corresponding character values from one in the two cases are respectively

```math
                    2\,1_{\{y\ne0\}},\qquad
                    1-2\sin(y/2)/y .
```

Define the latter by zero at zero. It is bounded below by a positive constant on $`|y|\ge\eta>0`$. The expectations vanish, proving approximation of differences in probability by a single set of block coefficients.

## 19.4. Coefficients that may escape to infinity

Remove the binary restriction. By §19.1 the full-block resampling cocycle differs from the linear increment by a term tending to zero in probability in all three cases. The same holds for any prescribed $`S\subset I`$. Insert an independent third full-block sample with the same outside and subtract using the cocycle identity. More precisely, for the fixed threshold $`b`$ below there are $`\eta_n\to0`$ such that for all $`m>n`$ and $`S\subset I`$,

```math
    \Pr\left(\left\|\alpha(v,v^S)-
                \sum_{p\in S}(v_p^S-v_p)h_{p,I}\right\|>b\right)
                                                   \le\eta_n .        \tag{19.5}
```

Here $`\|\cdot\|`$ means discrete distance, real absolute value or circle chordal distance, with $`b=0,1,1/4`$ respectively. Use threshold $`b/2`$ for the two full-block errors. No uniformity for adaptively chosen subsets is required.

Fix sufficiently large $`n`$. Pass to a subsequence as $`m\to\infty`$ so every prime coefficient converges in the group or its one-point compactification. Write $`D`$ for the escaping primes, empty for circle or finite groups. For finite $`S\subset D`$ take two sufficiently distant block ends, first fixing one and then taking the second so each corresponding coefficient is more than $`2b`$ from the first. If the combined counts before and after resampling in $`S`$ total exactly one, one of the two estimates (19.5) must fail. Thus

```math
             2l e^{-2l}\le2\eta_n,\quad l=\sum_{p\in S}1/p.
```

First no subset can have $`1/2\le l\le1`$. For every $`l\le1`$ the bound gives $`l\le e^2\eta_n`$. Since the summands are small, $`\sum_{p\in D}1/p=O(\eta_n)`$. Put zero on $`D`$ and use limiting coefficients $`h_p`$ elsewhere. For each fixed finite $`S`$ discard nonzero counts before or after in $`D\cap S`$ at cost $`O(\eta_n)`$. By openness of exceeding the threshold and Fatou, (19.5) holds for $`h_p`$ with right side $`O(\eta_n)`$.

## 19.5. From uniform small error to an exact coboundary

Assign arbitrary $`h_p`$ at the first $`n`$ primes and subtract the linear increment from $`\alpha`$ to get a cocycle $`c`$. On $`L^2(d\nu(v)\,dy)`$ take

```math
            Q_m F(v,y)=\mathbb E_{v^I\mid v} F(v^I,y+c(v,v^I)),
                   \qquad I=(n,m],
```

where $`\nu`$ is the valuation law and $`dy`$ Haar measure on $`C`$. The cocycle identity and independent resampling give idempotence. Swapping the two samples and translating $`y`$ gives self-adjointness. The range consists of functions invariant under block changes with translation by $`c`$, since a common resampling target works after changing the starting point within the block, and conversely averaging fixes such functions. The ranges decrease, so the orthogonal projections converge strongly to the projection onto their intersection.

For real coefficients take $`F=1_{[-2,2]}(y)`$. Then $`\langle Q_mF,F\rangle\ge3(1-O(\eta_n))`$, so the strong limit is nonzero. Normalize its squared modulus on each fiber and take the left median to get $`P(v)`$ translated by $`c`$, first on fibers of finite nonzero norm. This event is invariant under tail changes.

For discrete coefficients use $`F=1_{\{0\}}(y)`$. The integral over $`v`$ of $`Q_mF(v,0)`$ is at least $`1-O(\eta_n)>1/2`$, also in the limit. The limit is nonnegative with fiberwise sum at most one by an almost everywhere converging subsequence and Fatou. Thus on a positive-measure set there is a unique largest atom of mass above one half. This property is invariant under tail changes. Take its location as $`P`$.

For circle coefficients use $`F=e(y)`$, $`e(y)=e^{2\pi i y}`$. The chordal bound in (19.5) gives a positive lower bound for the real part of the inner product. The limit has form $`e(y)g(v)`$. Where $`g`$ is nonzero, an invariant event under tail changes, take $`e(P)=\bar g/|g|`$.

In all cases some fixed positive-probability slice of the first $`n`$ coordinates has positive-measure domain of definition, hence conull domain there by the tail zero-one law. Each choice satisfies $`P(w)-P(v)=c(v,w)`$ within the slice. Replace the initial segment by this slice to obtain $`v_*`$ and put $`P(v)=P(v_*)+c(v_*,v)`$. Composition gives (19.1), proving Lemma 42. ∎

For [Proposition 40](18-moving.md) apply (19.1) to the cocycle obtained in §18.5 and set $`\xi(s)=\sum_p v_p(s)h_p`$. In particular the original line $`P`$ of [Lemma 39](17-freezing.md) is equivalent over the original base to a line given by a completely multiplicative unit phase, by treating its transport in a unit frame as a circle cocycle.

---

[Previous · 18](18-moving.md) · [Contents](README.md) · [Next · 20](20-characters.md)
