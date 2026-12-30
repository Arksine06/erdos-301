# Two independent freezings and completely additive coefficients

This supplement proves the implication used in [§30.2](../book/30-original.md). Two independent frozen vectors yield a test on the *ordinary* cocycle of the valuation tail relation. The argument includes a simultaneous estimate for all output primes where the valuation is exactly one. This estimate is needed to keep a single admissible product of balls for every arrow.

## 1. Statement and quantifiers

At a full positive-time point $`x=(u,d)`$ use $`d=(t,(d_p)_p)\in H=\mathbb R_{>0}\times\prod_p\mathbb Z_p^\times`$ and $`z_p=p^{u_p}d_p`$. Write

```math
 j_x(y)=\big(y_\infty/t,(y_p/z_p)_p\big)\pmod{\mathbb Q}
                  \quad\in S=\mathbb A/\mathbb Q=\widehat{\mathbb Q}
```

whenever the divided vector belongs to the adeles. We use the rational diagonal, so frequency $`q`$ reads the real term minus the fractional parts at finite places after multiplication by $`q`$. For the plus convention of [Chapter 21](../book/21-homogeneous.md), negate all finite coefficients together. This leaves the balls unchanged.

Call a set of primes *sparse* if the sum of their reciprocals is finite. A ball product $`K(k)=\prod_p p^{k_p}\mathbb Z_p`$ has zero real component. Its profile is admissible if $`k_p\in\mathbb Z\cup\{+\infty\}`$, $`k_p\ge0`$ outside a finite set and $`k_p\ge1`$ outside a sparse set. Take $`p^{+\infty}\mathbb Z_p=\{0\}`$. Call a vector field $`V(u,d)`$ legal if $`(p^{-u_p}V_p)_p\in\mathbb A_f`$ almost surely. Write $`G=\mathbb Q_{>0}^{\times}`$.

For independent $`v_p\sim{\rm Pois}(1/p)`$, let $`A(v,w)`$ be a measurable ordinary additive cocycle on finite changes, with real and finite-place coordinates. Require for every fixed admissible finite change

```math
               (p^{-w_p}A_p(v,w))_p\in\mathbb A_f\quad\text{a.s.}       \tag{1}
```

and take the cocycle identities simultaneously on admissible changes. The Poisson and geometric product laws are equivalent, with tail total variation tending to zero. We work directly with Poisson counts. Split $`v=I+u`$ into independent Poisson products with means $`a/p,(1-a)/p`$, $`0<a<1`$. Let $`J`$ be an independent copy of $`I`$ and give $`d`$ an independent probability equivalent to Haar. Write

```math
 A^I(u,w)=A(I+u,I+w),\quad w=u+\mathbf v(s),\quad x'=(w,\Delta(s)d).
```

Assume that on a positive-probability set of $`(I,J)`$, for **every** $`y\in\mathbb A`$,

```math
       [\,j_{x'}(y(A^I(u,w)-A^J(u,w)))\,]=0 .                        \tag{2}
```

Multiplication is coordinatewise. Brackets mean the twisted cocycle class modulo compact cocycles on the active base, as in [Chapter 24](../book/24-compact.md). Section 9 below deduces (2) from failure of a four-slot fitting step.

**Proposition.** Under these hypotheses,

```math
 A(v,w)=a_0(s)+V(w)-V(v)+G_0(v,w),\qquad w=v+\mathbf v(s),           \tag{3}
```

where $`a_0:G\to\mathbb A`$ is a homomorphism from the multiplicative group to the additive adeles. For every input prime $`q`$, $`a_0(q)_p\in p\mathbb Z_p`$ outside a sparse set of output primes $`p`$. The potential $`V`$ is legal and depends only on $`v`$. The error $`G_0`$ belongs to one fixed admissible ball product over all arrows.

The directions admitting (3) form a rational subspace. Indeed finite sums use the minimum of the profiles, and multiplication by a nonzero rational changes depths at only finitely many primes. We only need the implication from (2) to (3).

## 2. A transfer on the same active base

Fix a typical $`J`$ such that (2) holds for a positive-measure set of $`I`$. By (1) the map $`C(y)`$ represented inside the brackets in (2) is continuous additive for convergence in probability along each arrow. In fact division at the active endpoint has exponents $`w_p`$ no larger than the original endpoint exponents $`I_p+w_p`$ or $`J_p+w_p`$. Apply [Proposition 52(2)](../book/26-splitting.md) on the positive-intensity active base with the profile measured relative to $`x`$.

Explicitly, choose a section $`\sigma`$ of the adele quotient with $`\delta\sigma=i(\gamma)`$ for rational diagonal embedding $`i`$. Write $`C(i(1))=\partial F_0+G_0'`$ separately and $`C(\sigma h)=\partial A_h'+B_h`$ on the section, with compact remainders. Then $`\delta A'-\gamma F_0`$ is a 2-cocycle valued in $`\partial^{-1}Z_c`$. By the active version of (24.3) and [Lemma 51](../book/25-cochains.md) it equals $`\delta J_1`$ there. At $`\sigma h+i(q)`$ the pair

```math
 (A'_h-J_1(h)+qF_0,\ B_h+\partial J_1(h)+qG_0')
```

