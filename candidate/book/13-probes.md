# 13. Two circle tests for real cocycle equalities

Only the rational four-slot case needs this chapter. We distinguish the role of the full real parameter family from that of one nonzero parameter. We use the additional projections of [Proposition S](05-reduction.md), without requiring joint independence tests for arbitrary collections of phases.

## 13.1. A transfer hypothesis

Let $`D/X`$ be ergodic and distal, and let $`b`$ be an ordinary real additive cocycle,

```math
                    b(hs,d)=b(h,sd)+b(s,d).
```

Write $`S=\widehat{\mathbb Q}`$, $`\iota_\infty(u)(q)=qu\bmod1`$ and use $`\partial F(s,d)=F(sd)-F(d)/s`$ for the twisted coboundary. For twisted cocycles in $`S`$ we temporarily assume the following splitting property modulo compact cocycles. The definition of the class and the proof come later.

**Real parameter part of Hypothesis M.** Let $`\lambda\mapsto C_\lambda`$ be a continuous additive map from the reals into the twisted cocycles, with convergence in probability on the domain of each of the countably many arrows. If each $`C_\lambda`$ has zero class modulo compact cocycles, then

```math
                  C_\lambda=\partial F_\lambda+G_\lambda,
```

where $`F:\mathbb R\to L^0(D,S)`$ is continuous and additive and each arrow value of $`G_\lambda`$ almost surely belongs to a compact group at the finite places with zero real part. This group meets $`\iota_\infty(\mathbb R)`$ only at zero. It may depend on $`\lambda`$ and the base point. This weak conclusion suffices.

We need a pointwise fact. If $`u\mapsto A_u\in L^0(P,\mathbb T)`$ is measurable and additive on a standard probability space $`P`$, there exists a real function $`h`$ such that for each $`u`$, $`A_u=u h\bmod1`$ almost everywhere. Take a jointly measurable version, obtained for instance by successive approximation with summable errors from a countable dense family in $`L^0`$. By Fubini, for almost every $`p\in P`$ additivity holds for almost every pair $`u,v`$. Any such circle-valued function $`a`$ on the real line agrees almost everywhere with a continuous character. Indeed, the $`u`$ for which $`a(x+u)-a(x)`$ is constant for almost every $`x`$ form a conull subgroup and hence the whole group. These constants define a homomorphism, continuous by integrating the exponential of the difference over a bounded interval and using translation continuity in local $`L^1`$. The original addition law identifies the constants with $`a(u)`$ almost everywhere. Recover the frequency measurably as the limit of $`n`$ times the principal value of this character at $`1/n`$. Taking differences of two good parameters then gives equality in $`L^0`$ for every fixed $`u`$.

For values in $`S`$ apply the fact at every $`q\in\mathbb Q`$. The real frequencies $`h_q`$ are additive in $`q`$ by testing a countable dense set of $`u`$. Hence $`A_u=\iota_\infty(u h_1)`$. Full-domain additivity was used only in the external real parameter. The positive rational arrows in the base may still have partial domains.

## 13.2. Two nontrivial parameters

**Lemma 29.** Suppose $`b`$ cannot be written as $`P(sd)-P(d)`$ for measurable $`P:D\to\mathbb R`$. Then the following parameters exist and need not coincide.

* There is a real $`\lambda\ne0`$ such that $`n\lambda b\bmod1`$ is not an ordinary circle coboundary for any $`n\in\mathbb Z\setminus\{0\}`$.
* Under the real parameter part of M, there is a real $`\lambda\ne0`$ for which the following twisted cocycle has nonzero class modulo compact cocycles,

```math
                  \beta_\lambda(s,d)=
                 \iota_\infty\big(\lambda b(s,d)/(s t)\big).           \tag{13.1}
```

**Proof.** Let $`\Lambda`$ consist of those $`u`$ for which $`u b\bmod1`$ is an ordinary circle coboundary. On the Polish group of measurable circle-valued functions modulo constants, taking differences along arrows is Borel and injective by ergodicity. The Borel injection theorem makes $`\Lambda`$ a Borel subgroup and the solution class measurable in $`u`$. A proper subgroup of this kind has measure zero because the difference of a positive-measure set contains a neighborhood of zero. Avoid all $`n^{-1}\Lambda`$ for nonzero integers $`n`$.

