# 1. Common denominators and stationary selections

## 1.1. The problem and the proposed theorem

For a positive integer $`N`$, call $`A\subseteq[1,N]\cap\mathbb N`$ **admissible** if it contains no pairwise distinct denominators satisfying

```math
                  \frac1{a_0}=\sum_{i=1}^{k}\frac1{a_i},\qquad k\ge2.       \tag{1.1}
```

Write $`f(N)`$ for the maximum cardinality. We call $`k`$ the tail length and $`k+1`$ the number of positions. Auxiliary equations may allow repetitions. Admissibility for the original problem always refers to the distinct version of (1.1).

Let $`S_Z`$ consist of the positive integers with all prime factors at most $`Z`$, including 1. Put

```math
 d_Z=\prod_{p\le Z}(1-1/p),\qquad
 g_Z(t)=\max\{|A|:A\subseteq S_Z\cap[1,t],\ A\text{ admissible}\},\qquad
 c_Z=d_Z\int_1^\infty g_Z(t)\,\frac{dt}{t^2},\qquad C_*=\inf_{Z\ge2}c_Z .
```

We may take $`Z`$ integral. The **main theorem** proposed here is

```math
             \lim_{N\to\infty}\frac{f(N)}N=C_*=C_{\rm det}.        \tag{1.2}
```

Here $`C_{\rm det}`$ is the capacity of measurable selections defined in §1.4. Moreover, given a positive rational $`\epsilon`$, an algorithm returns an integer $`N_0`$ and a rational interval of length less than $`\epsilon`$ containing $`C_*`$ and every $`f(N)/N`$ for $`N\ge N_0`$. We make no efficiency claim.