gives an almost everywhere additive splitting. Correct to continuous versions and take differences of two good parameters to recover the identity at every parameter. This splitting uses vanishing in degree two. The earlier construction of an additive lift in §30.1 also uses degree three.

By [Lemma 53](../book/26-splitting.md) the potential has form $`j_x(yF_I(x))`$ with $`F_I`$ legal. For the compact error, multiply back at the active endpoint. Each finite coordinate gives a continuous additive map into $`L^0(\mathbb Q_p)`$. The real line has connected image and contributes zero. An input at $`l\ne p`$ multiplied by $`l^n`$ tends to zero while the $`p`$-adic absolute value of its image is unchanged, so it contributes zero as well. At $`p`$ rational linearity and density give multiplication by a fixed random coefficient. The input with finite coordinates one and real coordinate zero gives one common admissible profile. Compare on a countable dense set of $`y`$ and use uniqueness of continuous adelic characters to get the coordinate identity

```math
 A^I(u,w)-A^J(u,w)
   =F_I(w,\Delta(s)d)-F_I(u,d)+G_I(s,u,d),\qquad
                   G_I\in K(k^I).                                  \tag{4}
```

Comparing phases only at $`y=1`$ would leave an ambiguity from the rational diagonal.

The solution graph of (4) is Borel in spaces of measurable functions with convergence in probability. Only countably many arrows and primes occur and admissibility of the profile is Borel. Choose solutions measurably on the completed parameter space directly from this graph. Truncate the depths from above at one and shrink the positive-measure set so that $`k^I\ge\ell`$ for one fixed lower bound $`\ell`$ zero except for finitely many negative integers. There are countably many choices. This lower bound need not itself be admissible.

Saturation of the smaller set by finite changes is conull by the tail zero-one law. For each $`I'`$ there choose by enumeration the first $`I`$ in the set differing only finitely, preferring $`I'`$ itself. Extend by

```math
 F_{I'}(u,d)=F_I(u,d)+A(I+u,I'+u),\qquad k^{I'}=k^I
```

The extra term is legal relative to $`u`$ by (1) and $`I'\ge0`$. Countably many fixed finite changes preserve null sets. Thus (4) holds for almost every $`I`$ with the same $`J,\ell`$.

## 3. Changing the frozen counts

For $`I,I'`$ differing finitely set

```math
        Z(u,d)=F_{I'}(u,d)-F_I(u,d)-A(I+u,I'+u).
```

By subtracting (4) and using the ordinary cocycle identity, $`Z(x')-Z(x)\in K(\min(k^I,k^{I'}))`$ on active arrows. Ergodicity of the active base makes the real coordinate and each finite coordinate modulo the corresponding ball constant. This holds for almost every $`I`$ and all its admissible finite changes simultaneously, since the changes are countable and nonsingular.

Resample $`I`$ on a finite set $`L`$ to obtain $`I'`$ and independently resample $`u`$ on a disjoint finite set $`R`$ to obtain $`u'`$. Compare $`Z(u,d)`$ and $`Z(u',d)`$ with **the same external coordinate** $`d`$. Both inputs have the active reference law. Constancy modulo the balls has already been proved, so this comparison does not require an arrow fixing $`d`$. Put $`v=I+u,\ v^L=I'+u,\ v^R=I+u',\ v^{LR}=I'+u'`$. We have

```math
 \begin{split}
 D&=A(v^L,v^{LR})-A(v,v^R)=A(v^R,v^{LR})-A(v,v^L)\\
  &\equiv F_{I'}(u',d)-F_I(u',d)-F_{I'}(u,d)+F_I(u,d)
          \pmod{K(\min(k^I,k^{I'}))}.                              \tag{5}
 \end{split}
```

Uniformly over disjoint finite $`L,R\subset(N,\infty)`$, as $`N\to\infty`$ we obtain the following three conclusions.

1. $`D_\infty\to0`$ in probability. Approximate by finite cylinders, since all four inputs have the original marginals and share the initial coordinates and external variable.
2. $`\Pr\{D_f\notin K(\ell)\}\to0`$. Read $`F_I`$ in the countable discrete group $`C=\bigoplus_p\mathbb Q_p/p^{\ell_p}\mathbb Z_p`$. Legality gives values in the direct sum and the same cylinder approximation applies.
3. The probability that **any** $`p>N,\ p\notin L\cup R,\ v_p=1`$ has $`D_p\notin p\mathbb Z_p`$ tends to zero. First require the witness to have $`u_p=1`$. Each of the four legal potentials almost surely has only finitely many outputs not divisible by $`p`$ where its active count equals one. Given $`I`$, the sparse set where $`k^I_p<1`$ almost surely meets the independent active support only finitely often by summability of $`1/p`$ there. The same holds for $`I'`$. Apply (5) and the common marginal laws to obtain the restricted conclusion uniformly. For the unrestricted event choose the first witness from the four **total count vectors** alone. The witness is outside the resampled sets, so given these totals its unique point belongs to the active color with probability $`1-a`$. The unrestricted probability costs at most $`1/(1-a)`$ times the restricted probability. A witness chosen from the color-dependent profiles would not justify this step.

## 4. Full resampling and the residual test

