# 21. Homogeneous phases and their sparse part

We begin the proof of [Proposition H](05-reduction.md) and develop the structure needed for the affine reciprocal factor over the original base.

## 21.1. Phase coordinates

Write $`S=\widehat{\mathbb Q}`$ additively. Let $`\mathbb A_f`$ be the additive group of finite adeles, consisting of $`(w_p)_p,\ w_p\in\mathbb Q_p`$ with all but finitely many components in $`\mathbb Z_p`$. Put $`\mathbb A=\mathbb R\times\mathbb A_f`$. We use a **plus sign** at the finite places,
```math
       [r,w](q)=q r+\sum_p\{q w_p\}_p\bmod1,\qquad q\in\mathbb Q.   \tag{21.1}
```
where $`\{y\}_p\in\mathbb Z[1/p]\cap[0,1)`$ is the finite sum of negative powers in the $`p`$-adic expansion. Only finitely many summands are nonzero. The kernel is $`\{(-a,(a)_p):a\in\mathbb Q\}`$, using $`\sum_p\{a\}_p=a\bmod1`$. Indeed, every phase has a unique standard representative
```math
                     (r,w)\in[0,1)\times\widehat{\mathbb Z}.
```
Take $`r`$ from $`\psi(1)`$. Multiplying a real lift of $`\psi(1/n)`$ by $`n`$ and subtracting $`r`$ modulo $`n`$ determines $`w\bmod n`$. The residues are compatible and substitution recovers the phase. For an arbitrary representative, first subtract a kernel element to make every finite component integral, then adjust the real part by an integer. This proves the assertion about the kernel. In standard coordinates Haar probability is the independent product of the uniform real law and integral Haar measure at each finite place, since every nontrivial character has mean zero under this product.

Call a set $`E`$ of primes *sparse* if $`\sum_{p\in E}1/p<\infty`$. Define
```math
             \mathcal S=\{[r,w]:(r,w)\in\mathbb A,\
                       \{p:w_p\notin p\mathbb Z_p\}\text{ is sparse}\}.
```
Here $`r,w`$ need not be standard. The pair is unique since any nonzero rational is a unit at almost all places. This is a Borel subgroup closed under rational dilations, with measurable coordinate maps. In standard coordinates one tests whether there exists $`a\in\mathbb Q`$ such that $`w_p\equiv a\bmod p`$ outside a sparse set. If so, the sparse representative is $`(r+a,w-a)`$. Haar probability gives $`\mathcal S`$ zero mass. For fixed $`a`$ the probability of a match at each sufficiently large prime is $`1/p`$, so the reciprocal sum over matching primes has finite expectation. We call $`\mathcal S`$ the *sparse group*.

## 21.2. The homogeneous kernel theorem

On $`X`$ take uniform time, independent Haar units and independent geometric valuations
```math
    \Pr(v_p=j)=(1-\alpha_p)\alpha_p^j,\qquad
    \alpha_p=\lambda_p/p<1,\quad 0<b\le\lambda_p\le B<\infty .
```
Denote the product probability by $`\mu_\lambda`$. The positive-intensity Poisson version is equivalent to this law, adjusting finitely many initial geometric parameters if needed. The statements below concern conditional kernels and allow this change of measure. By [Lemma 1](01-base.md) the base is ergodic. The arrows need only preserve the measure class.

**Theorem 43 (K).** Let $`x\mapsto\nu_x`$ be a measurable probability kernel on $`S`$ satisfying $`\nu_{s x}=(\psi\mapsto\psi/s)_*\nu_x`$ along legal rational dilations. For some constant $`0\le c\le1`$,
```math
                          \nu_x|_{S\setminus\mathcal S}=c\,m_S
                          \quad\text{almost everywhere},                    \tag{21.2}
```
where $`m_S`$ is Haar probability.

The sparse group and its complement are invariant. The conditional probability of an invariant event given the base is invariant and hence constant. Restricting to such an event of positive mass and normalizing preserves the base marginal $`\mu_\lambda`$ and the covariance of the kernel. Thus it suffices to prove that any kernel giving $`\mathcal S`$ zero mass is Haar. We integrate against $`d\Lambda=d\mu_\lambda(x)d\nu_x(\psi)`$ and use standard phase representatives $`(r,w)`$ unless otherwise specified.

**Lemma 44.** For a kernel giving the sparse group zero mass and any fixed $`a\in\mathbb Q`$,
```math
             \Lambda\{w_q\equiv a\bmod q\}\longrightarrow0
                             \qquad(q\to\infty\text{ through primes}).          \tag{21.3}
```

