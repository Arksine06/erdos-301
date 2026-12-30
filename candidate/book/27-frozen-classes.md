# 27. Random freezing and vanishing classes

On the positive-intensity Poisson base of [§17.1](17-freezing.md), fix an ergodic relatively distal extension $`D/X`$ and an $`S`$-valued twisted cocycle $`\beta`$ over it. Write $`v=I+u`$ with frozen proportions $`0\le a_p\le1-\delta`$ at each place, where $`\delta>0`$. The active base point is $`(u,d)`$ and the actual point is $`x=(v,d)`$. The symbols $`D_I`$ and $`\beta_I`$ mean evaluation at the actual point, using only the active arrows $`u\mapsto u+\mathbf v(s)`$ and the external action $`d\mapsto\Delta(s)d`$. Throughout we use the full positive time axis and an equivalent probability measure.

**Proposition 54.** For almost every $`I`$, the system $`D_I`$ is ergodic and relatively distal, and $`[\beta_I]=0`$ if and only if $`[\beta]=0`$. Thus all relations modulo compact subgroups in a countable rational vector space can be preserved simultaneously.

**Proof.** Apply [Lemma 37](17-freezing.md) to invariant vectors in $`L^2(D\mid X)`$ for ergodicity. The finite-rank generating sequences of the relatively distal tower still work since all prescribed single-endpoint marginals are correct under the joint product. An original zero-class splitting pulls back directly. The admissible profile $`k`$ becomes $`k-I`$, still admissible since the places with $`I_p>0`$ are sparse and only finitely many places have $`I_p\ge2`$ or are active among those with $`k_p<1`$. We choose all random splittings and kernels jointly by [Proposition 49](24-compact.md).

## 27.1. Comparing and aligning centers

First suppose $`a_p\le1/4`$. Assume that the frozen class vanishes on an event $`E`$ with $`\Pr(E)>0`$. Choose measurable $`F_I,\kappa(I)`$ so that the center $`F_I`$ is transported by the affine rule modulo the active ball. In the coordinates $`j_x`$ of the actual point the ball has profile $`k(I)=\kappa(I)+I`$. Take independent identically distributed $`I,J`$ and an independent remainder $`r`$ of proportion $`1-2a_p`$. Use the same $`v=I+J+r`$ and $`d,y\sim D\mid x`$ for both, drawing $`d`$ first from a probability equivalent to Haar. Each endpoint has the original joint frozen law.

For almost every pair $`I,J\in E`$, the twisted coboundary of the difference of centers at the active point $`r,d`$ is covered by $`\min(\kappa(I)-J,\kappa(J)-I)`$. Each profile is independent of the other frozen count, so this is admissible. By [Lemma 50](24-compact.md) and ergodicity and distality of $`D_{I+J}`$, the difference itself is sparse. After normalization by $`t,z_p`$ at the actual point, the real value and the finite values modulo $`K(k(I))+K(k(J))`$ are invariant. Thus there are coordinates $`A(I,J)`$ depending only on $`I,J`$ with
```math
       F_I-F_J\in j_x A(I,J)+j_x\big(K(k(I))+K(k(J))\big).             \tag{27.1}
```
Take standard representatives in the individual quotients, choosing zero in the zero coset and retaining the value for a zero ball. The valuations of $`A_p(I,J)/p^{I_p+J_p}`$ form an admissible profile, since starting from the sparse representative of the difference only multiplies by units and $`p^{r_p}`$ and then changes the result by an element of an admissible ball.

Take three independent frozen samples $`I,J,L`$ with common remaining proportion $`1-3a_p`$. Each pair still has the marginals used in (27.1). Uniqueness of sparse coordinates gives
```math
       A(I,J)-A(I,L)+A(J,L)\in 0\times(K(k(I))+K(k(J))+K(k(L))).
```
By Fubini fix a typical $`L\in E`$. Set $`G_I=F_I-j_x A(I,L),\ B_I=K(k(I))+K(k(L))`$.
For typical fixed $`I`$ the valuations of $`A_p(I,L)/p^{I_p}`$ are admissible, so further division by the active factors $`p^{u_p}`$ is legal almost everywhere. Also $`k(L)`$ is fixed and admissible and $`k(L)-I`$ is almost surely admissible. Hence for a single sample $`G_I+j_x B_I`$ is transported exactly by the affine arrows, and for a pair
```math
                       G_I-G_J\in j_x(B_I+B_J).                      \tag{27.2}
```
As in [§17.1](17-freezing.md), on any finite initial set of primes (27.2) requires only that the total dominate each of $`I,J`$ separately. First increase to a common total dominating their sum, then transport back along the respective legal arrows. The frozen and active counts used on the finite initial set have positive atoms, external multiplication preserves null sets and fiber transport preserves conditional laws. This argument needs no absolute continuity for a prescribed infinite frozen sequence.