All three conclusions persist when resampling the entire counts independently on each of $`L,R`$. Fix the outside environment and the two totals on $`R`$. Regard $`A(v,v^R)`$ as a function of the totals on $`L`$. At the real place encode a value by the corresponding translate of the unit interval indicator. For the second assertion use the orthonormal basis indexed by $`C`$. For the third read only coordinates modulo $`p\mathbb Z_p`$ at $`p>N,\ p\notin L\cup R,\ v_p=1`$, fixed by the outside environment. Condition (1) gives a direct-sum value, again encoded by an orthonormal basis. Squared distances are $`2\min(1,|\Delta|)`$ and twice the indicator of inequality, respectively.

Resampling only the frozen color on $`L`$ retains each point with probability $`1-a`$. By [Lemma 41](../book/18-moving.md) full independent resampling increases expected squared distances by at most $`1/a`$. Use the second expression for $`D`$ in (5), now fixing both totals on $`L`$ and applying the same argument to $`A(v,v^L)`$ as a function of totals on $`R`$. The cost is $`1/(1-a)`$. At neither step condition on the retained color of the block being varied.

Apply [Lemma 42](../book/19-increments.md) to the real coordinate and to $`C`$. For the latter choose finite-support representatives of the potential at each value and of the homomorphism at each input prime, extending the latter by integer linearity. The potentials are legal and the lifted columns have finite support. The remaining finite-place cocycle $`\widetilde B_p`$ takes values in $`p^{\ell_p}\mathbb Z_p`$. On rows $`\ell_p=0`$ reduce it modulo $`p`$ to $`B_p`$ and set the finitely many exceptional rows to zero.

For each fixed finite change $`v\to w`$, almost surely only finitely many $`p`$ with $`v_p=1`$ have $`B_p(v,w)\ne0`$. Indeed outside the change set $`w_p=v_p`$ and (1) gives this property, which survives subtraction of finite-support vectors. Also, writing $`v^L,v^R,v^{LR}`$ now for **full** resampling, define

```math
 \eta_N=\sup_{L,R}\Pr\{\exists p>N,\ p\notin L\cup R,\ v_p=1:
       B_p(v^L,v^{LR})\ne B_p(v,v^R)\},
```

where the supremum is over disjoint finite $`L,R\subset(N,\infty)`$. Then $`\eta_N\to0`$. The homomorphism has zero mixed difference, and each of the four finite-support potential values has probability tending to zero of any nonzero coordinate beyond $`N`$. The preceding estimates control the entire union of active output rows. We now prove the required simultaneous decomposition of this residual cocycle directly for the Poisson law.

## 5. A simultaneous retention bound

Let $`V`$ be a countable independent product and obtain $`W`$ by independently retaining each coordinate with probability $`\rho\in(0,1)`$ and resampling it independently otherwise. Write $`L_i`$ for retention indicators. For a finite set of marked coordinates, coordinate $`i`$ is active when $`V_i=x_i^*`$ for one specified atom of positive probability. Its countable-valued label $`g_i(V)`$ may depend on the entire sample. Given activation, choose $`h_i`$ such that each individual alternative label has conditional probability at most one half. A mode works, as does a vector of componentwise modes, since a distinct vector disagrees with a mode in at least one component. Put

```math
 \begin{aligned}
 \alpha&=\Pr\{\exists i:\ V_i=x_i^*,\ g_i(V)\ne h_i\},\\
 \varepsilon&=\Pr\{\exists i:\ L_i=1,\ V_i=x_i^*,\ g_i(V)\ne g_i(W)\}.
 \end{aligned}
```

Then $`\alpha\le C_\rho\varepsilon`$ with a constant independent of the number of coordinates, atom sizes and label ranges. We may take $`C_{1/2}=2580`$. Independent shared parameters may be conditioned on first.

**Proof.** Suppose $`\alpha>0`$. Replicate the whole experiment independently $`m`$ times, now indexing both copies and coordinates by $`i`$. Let $`A=A(V), B=A(W)`$ count active deviations from the chosen labels, and $`R_V,R_W`$ the numbers of these actually retained on the respective sides. Let $`J`$ count retained active coordinates deviating on both sides with identical labels. Use zero for zero-denominator fractions.

For $`j\ne h_i`$ set $`u_{ij}(V)=1_{\{V_i=x_i^*,\ g_i(V)=j\}}/\sqrt A`$. Their squared sum is at most one. Conditional on $`L_i=1,V_i=x_i^*`$, the coordinate is fixed on both sides and the remaining coordinates have the original noise product. Write $`f`$ for the restriction of $`u_{ij}`$ with this coordinate fixed. By the support bound $`(\mathbb Ef)^2\le\mathbb Ef^2/2`$. Conditional averaging on the remaining centered space has norm at most $`\rho`$, since nonconstant tensor summands have eigenvalues $`\rho^d,\ d\ge1`$, followed by cylinder approximation. Thus

```math
 \mathbb E[L_i u_{ij}(V)u_{ij}(W)]
 \le \rho\Pr(V_i=x_i^*)\frac{1+\rho}{2}\mathbb E f^2
 =\frac{\rho(1+\rho)}2\mathbb E u_{ij}(V)^2 .
```

Summing gives $`\mathbb E[J/\sqrt{AB}]\le\rho(1+\rho)/2`$. Including the retention indicator in the inner product removes accidental matches from fresh draws.

