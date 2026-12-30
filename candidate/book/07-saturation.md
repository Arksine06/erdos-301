# 7. From abelian matching to general systems

We return to Proposition R of [Chapter 5](05-reduction.md) and [Theorem 15](06-arrays.md). We project a function in just one slot, allowing persistent matches among the remaining factors.

## 7.1. A sufficient criterion for affine layers

Fix a diagonal net and a set $`I`$ of $`k=3`$ or $`4`$ positions. Throughout this chapter we assume $`P_{k-1}`$ for every weakly mixing extension **over every ergodic base**. No net limit will be interchanged with integration over an ergodic decomposition. We seek the following condition from label matching.

**Condition $`C_k`$.** Given a weakly mixing affine Haar layer $`G/B`$ with countable abelian labels over any ergodic base $`B/X`$, there exist an enlarged base $`B'`$ and a new layer $`G'/B'`$ satisfying the following.

1. $`B'`$ is ergodic, $`G'/B'`$ is weakly mixing, $`G'`$ covers $`G`$ and $`G\mid B'=G\mid B`$.
2. There are $`B'\subset Q\subset A\subset G'`$ with $`Q/B'`$ one affine reciprocal Haar layer and $`A=D(G'/Q)`$. For three slots require $`Q=B'`$.
3. Given the single-axis environment of $`G'/B'`$ and all $`A_j,\ j\in I`$, the $`G'_j`$ are conditionally independent with laws $`G'\mid A_j`$.

The environment includes the full joint kernel of endpoints given the actual $`B'`$ root. We require a conditional product only for $`G'/A`$, with no independence assumption on the $`A_j`$. For three slots weak mixing implies $`A=B'`$ and often the original system suffices. The new $`G'`$ need not itself be an affine Haar layer.

**Theorem 16.** Assume $`C_k`$ and $`P_{k-1}`$ as above.

* For $`k=3`$ every weakly mixing $`W/B`$ over an ergodic base satisfies (4.2) on these three slots.
* For $`k=4`$ the same systems satisfy (5.2) for bounded tests with $`\mathcal O(f_i;W/B)`$.

Write $`\mathcal O_4=\mathcal O`$ and let $`\mathcal O_3(f;W/B)`$ mean simply $`\mathbb E(f\mid B)=0`$. Fix $`i\in I`$. Denote by $`N_i(f;W/B)`$ the assertion (5.2) restricted to $`I`$ with function $`f`$ in slot $`i`$ and arbitrary bounded tests elsewhere.

## 7.2. Base extension and cancellation

Our objects are weakly mixing $`W/B`$ over ergodic bases. An **allowed extension** $`W_1/B_1`$ covers both levels, remains such an object and satisfies $`W\mid B_1=W\mid B`$. Compositions and countable inverse limits are allowed. Indeed martingale convergence preserves old conditional laws and projection to each stage verifies ergodicity of the limiting base. Each stage's upper system joined to the limiting base is a weakly mixing pullback, and these pullbacks increasingly generate the limit. The left side of (5.2) for old tests is unchanged since at each genuine table the old upper system given the new base root retains the original law. The condition $`\mathcal O_k`$ persists since further independent base extension still preserves the old conditional law.

For any stationary joining of two weakly mixing layers over the same ergodic base, adjoin the maximal distal factor of the joining to the base and take a typical ergodic component. This gives a common allowed extension. By [Lemmas 5 and 6](03-systems.md) the two individual conditional laws persist and the remainder is weakly mixing over the new base. To retain a specified nonzero integral fix a bounded witness first and select the component accordingly. This works also for $`L^2`$ tests in (6.2) by integrability under the retained ergodic marginal.

**Lemma 17.** Suppose $`G'/B'`$ is such an object with $`Q,A`$ satisfying parts 2 and 3 of $`C_k`$. If $`h\in L^\infty(G')`$ and $`\mathbb E(h\mid A)=0`$, then

* every allowed extension $`W_1/B_1`$ satisfies $`N_i(h;W_1/B_1)`$,
* $`\mathcal O_k(h;G'/B')`$ holds.

**Proof of the first assertion.** Join $`B_1`$ to $`G',Q,A`$. By [§4.4(2)](04-tables.md) the old joint kernel of $`G'`$ is unchanged at each table given the new base. Thus the conditional product in part 3 persists in the new environment. Indeed the old kernel is the projected new kernel, passed to the limit as a probability coordinate. Disintegrate it further given all $`A_j`$. The extension $`G'/A`$ remains a weakly mixing pullback, $`A/Q`$ stays distal and $`h`$ remains centered over the new $`A`$. Suppress the join notation below.

Put $`D_1=D(W_1/G')`$, which is ergodic. Apply $`P_{k-1}`$ to $`W_1/D_1`$ to replace the other $`k-1`$ fixed bounded tests simultaneously by their means over $`D_1`$. Given a $`D_1`$ root the value $`h(a_i w_1)`$ is known, multiplying the deviation by at most a fixed bound. Apply Jensen when conditioning back to $`B_1`$.

Take the single-axis environment of $`D_1/B_1`$. Given this environment, all $`A_j`$ and the other $`G'_j\ (j\ne i)`$, the coordinate $`G'_i`$ in slot $`i`$ is a weakly mixing pullback of $`G'/A`$. The remaining $`D_{1,j}`$ jointly form a distal extension over this common base by pulling back each distal generating family over $`G'_j`$ as in Lemma 6. By the same lemma the product of $`h`$ with the other $`D_1`$ tests has zero conditional mean over this base, hence also over the environment. The environment records the entire $`D_1`$ joint kernel, so the square limit is the integral of the squared modulus of this conditional mean.