## 27.2. Constructing a non-Haar kernel on the original base

Independently of the original $`(x,y)`$ take $`i_0`$ with the law of $`I`$. Form $`I_n`$ using $`i_0`$ on the initial set $`p\le n`$ and independent coloring of the original $`v`$ on the tail with probability $`a_p`$. On the initial set add $`i_0`$ to the original $`v`$ and move $`d,y`$ by the corresponding multiplier to obtain $`x_n,y_n`$. When $`I_n\in E`$ take Haar probability on $`G_{I_n}(y_n)+j_{x_n}B_{I_n}`$ and pull it back to $`y`$ by the original affine transport to obtain a random probability $`\sigma_n`$. Otherwise use full Haar probability. Given $`i_0,x,y`$, average over the tail colors to obtain the kernel $`\bar\sigma_n`$. It is exactly covariant under original arrows changing only the initial set, since one can use the same tail colors.

Fix $`q\in\mathbb Q^\times`$ and write $`Z_n=\widehat\sigma_n(q)`$. The pulled-back ball is $`j_x B_{I_n}`$, so
```math
 |Z_n|=A_n=1_{\{I_n\in E\}}
        1_{\{\forall p,\ v_p(q)+\min(k_p(I_n),k_p(L))\ge v_p\}} .
```
Replace $`I_n`$ by $`i_0`$ to define $`A_\infty`$. We claim $`\Pr(A_n\ne A_\infty)\to0`$. On any fixed finite set of coordinates, approximate $`E`$ and the corresponding exponents by the common initial segment. Since $`I_n,i_0`$ have identical marginal laws and agree on this segment, these readings agree in probability as the segment grows. On the tail $`p>M`$ assume $`v_p(q)=0`$. For $`p>n`$ compare $`\kappa_p(I_n)`$ on $`E`$ with the independent remainder $`v_p-I_{n,p}`$. Complete the initial part with an independent full remainder. The probability of any violation among $`p>M`$ then tends to zero as $`M`$ grows. For $`M<p\le n`$ the corresponding part of $`v`$ is independent of the full $`I_n`$, so apply admissibility of $`k(I_n)`$ directly. The same reasoning applies to fixed $`k(L)`$ and independent $`k(i_0)`$. These tail bounds are uniform in $`n\ge M`$.

For $`n\le m`$ give each original Poisson point at $`p>m`$ one of two mutually exclusive colors, each with probability $`a_p`$. At $`n<p\le m`$ color only for the first sample and use $`i_0`$ for the second. The tail counts are independent with the correct remaining intensity. The initial segment through $`n`$ is shared, and (27.2) still applies. Temporarily move $`y_n,y_m`$ to a common dominating point and pull back along the same route. When $`A_n=A_m=1`$, the character $`q`$ annihilates both balls, hence $`Z_n=Z_m`$. This also holds when both indicators vanish. Thus under the respective couplings
```math
                  \sup_{m\ge n}\mathbb E|Z_n-Z_m|^2\longrightarrow0
```
Jensen's inequality gives the strong Cauchy property after averaging. To retain the modulus take $`m=n`$ and color each tail point twice independently with indicators $`A,A'`$. If both miss, give it color $`B`$ with probability $`a_p/(1-a_p)^2\le1`$. Each pair $`A,B`$ and $`A',B`$ has the mutually exclusive law just used. The triangle inequality and conditional independence yield
```math
  2\,\mathbb E\big|Z_n-\widehat{\bar\sigma_n}(q)\big|^2
                   =\mathbb E|Z_n^A-Z_n^{A'}|^2\longrightarrow0.
```
Hence the limiting modulus of the averaged coefficient is $`A_\infty`$.

Pass to a subsequence with simultaneous almost everywhere convergence for all characters. Weak compactness of probabilities on the compact group and determination by characters give a limiting kernel. Each fixed arrow eventually changes only the initial set, so the kernel is covariant. For almost every $`i_0\in E`$ the ball $`j_x B_{i_0}`$ is almost everywhere a proper subgroup. Clearing finitely many negative exponents gives a nonzero integer $`q`$ with $`A_\infty=1`$. The choice of $`q`$ may depend on the point since the characters are countable and convergence is simultaneous. Fix a good $`i_0`$ and apply Proposition 49 to conclude that the original class vanishes.

In general split the frozen part equally into $`k\ge4/\delta`$ independent colors. Removing one color at each step takes at most $`1/4`$ of the current intensity, and the remaining intensity stays uniformly positive. Apply the result successively by Fubini. The final system reads only the total frozen counts. This proves Proposition 54. ∎

---

[26](26-splitting.md) ← [Contents](README.md) → [28](28-system.md)