Outside an event of probability at most $`m\varepsilon`$, we have $`J=R_V=R_W`$, so $`J/\sqrt{AB}\ge\min(R_V/A,R_W/B)`$. Given $`V`$, $`R_V\sim{\rm Bin}(A,\rho)`$. The retention coins are also independent of $`W`$, since for every coin string $`W`$ has its original product law. The count $`Y`$ of copies with a deviation at the first endpoint is $`{\rm Bin}(m,\alpha)`$, with $`Y\le A`$ and $`Y=0`$ exactly when $`A=0`$. Hence

```math
 \Pr(A=0)\le(1+m\alpha)^{-1},\qquad
 \mathbb E[1_{\{A>0\}}/A]\le 2\mathbb E[1/(1+Y)]
 =\frac{2(1-(1-\alpha)^{m+1})}{(m+1)\alpha}.
```

On $`A>0`$, the conditional mean of $`R_V/A-\rho`$ is zero, so the expected negative part is half the expected absolute value. By conditional variance and Cauchy–Schwarz,

```math
 \mathbb E(\rho-R_V/A)_+\le\frac{\rho}{1+m\alpha}
       +\frac12\sqrt{\frac{2\rho(1-\rho)}{m\alpha}} .
```

The same holds on the other side. Use $`\min(x,y)\ge\rho-(\rho-x)_+-(\rho-y)_+`$, subtract the mismatch probability and compare with the upper bound on the inner product. This gives

```math
 m\varepsilon\ge\frac{\rho(1-\rho)}2-\frac{2\rho}{1+m\alpha}
            -\sqrt{\frac{2\rho(1-\rho)}{m\alpha}} .
```

Take $`m=\lceil M_\rho/\alpha\rceil`$ with $`M_\rho`$ sufficiently large. For $`\rho=1/2,\ M_\rho=128`$ the right side is at least $`1/8-1/129-1/16>1/20`$ and $`m\le129/\alpha`$. This gives the stated constant. ∎

For countably many marked coordinates apply the same bound on increasing finite subsets without changing the dependence of each label on the rest of the sample. The single-atom requirement matters. For example take $`n`$ independent coordinates with probabilities $`1-1/n,1/(2n),1/(2n)`$ at $`0,1,2`$. Declaring both nonzero values active and reading the coordinate itself gives no mismatch under retention. Yet the probability of some active deviation from a fixed conditional mode tends to $`1-e^{-1/2}`$. Here we always activate at $`v_p=1`$ alone.

## 6. Predicting active rows without the outside environment

Put $`\lambda_p=\Pr(v_p=1)=e^{-1/p}/p`$, $`z_p=\Pr(v_p=0)=e^{-1/p}`$ and $`d_N=\sum_{p>N}\Pr(v_p\ge2)`$. Thus $`\lambda_p\asymp1/p,\ z_p\ge1/2,\ d_N\to0`$. All finite coordinate patterns have positive mass, so take one saturated conull set for all finite changes and cocycle identities. Uniform bounds below concern predetermined finite sets. For independent random cuts first condition on the coins.

Fix disjoint finite $`D,P\subset(N,\infty)`$ and condition on $`u=v|_{D^c}`$. The output group is $`H_P=\prod_{p\in P}\mathbb F_p`$, setting inactive rows to zero. Let $`f_u(x)`$ be the increment from the all-zero input on $`D`$ to $`x=v_D`$ with this outside. Every increment within the block is the difference of these values, simultaneously for all block inputs for almost every $`u`$. Split $`D`$ by independent fair coins and swap the two parts of two independent inputs as in (19.2). A rectangle failure on any active row is an event of §4 with probability at most $`\eta_N`$. Condition on both inputs having counts at most one throughout. The average failure probability is at most $`\eta_N/(1-2d_N)`$ for large $`N`$, and the inputs remain independent binary products with success probabilities $`r_q=1/(q+1)`$.