**Proof of the second assertion.** For three slots centering suffices. For four slots take any joining of [§5.1](05-reduction.md), with independent base $`H`$ and extra reciprocal layer $`Q_1`$. First restrict to $`G',H,Q_1`$ and adjoin the maximal distal factor $`H^*`$ of this joining over $`H`$ to the base. The individual laws of $`G'`$ and $`Q_1`$ given $`H^*`$ are unchanged. As above a typical ergodic component gives an allowed extension of $`G'/B'`$. Write $`\theta`$ for the $`Q_1`$ coordinate, fix a nonzero frequency $`\xi`$ and in each slot $`j\ne i`$ test $`\chi_{(c_j/c_i)\xi}(\theta)`$. Since $`\sum_j c_j/a_j=0`$ for genuine tables, the product of these characters equals $`\overline{\chi_\xi(\theta_i)}`$ in slot $`i`$ times a modulus-one factor reading only the table and the $`H^*`$ root. Applying the first assertion within this component, the squared integrand of (5.2) is

```math
                \left|\mathbb E(h\,\overline{\chi_\xi(\theta)}
                                      \mid H^*)(b^*_i)\right|^2 .
```

By single-slot marginal convergence this conditional expectation vanishes in the component. The zero frequency follows by preservation of the conditional law. Take all countably many frequencies simultaneously and only then integrate these conditional identities over components, obtaining $`\mathbb E(h\mid H,Q_1)=0`$ without interchanging component integrals and net limits.

This holds for every bounded $`h`$ orthogonal to $`A`$. Multiplying the centered part of any bounded function by bounded $`A`$ multipliers gives $`G'\mid(A,H,Q_1)=G'\mid A`$. Since $`G'/A`$ is weakly mixing, adjoining any distal layer over $`Q_1`$ preserves the conditional law, giving $`\mathcal O_4`$. ∎

## 7.3. Saturating a linear space

For each object $`W/B`$ define

```math
 \mathcal U(W/B)=\overline{\{h\in L^\infty(W):
        \mathcal O_k(h;W/B),\
        N_i(h;W_1/B_1)\ \text{for every allowed extension}\}}^{\,L^2(W)} .
```

The set inside the closure is linear by the triangle inequality for the square norm. Its closure is a closed linear space, monotone under allowed pullbacks. Each element still satisfies $`\mathcal O_k`$ since conditional expectation in each fixed joining is continuous on the original $`L^2`$.

If the theorem fails some bounded $`f`$ satisfies $`\mathcal O_k`$ and has a positive limit in (5.2) with fixed bounded tests elsewhere. For three slots split the tests into conditional means and centered parts. A nonvanishing deviation in (4.2) gives at least one term with a centered factor and positive square limit. Choose its slot as $`i`$. Smaller deviations are covered by $`P_2`$.

Saturate the projection of $`f`$ onto $`\mathcal U`$ among allowed extensions. As in [Lemma 14](05-reduction.md), now for just one test, at step $`n`$ take an extension with norm within $`1/n`$ of the attainable supremum and take the countable inverse limit $`W_*/B_*`$. Put

```math
                     g=f-P_{\mathcal U(W_*/B_*)}f .
```

Then $`g`$ remains orthogonal to the new $`\mathcal U`$ in every further allowed extension and satisfies $`\mathcal O_k`$.

The positive limit persists in $`W_*/B_*`$. In its **original single-axis environment** we may replace $`f`$ by $`g`$ and retain (6.1). Indeed the bounded defining functions of $`\mathcal U`$ have zero conditional moment, and multiplication by the other bounded tests followed by projection to the environment defines a bounded linear operator from the slot's original $`L^2`$ to the environment $`L^2`$. Hence the projection term also has zero conditional moment. We have yet to enlarge the array, so no preservation of vanishing conditional means under finer conditioning is needed.

By [Theorem 15](06-arrays.md) obtain an ergodic $`H\supset B_*`$ and a weakly mixing affine Haar layer $`G/H`$ in a joining with $`W_*\mid H=W_*\mid B_*`$ and $`\mathbb E(g\mid G)\ne0`$. By $`C_k`$ obtain $`B'`$ and $`G',Q,A`$. In the original joining first adjoin $`B'`$ conditionally independently given $`H`$, then add the rest of $`G'`$ according to its conditional law given $`(G,B')`$. This works since $`G\mid B'=G\mid H`$. We get

```math
          W_*\mid B'=W_*\mid B_*,\qquad
          \mathbb E(g\mid G')\ne0,\qquad \mathbb E(g\mid A)=0.
```

The last identity is $`\mathcal O_k`$. Choose a bounded $`h`$ in $`G'`$ orthogonal to $`A`$ and correlated with $`g`$, by bounded approximation and subtraction of the conditional mean.

Adjoin the maximal distal factor of the full joining over $`B'`$ as the new base and take a typical ergodic component retaining this nonzero integral. Each marginal $`W_*\vee B'`$ and $`G'`$ is weakly mixing over $`B'`$, so the original $`W_*,G'`$ retain their individual conditional laws given the new base. The result is an allowed extension of both $`W_*/B_*`$ and $`G'/B'`$. By Lemma 17 and monotonicity of both conditions, $`h`$ belongs to its $`\mathcal U`$. This contradicts the orthogonality of $`g`$ in all allowed extensions. ∎

First obtain $`C_3`$ on a net with the two-slot property, giving $`P_3`$ over ergodic bases. Retain or repeat the finite tests to obtain $`C_4`$ and $`P_3`$ on the same net. Theorem 16 then gives the cancellation required by Proposition R. We need no universal $`P_4`$ for weakly mixing layers. For example rational label transport $`L_s\xi=s\xi`$ always admits the genuine match $`\ell_i=c_i`$.

---

[Previous · 6](06-arrays.md) · [Contents](README.md) · [Next · 8](08-fields.md)