[Problem 301](https://www.erdosproblems.com/301) goes back to [Erdős and Graham, 1980, printed p. 37](https://mathweb.ucsd.edu/~ronspubs/80_11_number_theory.pdf#page=33). [OpenAI Codex and Cinna Davis, *Sharp divisor bounds for extremal sets closed under common division*, 43c68bf, §§1–3](https://github.com/1337isnot1337/solved-conjectures/blob/43c68bf241d34a130975e3b04fb53048053a3d6a/results/erdos-301-density/proof.md) proved $`\limsup f(N)/N=C_*`$ and a logarithmic average result. This chapter uses their column decomposition. Our aim is a lower bound for every sufficiently large integer.

## 1.2. Rational dilations and conditional probabilities

Set

```math
 X=(0,1]\times\widehat{\mathbb Z},\qquad
 \mu=dt\,\prod_p dz_p,\quad
 \widehat{\mathbb Z}=\prod_p\mathbb Z_p,\qquad G=\mathbb Q_{>0}^{\times}.
```

Each $`dz_p`$ is additive Haar probability. Discard the null set where some $`z_p=0`$ or $`t`$ is rational. For $`s\in G`$ define $`T_s x=sx`$ whenever both $`x=(t,z)`$ and $`sx=(st,sz)`$ belong to $`X`$. This partial bijection preserves measure since the real Jacobian is $`s`$ and the finite Jacobians have product $`1/s`$. These maps compose along paths, act freely and have domains specified by the endpoints. We call such a dilation an **arrow**.

A **stationary system** $`Y/X`$ consists of standard Borel fibers $`Y_x`$ with measurable conditional laws $`\nu_x`$ and isomorphisms $`U_s`$ along arrows carrying $`\nu_x`$ to $`\nu_{sx}`$ and composing along admissible paths. The total law is $`d\mu(x)d\nu_x(y)`$. Countability of the rationals lets us discard all exceptional null sets for the identities in use and their translates simultaneously. Factor maps respect conditional laws and arrows. Taking conditional products over a common factor gives the **relative product**. A system is **ergodic** if every event invariant along all arrows has probability zero or one.

Write $`v=(v_p(z_p))_p`$ and put

```math
 d=(t,(p^{-v_p}z_p)_p)\in H=\mathbb R_{>0}\times\prod_p\mathbb Z_p^\times,\qquad
 \Delta(s)=\big(s,(p^{-v_p(s)}s)_p\big).
```

The $`v_p`$ are independent with $`\Pr(v_p=j)=(1-1/p)p^{-j}`$. The units are independently uniform and independent of $`v,t`$. Extending real time to the positive half-line gives arrows

```math
        (v,d)\longmapsto(v+\mathbf v(s),\Delta(s)d)
```

requiring only nonnegative valuations at both ends. Every original system extends to this base. At each point take the first multiplier in a fixed enumeration returning it to $`X`$. Use the fiber at the return point and transport along the arrow joining the two return points. Returns exist since almost surely $`v_p>0`$ infinitely often. Changing representatives gives isomorphic extensions. On the full time axis use the multiplicative Haar **measure class** on $`H`$, choosing any equivalent probability for expectations.

Replacing the geometric laws by $`{\rm Pois}(1/p)`$ gives an equivalent measure. The local total variation distances are $`O(p^{-2})`$, so independent maximal couplings disagree at only finitely many places almost surely, and every state of each finite prefix has positive probability under both laws. More generally, a base of intensity $`\lambda`$ has independent laws $`{\rm Pois}(\lambda_p/p)`$ with fixed bounds $`0<b\le\lambda_p\le B<\infty`$. Arrows preserve null sets and transport conditional laws as before. We do not assume invariance of total probability here.

## 1.3. Ergodicity and finite column averages

**Lemma 1.** Every base of positive intensity as above is ergodic. In $`Y/X`$ over the original probability base, average at each point over all admissible rational dilations supported on primes $`\le Z`$ with equal weights. These operators converge strongly in $`L^2`$ to projection onto the invariant subspace, hence onto constants when $`Y/X`$ is ergodic.

**Proof.** For ergodicity we follow the prime pairing construction of [Lagarias and Neshveyev, *Ergodicity of the action of $`K^*`$ on $`\mathbb A_K`$*, §§2–3](https://arxiv.org/pdf/1211.3256#page=4). Fix $`h\in H`$ with real coordinate $`>1`$. Arbitrarily far out there are disjoint prime pairs $`p,q`$ with $`\Delta(q/p)`$ in any prescribed neighborhood of $`h`$ and $`\sum 1/p=\infty`$. Indeed, choose a finite modulus $`M`$ and a small relative width. Near $`L^n,h_\infty L^n`$ take primes congruent respectively to $`1,h_f\bmod M`$, choosing $`L`$ so all windows are disjoint. The [prime number theorem for a fixed modulus](https://kskedlaya.org/ant/chap-primes-in-ap.html) supplies $`\gg L^n/n`$ pairs per level with a constant depending on the neighborhood.

Take successive finite groups escaping to infinity with neighborhoods shrinking to $`h`$ and group sums $`D=\sum1/p\to\infty`$. Within a group choose a pair with probability $`1/(Dp)`$, sample valuations conditioned on $`v_p=1,v_q=0`$, then interchange these values. Both endpoint marginals have densities tending to 1 in $`L^2`$ relative to the original valuation law. Indeed the two conditioning events have probabilities $`\asymp1/p`$. Each density is an indicator divided by its probability. Disjoint pairs use independent variables, giving mixed density variance $`O(D^{-1})`$ with constants depending only on $`h_\infty,b,B`$. Independently sample $`d`$ from normalized Haar measure on any compact time band. The terminal coordinate is $`\Delta(q/p)d`$.

A bounded invariant function $`F`$ agrees at the endpoints. Approximate it on a slightly larger compact band in $`L^1`$ by uniformly bounded functions reading a finite valuation prefix and continuous in $`d`$. The density estimates and Haar invariance make the errors arbitrarily small under both samplings. Eventually the approximant sees identical prefixes and we can replace $`\Delta(q/p)`$ uniformly by $`h`$. Thus $`F(v,d)=F(v,hd)`$ almost everywhere. Such $`h`$ and their inverses generate $`H`$, so Fubini removes dependence on $`d`$. Arrows can change any one valuation to any other value, making the function tail measurable and hence constant. For the original band extend invariant functions as in §1.2.

Return to the measure-preserving base. Write $`a_Z(x)=\prod_{p\le Z}p^{v_p}`$ and $`B_Z=\{a_Z=1\}`$. Each $`x`$ has a unique representation $`a x_0`$ with $`x_0\in B_Z`$ and $`a\in S_Z,\ a t_0\le1`$. Each column is finite, its positions obtained by measure-preserving maps on the corresponding subsets of $`B_Z`$. The same holds above it in $`Y`$. Column averaging thus projects orthogonally onto the functions invariant under these dilations. The ranges decrease to the invariant subspace for all arrows. The reverse martingale theorem gives the result. ∎

**Two consequences.** First, almost every point of a positive-measure set on the original band has infinitely many orbit returns to that set. Column lengths tend to infinity almost everywhere since $`a_Z(x)\to\infty`$, and column averages of the indicator converge almost everywhere on the set to a strictly positive value. On the extended axis rescale any bounded time band to apply this conclusion.

Second, we can use ergodic decomposition for conditional measures. Disintegrate the standard probability space over the invariant $`\sigma`$-field, choosing countably many generators modulo null sets simultaneously invariant along all arrows. Multiply the measure-preserving identities by cylinder functions of these generators and disintegrate. Testing on a countable generating family gives measure preservation for almost every component. For indicators in a countable generating algebra, column averages converge almost everywhere under the original measure to their invariant conditional means, hence to constants almost everywhere on almost every component. The same column projections apply there, so density gives ergodicity. For indicators from the base these constants equal the original integrals by the first part of the lemma. The components thus still project to $`\mu`$. The same argument preserves the marginal of any given ergodic factor.

## 1.4. Extremal events and rational upper certificates

Call an event $`E`$ in $`Y`$ **admissible** if for every (1.1) the roots $`y`$ at which all $`U_{a_i}y`$ are defined and belong to $`E`$ form a null set. The same holds for distinct positive rational multipliers satisfying the analogous equation. Write them as $`s a_i`$ with positive integers $`a_i`$ of joint gcd 1. If all endpoints are defined, $`s x`$ has real coordinate at most 1 and is integral at every finite place by the gcd condition. We may thus reroot at $`s x`$. Denote by $`C_{\rm det}`$ the supremum of admissible event masses in $`X`$ itself.

**Proposition 2.** The maximum mass of an admissible event in a stationary system is $`C_*`$, attained in some ergodic system $`W_0/X`$. For integers $`Z\ge2,L\ge1`$ write

```math
 \delta_a=g_Z(a)-g_Z(a-1),\quad b=|S_Z\cap[1,L]|,\quad
 B(Z,L)=1-d_Z\sum_{a\in S_Z,\ a\le L}\frac{1-\delta_a}{a}.
```

Then

```math
 C_{\rm det}\le C_*=\inf_{Z,L} B(Z,L),\qquad
 f(N)/N\le B(Z,L)+2^{\pi(Z)} b/N .                                  \tag{1.3}
```

**Proof.** Read a whole column from one root above $`B_Z`$. The selection is almost surely admissible by countability of the templates. Measure preservation at each position bounds the integrated size by

```math
  \int_{B_Z} g_Z(1/t_0)\,d\mu(x_0)
   =c_Z=d_Z\sum_{a\in S_Z}\delta_a/a .
```

Here the $`\delta_a`$ are integers in $`[0,1]`$ and the last identity follows by interchanging nonnegative sums. Under within-column constraints alone the bound is attained by choosing the lexicographically first optimum for each column length. Increasing $`Z`$ only merges columns, so $`c_Z`$ decreases. Now $`d_Z\sum_{a\in S_Z}1/a=1`$ gives the formula involving $`B`$.

Decompose $`[1,N]`$ similarly with heads $`b_0`$ divisible by no prime $`\le Z`$. Among positions $`a\le\min(L,N/b_0)`$ at least the corresponding sum $`\sum(1-\delta_a)`$ must be absent. For each $`a\le L`$ inclusion-exclusion counts eligible heads $`b_0\le N/a`$ with error at most $`2^{\pi(Z)}`$ from $`d_ZN/a`$. Summation gives (1.3).

Let $`E_Z`$ be an optimum subject only to within-column constraints. At each $`x`$ record $`\omega_s=1_{E_Z}(sx)`$ in $`\{0,1\}^G`$, assigning zero to undefined coordinates. Rerooting at $`r x`$ gives $`(\omega_{sr})_s`$, including the undefined coordinates. By separability of $`L^1(\mu)`$, diagonalize as $`Z\to\infty`$ so every finite cylinder indicator viewed as a function of $`x`$ has a weak-star limit in $`L^\infty`$. Positivity, normalization and consistency hold pointwise almost everywhere and define a conditional probability kernel. Testing against arbitrary bounded base functions passes the rerooting identity to the limit. For each fixed integer template all defined points eventually lie in one column, so simultaneous selection still has probability zero. The event $`\omega_1=1`$ is thus admissible with mass $`C_*`$. Decompose by Lemma 1. Almost every ergodic component retains admissibility and the same bound. Since the average attains it, almost every component attains it. ∎

It remains to prove $`\liminf_{N\to\infty}f(N)/N\ge C_*`$ and $`C_{\rm det}\ge C_*`$. The construction of $`W_0`$ uses neither existence of the ordinary limit of $`f(N)/N`$ nor samples from a sequence realizing the limsup.

---

[Contents](README.md) · [Next · 2](02-density.md)