**Proof.** Otherwise, along a subsequence take simultaneous weak-star limits $`h_a`$ in $`L^\infty(\Lambda)`$ of the match indicators for all rational labels $`a`$. Each finite collection of labels gives distinct residues at all sufficiently large primes, so $`h_a\ge0,\ \sum_a h_a\le1`$. Under transport by fixed $`s`$ the standard representative satisfies
```math
                w'=w/s+k_s,\qquad k_s=r/s-r'\in\mathbb Q,
```
The denominator of $`k_s`$ divides the reduced numerator of $`s`$, so only finitely many values occur. Partition by this value. Since the arrows preserve null sets, change of variables still gives $`L^1`$ tests, so the weights $`h_a`$ are transported by $`a\mapsto a/s+k_s`$.

On the invariant event of positive measure where the sum is positive, take the arithmetic mean $`a_*`$ of the labels of maximal weight. The maximum is attained and there are only finitely many ties, so $`a_*`$ is a measurable rational number transported by the same affine rule. Thus the vector with components
```math
                         B_p'=z_p(w_p-a_*)
```
is invariant. Under the normalized restriction this vector is independent of the base because the conditional mass of every invariant event is constant. Given the vector, if the reciprocal sum over primes with $`B_p'\notin p\mathbb Z_p`$ diverges, independence and $`\lambda_p\ge b`$ imply that almost surely infinitely many such $`p`$ satisfy $`p\mid z_p`$. This makes $`w_p-a_*`$ nonintegral at infinitely many places, a contradiction. Thus this exceptional set is sparse. Also $`\mathbb E\sum_{p\mid z_p}1/p\le B\sum_p p^{-2}`$, so the primes dividing the base form a sparse set almost surely. Outside the two sets $`w_p\equiv a_*\bmod p`$, giving $`\psi\in\mathcal S`$, again a contradiction. ∎

## 21.3. Two remaining estimates

Suppose (21.2) fails on the nonsparse part. Multiplication by a fixed nonzero rational frequency makes the conditional mean of the first character nonzero on a set of positive measure, since the rationals are countable and characters determine probability measures. This dilation preserves the sparse group and its complement. Choose a finite step function $`F(x)`$ on time intervals and residues modulo a fixed $`M_0`$, with $`|F|\le1`$, supported on $`t\ge\tau>0`$, such that $`f(x,\psi)=\Re(F(x)e(r))`$ has positive integral. Here $`e(u)=\exp(2\pi i u)`$. Choose $`0<\gamma<1`$ so that the invariant event where the conditional expectation of $`f`$ given the invariant algebra exceeds $`\gamma`$ has positive measure. Restrict the joint law to this event and denote the normalized law again by $`\Lambda`$. For every bounded nonnegative invariant $`W`$,
```math
                         \int W f\,d\Lambda\ge\gamma\int W\,d\Lambda . \tag{21.4}
```
This avoids any further ergodic decomposition of $`\Lambda`$.

For a rational $`a`$ let $`{\rm ht}(a)`$ be the maximum of the absolute reduced numerator and the positive denominator. Put
```math
 \begin{aligned}
 h_q(w)&=\min\{{\rm ht}(a):a\in\mathbb Q,\ w_q\equiv a\bmod q\},\\
 n_Z(x)&=\prod_{p\le Z}p^{v_p},\qquad R_Z=n_Z(x)/t,\\
 \mathcal L_1&=[Z^{.30},Z^{.32}],\qquad\mathcal L_2=[Z^{.35},Z^{.37}],\\
 J_Z(x)&=1_{\{Z^{.60}\le R_Z\le Z^{.90}\}}
             \prod_{j=1,2}\sum_{\ell\in\mathcal L_j,\ \ell\ \mathrm{prime}}
                                                    1_{\{\ell\mid n_Z\}} .
 \end{aligned}
```
On $`J_Z>0`$ we have $`n_Z\le Z^{.90}`$, whence $`J_Z\le9`$. The next chapter shows that the nonzero moment forces, along some sequence $`Z\to\infty`$ with one prime $`q\ge Z^4`$ chosen at each stage,
```math
           \limsup\int J_Z\,1_{\{h_q(w)\le Z^{.005}\}}\,d\Lambda>0,     \tag{21.5}
```
Chapter 23 shows that (21.3) and (21.4) preclude (21.5). The first estimate needs a variable height bound. The second permits the use of Lemma 44 at fixed height.

---

[20](20-characters.md) ← [Contents](README.md) → [22](22-labels.md)