The direct sum test of [Bogdanov and Prakriya, ICALP 2021, Theorem 1](https://drops.dagstuhl.de/storage/00lipics/lipics-vol198-icalp2021/LIPIcs.ICALP.2021.33/LIPIcs.ICALP.2021.33.pdf#page=3) gives an affine approximation. Here is a quantitative derivation for these inputs using [§§19.2–19.3](../book/19-increments.md). For fixed outside and conditional rectangle error $`\delta`$, each $`U_t=t(f_u)`$ for $`t\in\widehat H_P`$ has swap projection success at least $`1-2\delta`$. In the successive Schmidt decompositions the product of the squared maximal weights is at least $`1-8\delta`$. Adjusting a constant phase and normalizing the factors pointwise to modulus one gives

```math
 \mathbb E|U_t-c(t)\prod_{q\in D}g_q(t)^{x_q}|^2\le e=64\delta .
```

If $`9e>1/2`$ the eventual $`2048\delta`$ bound is trivial. Otherwise comparing the three products for $`s,t,s+t`$ gives a quotient of mean square distance at most $`9e`$ from one. Take the squared modulus of the expectation, then negative logarithms as in (19.4), to get

```math
  \sum_q r_q(1-r_q)|g_q(s+t)-g_q(s)g_q(t)|^2\le18e .
```

Let $`\gamma_q`$ be the unweighted mean square error of the $`q`$-th factor over $`s,t`$. The Fourier identity $`\sum_h|\widehat g_q(h)|^2\Re\widehat g_q(h)=1-\gamma_q/2`$ gives $`h_q\in H_P`$ with $`\mathbb E_t|g_q(t)-t(h_q)|^2\le\gamma_q`$. Divide the approximations for two independent inputs to remove $`c(t)`$. The original mean square error is at most $`4e`$. Replacing the factors by matching characters costs at most $`2\sum_q r_q(1-r_q)\gamma_q\le36e`$, using the product formula for the expected ratio. Total mean square error is at most $`(2+6)^2 e`$. Averaging over $`t`$ gives twice the probability that two independent values of $`f_u(x)-\sum h_qx_q`$ differ. Choosing the modal constant term gives error at most $`32e=2048\delta`$.

Choose optimal coefficients by finite enumeration, writing $`a_{pq}(u)`$ for their entries. For any prescribed $`J\subset D`$ resampling only $`J`$ preserves the two individual marginals. Therefore simultaneously on every active row of $`P`$,

```math
 B_p(v,v^J)=\sum_{q\in J}a_{pq}(u)(v_q^J-v_q)
```

except with probability at most $`\beta_N=4096\eta_N/(1-2d_N)+2d_N=o(1)`$.

Use the same two independent inputs on $`D`$ with two outside environments, initially resampling only a finite outside set $`R`$. Fix $`K<N`$. Change $`R\cap[1,K]`$ first, then the remaining coordinates of $`R`$. Test only active outputs in $`P\setminus R`$. The second step costs at most $`\eta_K`$. In the first, rewrite the difference by the cocycle law as a difference of two low-coordinate increments. Put

```math
 t_{K,N}=\max_{T\subset[1,K]}\Pr\{\exists p>N:\ v_p=1,\ B_p(v,v^T)\ne0\}.
```

The maximum is over prime subsets only. For fixed $`K`$ it tends to zero by the first residual property of §4, with no uniform bound over unbounded low exponents required. Thus the two increments differ on any unchanged active row with probability at most $`\omega_N=\inf_{K<N}(\eta_K+2t_{K,N})\to0`$. Now retain each outside coordinate with probability one half. Resample unretained coordinates up to a finite cutoff, conditioning on the coins. For fixed $`D,P`$ let the cutoff increase. By finite cylinder approximation, the completed and truncated outside environments give the same finite vector increments with probability tending to one, so the bound persists for actually retained active rows. We never evaluate the tail cocycle between environments differing infinitely.

Let $`T`$ consist of the $`q\in D`$ whose two inputs are $`(0,1)`$ or $`(1,0)`$, independently with probabilities $`2z_q\lambda_q`$. Given $`T`$ and the other input pairs, signs on $`T`$ are independent fair signs. If a retained active row has different coefficients on $`T`$ between environments, choose the first such $`(p,q)`$ before reading signs. Flipping that sign changes the difference of predictions by $`\pm2(a_{pq}(u)-a_{pq}(u'))\ne0`$ since $`p>2`$. Thus the probability of any such witness is at most $`2(\omega_N+2\beta_N)`$.

Given $`T`$ use each row's coefficient vector on $`T`$ as a label in §5. Since $`T`$ is independent of the outside, componentwise modes $`a^{D,P}_{pq}`$ conditional on $`v_p=1`$ may be chosen in advance independently of $`T`$. Integrating gives probability at most $`5160(\omega_N+2\beta_N)`$ of any active mismatch on $`T`$. For any prescribed $`J\subset D`$ use the same samples but resample only $`J`$. In the absence of higher counts the changed positions are exactly $`T\cap J`$. This gives simultaneous prediction by the deterministic matrix with error at most

```math
 \zeta_N=\beta_N+5160(\omega_N+2\beta_N)+2d_N=o(1).
```

No factor depending on the number of inputs or outputs occurs.

## 7. One matrix with sparse columns

For a finite $`W\subset(N,\infty)`$ write $`a^D`$ for the preceding matrix for a cut $`D,W\setminus D`$. For a second cut $`E`$ resample $`J=D\cap E`$ and test active rows in $`W\setminus(D\cup E)`$. The two predictions have combined error at most $`2\zeta_N`$. The single-sign flip gives probability at most $`4\zeta_N`$ of any such row with differing coefficients on $`T\cap J`$. Thin these columns independently with probabilities $`1/(2z_q)\le1`$. This gives the product law of $`v_q=1`$ independently of the output activations. Only the column set used to compare deterministic matrices has been changed.

For each ordered pair $`p\ne q`$ take the mode $`a^W_{pq}`$ of the coefficient for an independent fair cut $`E`$ conditional on $`p\notin E,q\in E`$. If a fixed cut $`D`$ has any doubly active cross pair with $`a^D\ne a^W`$, choose the first such pair from the sample, then draw $`E`$. With probability $`1/4`$ the same orientation occurs, and then with probability at least $`1/2`$ the coefficient differs from $`a^D`$, since any particular nonmodal value has probability at most one half. Thus a doubly active witness for $`a^D\ne a^W`$ has probability at most $`32\zeta_N`$. Apply this to the samples before and after resampling and include higher counts. The common matrix $`a^W`$ predicts with error at most $`\epsilon_N=65\zeta_N+2d_N`$.

For fixed $`N`$ exhaust the primes above $`N`$ by $`W`$ and take a subsequence eventually constant on every finite submatrix. For a fixed finite input set first test finite output sets and then exhaust monotonically. The resulting $`a^N`$ predicts all active rows outside the input set above $`N`$ with error at most $`\epsilon_N`$. For $`M>N`$, compare $`a^N,a^M`$ on any disjoint finite input and output sets above $`M`$. The same sign flip and thinning bound the probability of a doubly active differing pair by $`2(\epsilon_N+\epsilon_M)`$. In a finite square choose the first such pair before drawing an independent fair cut separating it in the prescribed orientation with probability $`1/4`$. Exhaustion yields

```math
 \Pr\{\exists p\ne q,\ p,q>M:\ v_p=v_q=1,\
              a^N_{pq}\ne a^M_{pq}\}\le8(\epsilon_N+\epsilon_M).
```

No higher-count cost is needed here since the input pairs outside $`T`$ may be fixed before the flip.

Choose $`N_j`$ making the consecutive bounds summable and write $`r_j`$ for their tail sum from $`j`$ onward. For $`\min(p,q)\in(N_i,N_{i+1}]`$ use $`a^{N_i}_{pq}`$, setting entries involving the initial finite range and all diagonal entries to zero. If a sample has no consecutive disagreement from $`j`$ onward, the assembled matrix agrees with $`a^{N_j}`$ on every doubly active pair above $`N_j`$. Indeed comparisons from $`j`$ to $`i`$ always have $`p,q>N_{l+1}`$ for $`j\le l<i`$. Use this for both endpoints and add the higher-count bound. The prediction error for any prescribed finite input set beyond $`N_j`$ is at most $`\epsilon_{N_j}+2r_j+2d_{N_j}`$.

Let $`Q`$ be the columns whose nonzero rows have divergent reciprocal sum. If $`Q`$ were not sparse, choose arbitrarily distant finite $`D\subset Q`$ with $`\sum_{q\in D}2z_q\lambda_q\ge1`$. Then $`T\ne\varnothing`$ with probability at least $`1-e^{-1}`$. Choose its first column. By outside independence and Borel–Cantelli this column almost surely has infinitely many nonzero active rows outside $`D`$ above $`N_j`$. Flipping that sign preserves conditional law. The two predictions cannot both have finite support on active rows, since their difference is $`\pm2a_{pq}`$ on infinitely many nonzero rows. With probability at least $`(1-e^{-1})/2`$ the prediction thus has infinite active support, contradicting the first residual property and vanishing prediction error. Random finite resampling is a countable mixture of finite integer replacements, so that property applies.

Set all columns in the sparse $`Q`$ to zero. The probability of changing any such distant column is at most $`2\sum_{q>N_j,q\in Q}\Pr(v_q\ge1)=o(1)`$. Denote the resulting matrix with sparse columns by $`a`$ and the prediction bound by $`\epsilon'_j\to0`$. Set

```math
 C_p(v,w)=B_p(v,w)-\sum_q a_{pq}(w_q-v_q).
```

Each column meets the random active set only finitely often almost surely, simultaneously over countably many columns. Hence $`C`$ retains the first residual property. Define

```math
 \gamma_M=\sup_{D\ {\rm finite}}\Pr\{\exists p>M,\ p\notin D,\
                        v_p=1,\ C_p(v,v^D)\ne0\}.
```

For fixed $`j`$ and $`M>N_j`$ first change $`D\cap[1,N_j]`$, then its high part. The low changes cost $`t^C_{N_j,M}`$ as in §6 and the high changes cost at most $`\epsilon'_j`$ on the new marginal. Sending $`M`$ and then $`j`$ to infinity gives $`\gamma_M\to0`$. Here $`D`$ may contain arbitrary low primes, as needed for the next exhaustion.

## 8. Simultaneously legal potentials and the final profile

Call a row bad if $`C_p`$ admits no measurable potential. If a potential exists after fixing a finite set of coordinates to any positive atom, let $`r(v)`$ replace those coordinates by the fixed values. The cocycle identity shows that

```math
 F^{\rm ext}(v)=F(r(v))-C_p(v,r(v))
```

is a potential on the full space. A bad row thus remains bad on each such slice.

Fix a bad row $`p`$, a slice and a nontrivial character $`\chi`$ of $`\mathbb F_p`$. Exhaust the free coordinates by $`D_m`$ and on the slice define

```math
 P_m f(v)=\mathbb E[\chi(C_p(v,v^{D_m})) f(v^{D_m})\mid v].
```

Exchanging the endpoints conjugates the character, giving self-adjointness. A two-step resampling finishes with a resampling of the union, and the cocycle identity removes the intermediate phase. Thus $`P_jP_m=P_{\max(j,m)}`$. These decreasing orthogonal projections converge strongly to the projection onto the intersection of their ranges. For any $`f`$ in that intersection,

```math
 \mathbb E|f(v)-\chi(C_p(v,v^{D_m})) f(v^{D_m})|^2
      =2\|f\|^2-2\Re\langle P_m f,f\rangle=0 .
```

All finite patterns are positive atoms, so $`f(v)=\chi(C_p(v,w))f(w)`$ almost everywhere simultaneously for all finite changes within the slice. If $`f`$ is nonzero, the tail zero-one law makes $`|f|`$ a positive constant and $`f^p`$ constant. Rescale so that $`f`$ takes values among the $`p`$-th roots of unity. The nontrivial character is faithful on this group of prime order, so $`f=\chi(-F)`$ gives a potential, a contradiction. Thus $`P_m1\to0`$. Averaging over characters including the trivial one gives $`\Pr(C_p(v,v^{D_m})=0)\to1/p`$.

If bad rows were nonsparse, choose finitely many bad rows $`P`$ above $`M`$ such that at least one is active with probability greater than one half. Fix $`v|_P`$ and choose the first active row on each applicable slice. Use the **same** exhaustion $`D_m\uparrow P^c`$ on every slice. Bounded convergence gives $`\gamma_M\ge(1/2)\inf_{p\in P}(1-1/p)\ge1/4`$, a contradiction for large $`M`$. Thus the bad rows form a sparse set $`S`$.

For good rows choose measurable potentials $`F_p^0`$, setting bad rows to zero. For finitely many good rows above $`M`$ retain each coordinate independently with probability one half and resample only unretained primes in a finite initial range. Given the coins, the probability of any retained active row with unequal potential values is at most $`\gamma_M`$ since the difference there equals the corresponding $`C_p`$. For fixed finite output set, cylinder approximation passes to full noise without increasing this bound. Let $`h_p`$ be the conditional mode of $`F_p^0`$ given $`v_p=1`$ and put $`F_p=F_p^0-h_p`$. The bound of §5 followed by monotone exhaustion gives

```math
 \Pr\{\exists p>M:\ v_p=1,\ F_p(v)\ne0\}
                  \le2580\,\gamma_M\longrightarrow0 .
```

Thus a single family of potentials has only finitely many nonzero active entries almost surely. Subtracting constants has left increments unchanged.

Include the finitely many negative depths of $`\ell`$ in $`S`$. Set the new coefficients and potentials to zero on $`S`$. Elsewhere take integer representatives between zero and $`p-1`$. Each new input column is integral with sparse nonzero rows. Adding the earlier finite-support column preserves divisibility by $`p`$ outside a sparse set for each input prime. Extend by finite integer combinations of prime exponents. The new potential is legal since only finitely many $`v_p\ge2`$ occur almost surely and its active support is almost surely finite. Take a common saturated conull set for all countably many admissible dilations. The remaining finite-place error lies in the fixed profile

```math
 k_p=\begin{cases}
 \ell_p & \ell_p<0,\\
 0 & \ell_p=0,\ p\in S,\\
 1 & \ell_p=0,\ p\notin S .
 \end{cases}
```

This profile is admissible and independent of the sample's higher counts. At the real place Lemma 42 gave an exact decomposition. Together these prove (3). ∎

## 9. Deriving the all-parameter hypothesis from failure of fitting

Use [§§30.1–30.2](../book/30-original.md). Choose a fixed complement $`N`$ of $`\mathcal L_0`$ in $`\mathcal L_X`$ with representatives over $`X`$ on a basis. On the subspace $`N_+`$ admitting equivariant additive representatives fix a linear choice of ordinary valuation-tail cocycles $`A`$ **before** defining $`U`$ by (3). The earlier extraction of these representatives includes all transfer and ball corrections in (30.1). Since an original zero class pulls back to zero, no nonzero direction of $`N`$ is a zero class on $`X`$.

First solve the potentials and ball terms of a basis of $`U`$. Use [Proposition 57](../book/29-arithmetic.md) for the completely additive forms and the prescribed compact companion. After removing the projection restriction, restore the initially fixed $`A`$ on $`U`$. These changes read only the available compact auxiliary layers and preserve genuine table laws and targets. Any remaining direction plus any old component in $`U`$ still fails (3), since subtracting the old decomposition would otherwise put the remaining direction in $`U`$. Do not add the independent pure reciprocal phases yet.

Suppose adjoining the remaining directions of $`N_+`$ fails. Use separation and the compatible density boxes of [§28.2](../book/28-system.md). Fix $`0<a<1/4`$ and partition the four positions into two pairs. Take independent frozen Poisson vectors $`I,J`$ of intensity $`a`$ and a common active vector $`u`$ of intensity $`1-a`$. Use the same $`I_i`$ within each pair, with $`I`$ for the first pair and $`J`$ for the second. Fix the counts of all three vectors to zero at the finitely many low places, an event of positive probability. Encode the low valuations in fixed positive rational dilations $`q_i`$ given by the corresponding products of prime powers. At a position write

```math
 x_i^*=(u+I_i,d/h_i),\qquad x_i=q_i x_i^*,\qquad
 \gamma_i=c_i/q_i,\qquad y_i=h_i/\pi_{I_i},
 \qquad (\pi_I)_p=p^{I_p},\quad(\pi_I)_\infty=1 .
```

At every high prime use the normalized **full unit slice** for $`h_{ip}`$ satisfying

```math
                 \sum_{i=0}^3 \gamma_i y_{ip}=0
```

Take the cutoff above five and all primes involved in the low dilations and coefficients. Clearing the maximal denominator power leaves at least two unit coefficients, since the maximum frozen valuation is repeated within a pair. Solve at one such pivot. Varying another unit coefficient avoids at most one leading residue, giving positive slice mass. Invariance under common unit multiplication gives uniform single-end unit laws. Independent Haar units supply the high part of the common $`d`$. Each endpoint has intensity-one Poisson high counts. As in [§16.2](../book/16-orbits.md) the real and low parts have conditional densities on the active base given the parameters. Their reciprocal boxes and the tail marginal approximation allow simultaneous hits of the negative cells with positive probability. Separate cancellation within each pair would determine the two cross-pair slots upon fixing the other slots, eliminating the resampling needed below.

Use the previously fitted projection and lower layers in the stationarization of [Lemma 56](../book/28-system.md) on the common active base. Integration over Haar root phases and the real hyperplane density leave only frequencies $`\xi_i=c_i\xi`$. For a fixed surviving new $`\xi\in N_+\setminus U`$, possibly with an old component, the combined single phase fails to be Haar on a positive-measure parameter set. Indeed a Haar law given the active base would be relatively independent of the lower distal layers by Lemmas 48 and 6. Signed two-point terms and independent-action errors enter additively in separation, with no extra unknown phase weights. Proposition 49 on the positive-intensity base and descent give for the cocycle of this fixed direction

```math
          \sum_i\gamma_i [j_{x'}(y_i A^{I_i})]=0                     \tag{6}
```

To see the coefficients, evaluate a twisted cocycle $`b`$ around the commuting square of $`q_i,s`$. Then

```math
 b(s,q_i x_i^*)=q_i^{-1} b(s,x_i^*)
       +b(q_i,sx_i^*)-s^{-1}b(q_i,x_i^*).
```

The last two terms are one twisted coboundary on the active base. Also $`j_{s x_i^*}(A^{I_i})=j_{x'}(y_i A^{I_i})`$. On typical fixed frozen slices (1) holds simultaneously on the countably many active arrows, so any input $`y_i\in\pi_{I_i}^{-1}\mathbb A`$ is allowed after multiplication by the coefficient and division at $`x'`$. The bare $`\pi_{I_i}^{-1}`$ need not be an adele. All classes in (6) use the same active profile relative to $`u`$.

Fix a pair $`I,J`$ with positive conditional probability of (6). On the real and low-prime planes restrict to bounded real boxes and compact open low boxes where the plane densities retain positive probability. Pick one slot $`i`$ from the first group and one $`j`$ from the second. Given the other two slots resample the chosen pair twice independently from its conditional law. The integral of the squared conditional success probability is positive. Subtract two successful identities, putting $`r=\gamma_i(y_i-y_i')=-\gamma_j(y_j-y_j')`$. This gives

```math
                     [j_{x'}(r(A^I-A^J))]=0 .
```

We verify absolute continuity of the difference $`r`$ relative to additive Haar measure on $`\mathbb A`$ before imposing success. The real and low places have conditional plane densities. At a high place, given the pair sum, $`\gamma_i y_i`$ is uniform on the intersection of two ball cosets with at most two leading residue classes removed. Its direction ball is $`p^{-\min(I_p,J_p)}\mathbb Z_p`$. Normalize the ball to $`\mathbb Z_p`$ and write $`B`$ for the excluded residues, $`m=|B|\le2`$. Counting the allowed pairs shows that the density ratio for a difference of leading residue $`t`$ is

```math
 \frac{p(p-2m+|B\cap(B+t)|)}{(p-m)^2}.
```

Since $`\sum_t|B\cap(B+t)|=m^2`$, the total variation distance from uniform is at most $`m^2/(p-m)^2`$. The places are conditionally independent, so replacing the tail by Haar costs a vanishing sum. Also $`\sum_p\Pr(I_pJ_p>0)<\infty`$ by independence, hence the direction balls are integral except at finitely many places almost surely. Finite initial products have densities, and the total variation approximation proves absolute continuity of the full law. Restricting to simultaneous success preserves absolute continuity by domination.

For this pair the set of parameters giving zero class in (2) is measurable by the kernel criterion of [Chapter 24](../book/24-compact.md). It is a rational subspace of positive Haar measure. Its difference set contains a neighborhood of zero, hence it is open. It contains the whole real axis by connectedness. After removing the real part, multiply any finite adele by a positive integer clearing its denominators and meeting the finitely many depth conditions of that neighborhood. Rational linearity lets us divide back. Thus every adele lies in the zero-class set. Separating the real axis is essential, since no nonzero rational multiple of the diagonal one lies in $`(-1/2,1/2)\times\prod_p\mathbb Z_p`$.

We first selected the measurable positive-probability set of pairs by conditional success in (6), so no uncountable intersection of parameter events was required. The finite low-count restrictions have positive probability under the original independent frozen laws. This proves (2) there, giving (3) for $`\xi`$ by the proposition and contradicting $`\xi\notin U`$. The enlargement to $`N_+`$ follows. The subsequent enlargement beyond $`N_+`$ and restoration of the pure and distal layers use the separate arguments of [§30.3](../book/30-original.md).

---

[Technical supplements](README.md) · [Chapter 30](../book/30-original.md)