If $`\Lambda=\mathbb R`$, the solution classes are additive. Taking solution differences on two independent copies of $`D`$ removes the constant ambiguity, giving a measurable additive map $`\mathbb R\to L^0(D\times D,\mathbb T)`$, hence $`u H(d,d')\bmod1`$. On independent triples the first two differences sum to the third. Testing countably many dense $`u`$ gives the same identity for real $`H`$. Fixing a typical reference point gives $`H(d,d')=P(d)-P(d')`$. The solution class is therefore that of $`uP`$. Taking arrow differences again at a countable dense set of $`u`$ gives $`b(s,d)=P(sd)-P(d)`$, a contradiction.

For the second assertion, under two successive arrows the first contribution to (13.1) is divided by the second dilation, exactly the twisted cocycle rule. If every parameter gave zero class, M and §13.1 would yield $`F_\lambda=\iota_\infty(\lambda h)`$. Then $`G_\lambda`$ also lies in the pure real subgroup and must vanish. Setting $`\lambda=1`$ gives $`b(s,d)=st h(sd)-t h(d)`$, again a contradiction. ∎

## 13.3. From projection targets to equalities

**Proposition 30.** Assume Proposition S and the real parameter part of M. The following tests may be added simultaneously to the nets of [Proposition 27](12-real.md). Each $`g_i`$ is a fixed measurable real function, $`d\sim D\mid x,\ d_i=a_i d`$, and probability includes the finite experiment. The inner limit uses a cofinal ultrafilter on the net.

1. If $`b`$ is not an ordinary real coboundary, then

```math
 \lim_{\epsilon\downarrow0}\lim_{\rm net}
    \Pr\left(\left|\sum_i c_i b(a_i,d)/t_i-\sum_i g_i(d_i)\right|
                                                     <\epsilon\right)=0 .       \tag{13.2}
```

2. If four ordinary additive cocycles $`b_i`$ on the same $`D`$ sum to zero on each arrow and at least one is not an ordinary real coboundary, then

```math
 \lim_{\epsilon\downarrow0}\lim_{\rm net}
   \Pr\left(\left|\sum_i b_i(a_i,d)-\sum_i g_i(d_i)\right|
                                                     <\epsilon\right)=0 .       \tag{13.3}
```

Only the resulting vanishing probabilities of exact equality are needed.

**Proof.** For (13.2) use the second parameter of Lemma 29. Adjoin to $`D`$ a conditionally Haar coordinate transported by $`\psi\mapsto\psi/s+\beta_\lambda(s,d)`$. On a genuine table the four endpoint observables satisfy

```math
       \sum_i\big(\psi_i(c_i)-\lambda g_i(d_i)\big)
       =\lambda\left(\sum_i c_i b(a_i,d)/t_i-\sum_i g_i(d_i)\right)
                                                      \pmod1 .
```

The root contribution cancels by $`\sum_i c_i/a_i=0`$. By S(2) the left side is circle Haar in the diagonal target, since given the four $`D`$ endpoints the phases are independent Haar. Products of single-end circle observables suffice for joint weak convergence. The closed-arc upper bound gives an inner limit at most $`2|\lambda|\epsilon`$.

For (13.3) choose the first parameter of Lemma 29 for a noncoboundary $`b_j`$. Adjoin four circle coordinates with $`\sum_i\theta_i=0`$ over $`D`$, translated by $`(\lambda b_i)_i`$. Use conditional Haar on this plane and then take a typical ergodic component. The system is distal and $`\theta_j`$ is still conditionally Haar given $`D`$ in this component. Indeed, the original projection to $`D,\theta_j`$ is ergodic. A nonzero-frequency coefficient of an invariant function has constant modulus and if nonvanishing its phase gives an excluded circle coboundary. By S(1), read coordinate $`i`$ at endpoint $`i`$ and subtract $`\lambda g_i(d_i)`$. The sum is circle Haar in the target. On a genuine table it equals the real difference in (13.3) multiplied by $`\lambda`$ modulo one, since the root coordinates sum to zero. The same closed-arc bound concludes the proof.

Only the projection targets of the added systems are used. For the column averaging of [Lemma 11](04-tables.md) prelist the admissible pullbacks of the single-end circle observables. Other simultaneous errors may be included whenever these projections can be added to the finite list. The conclusion concerns the nets chosen with these requirements. ∎

---

[Previous · 12](12-real.md) · [Contents](README.md) · [Next · 14](14-lift.md)
