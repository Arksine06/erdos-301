# The four-position experiment and its normalization

[Technical supplements](README.md) · [Proposition 57](../book/29-arithmetic.md)

Fix one four-position row and a finite separation test from [§4.1](../book/04-tables.md). We use the edge pattern of [OpenAI Codex and Cinna Davis, Sampling, §§2–6](https://github.com/1337isnot1337/solved-conjectures/blob/43c68bf241d34a130975e3b04fb53048053a3d6a/results/erdos-301-density/transfer/sampling.md) and the double count in [Counting the identities, §1](https://github.com/1337isnot1337/solved-conjectures/blob/43c68bf241d34a130975e3b04fb53048053a3d6a/results/erdos-301-density/ordinary/second-moment.md). Here logarithms and smooth cutoffs enter the weights. The changes of law and mixing estimates require separate arguments. See [Arc estimates](arcs.md) for the restriction input and compare [Green and Tao, Proposition 3.1 and §4](https://www.numdam.org/article/JTNB_2006__18_1_147_0.pdf#page=8).

## 1. Centers and marks

Take four real and low-prime boxes with hit sets of relative loss at most $`\alpha`$. At each position, the same point must return to its prescribed cells under **every** common dilation $`s`$ on a given finite list. Hits may read the entire base. Leave them as indicators in the tests. For several choices of boxes use the prescribed mixture weights.

Work in $`w_i=c_i/t_i`$ and $`w_{ip}=c_i/z_{ip}`$. At a density point take the same radius for all four coordinates at each place. Avoid real zero and keep finite valuations fixed. Shift the first three real centers independently and uniformly within one eighth of the radius, taking the negative sum for the fourth shift. The marginal densities relative to uniform intervals are absolutely bounded, with bounded Jacobian ratios in the original variables. At each low prime use Haar shifts in the ball for the first three coordinates. The fourth is uniform too, with no loss depending on the number of places. Choose $`L_p`$ so multiplication by $`1+p^{L_p}\mathbb Z_p`$ stays in the original ball. Averaging conditional means over centers recovers the original finite-place means. Fubini gives compatible centers with total marginal loss $`O(\alpha)`$ on these refined classes at real Lebesgue points. Absolute continuity allows interior times. Fix $`\eta>0`$ small so uniform averaging on $`t_i[1-\eta,1+\eta]`$ incurs arbitrarily little extra loss. Only now fix box-dependent constants.

Take $`d_i=\prod_{\rm low}p^{v_p(z_{ip})}`$ and choose $`h`$ so $`b_i=hc_i/d_i`$ form a primitive integer row. Include 2, bad coefficient primes and all primes of the given dilations among the low primes. Put $`q_*=\prod_{\rm low}p^{L_p}`$, $`\tau_i=d_i/t_i`$ and $`a_i=d_i/z_{ip}\bmod p^{L_p}`$, combined by CRT. Each $`a_i`$ is a unit and

```math
\sum_i b_i\tau_i=0,\qquad \sum_i b_i a_i\equiv 0\pmod {q_*}.
```

Choose $`P_0<T_0<P<T=2^H`$. Assign primes independently before cutoffs.

* **Private block.** Write $`\lambda=(A_0,A_1,A_2,A_3,E_*)`$. For $`P_0<p\le T_0^\xi`$, each $`A_i`$ receives $`p`$ with probability $`1/(6(p+1))`$ and $`E_*`$ with three times that probability, mutually exclusively. Give each $`A_i`$ one additional independent prime in $`(T_0^{.68},T_0^{.70}]`$ with probability proportional to its reciprocal. Discard collisions. Write $`\mu`$ for this subprobability.
* **Main block.** For $`P<p\le T^\xi`$, each of six edges $`x_{ij}`$ receives $`p`$ with probability $`1/(3(p+1))`$, mutually exclusively. Add a reciprocal-weight prime in $`(T^{.68},T^{.70}]`$ to each edge and discard collisions. Call these large primes witnesses. Apply a smooth cutoff to the total low-block log size, equal to one up to $`.01\log T`$ and zero beyond $`.02\log T`$. For $`W=\prod_{i<j}x_{ij}`$ require $`\omega(W)\ge\gamma\log H`$ with $`2/\log 3<\gamma<2`$. For small fixed $`\xi`$ retained mass is bounded below independently of $`P`$ once $`H`$ is large for $`P`$. The expected low log size is $`O(\xi\log T)`$ and the count has mean $`2\log H+O_P(1)`$ and variance $`O(\log H)`$.

Put

```math
D_i=\prod_{j\ne i}x_{ij},\quad U_i=W/D_i,\quad
Y_i=A_i U_i m_i,\qquad D'=E_*\left(\prod_i A_i\right)W\prod_i m_i .
```

Take $`K`$ uniformly among integers in $`[RH,(R+1)H)`$ for a sufficiently large fixed integer $`R`$, and $`Q=2^K`$. Use primes $`x,y`$, $`m_i=xy`$ and weight $`(\log x)(\log y)\psi_i(x/X)\psi_i(y/Z)/(XZ)`$ with $`Z=\tau_i Q/(A_i U_i X)`$ and supports giving $`Y_i/Q=\tau_i(1+O(\eta^2))`$. Require $`Y_i\equiv a_i\bmod q_*`$. Average independently at each position over the $`\asymp H`$ dyadic choices $`T^{R/3}\le X\le T^{R/3+1}`$. **After averaging**, $`w_i(m_i)\ll H/m_i`$, since there are at most two ordered factorizations and each meets a bounded number of boxes. For a single box this bound need not hold.

Multiply the law of the marks and $`K`$ by $`Q\,1_{\sum b_iY_i=0}\prod_i w_i(m_i)`$. Let $`Z_\lambda`$ denote the main mass for fixed private data. Normalize once by $`Z=\int Z_\lambda\,d\mu`$. The multipliers $`N_i=d_iD'/Y_i`$ are integers and $`\sum_i c_i/N_i=0`$. Each pair has an edge incident to only one of its positions, so a large witness survives in the ratio. This gives arbitrarily large height.

For the root $`y`$, take real time $`Qu/D'`$ with $`u`$ uniform on $`[1-\eta,1+\eta]`$. At low places take $`D'y_p`$ uniform on $`1+p^{L_p}\mathbb Z_p`$. Use Haar units in $`(P_0,T_0]`$ and $`(P,T^{R+2}]`$, and the original law elsewhere, independently across places. In particular the gaps below $`P_0`$ and between $`T_0`$ and $`P`$ keep their geometric valuations. The root is legal with bounded density for each fixed set of integer data. The low parts of $`x_i=N_i y`$ are uniform in the target classes. The time $`d_i Qu/Y_i`$ has total variation distance $`O(\eta)`$ from the fixed uniform law. Remaining unit coordinates are Haar. Common dilations need only be legal on hits. For a prescribed common factor $`J`$, replace $`D'`$ by $`JD'`$ and impose extra root conditions at its prescribed places only. Keep the later fair bits hidden from the integer experiment.

## 2. Mass and two unweighted positions

We need $`0<c\le Z_\lambda\le C`$, with constants depending only on the boxes and cutoffs. The threshold may depend on $`\lambda`$. Fix this configuration. Write $`B_i=Q/(A_iU_i)`$ and $`F_i(t)=\sum_m w_i(m)f_i(m)e(tm)`$ with $`e(t)=\exp(2\pi i t)`$. The $`f_i`$ are in the unit ball of a Hilbert space and may read edges missing $`i`$ and independent external data. The [restriction estimate](arcs.md) gives $`\sum_j z_j^{5/2}\ll 1`$ for the cell suprema on a mesh of width $`1/B_i`$. It uses $`T`$-roughness and the averaged weight bound.

Set $`h_i=b_i A_i U_i`$ and write $`\alpha=(u+l)/W`$ with $`0\le u<1`$ and $`l\bmod W`$. Each prime coordinate is read twice. Coordinatewise Cauchy–Schwarz and then Hölder in $`u`$ and the marks, using $`(b_iA_i,D_i)=1`$, give

```math
\mathbb E Q\int\prod_i\|F_i(h_i\alpha)\|\,d\alpha
 \le\prod_i I_i^{1/4},\qquad
 I_i=\mathbb E A_i B_i\sum_{a\bmod D_i}
 \int\|F_i(t)\|^2\|F_i(t+a/D_i)\|^2\,dt.
```

Each grid sum first becomes the square root of $`\sum_{l\bmod D_i}\|F_i(b_i A_i(u+l)/D_i)\|^2`$. On taking fourth powers combine by index difference. The factor is $`QD_i/W=A_i B_i`$. Cutting a norm at $`\delta`$ bounds its zero-shift term by $`C A_i\delta^{3/2}`$. A nonzero reduced denominator $`d\mid D_i`$ exceeds $`P`$. Its conditional divisibility probability, given the edges missing $`i`$, is $`\ll d^{-9/10}`$ by domination before truncation. For $`L\le d<2L`$ the shifts have spacing at least $`1/(4L^2)`$, much larger than the mesh. Cell pairs have bounded multiplicity and degree $`O(L^2)`$. Hence $`\sum(z_jz_k)^{5/2}\ll1`$ and $`\sum(z_jz_k)^{5/4}\ll L^2`$. Interpolation bounds the square sum by $`O(L^{4/5})`$. Summation gives $`\ll_\lambda(\delta^{3/2}+P^{-1/10})^{1/4}`$ for the contribution with any small position. Conditioning on all edges would invalidate this step.

With four large positions only boundedly many cells remain. For each quadruple the difference of two frequencies is within $`O(1/Q)`$ of a fraction with denominator $`|h_i|\ll T^6`$ for each $`i`$. All four fractions coincide and primitivity forces zero modulo one. The $`Q`$-scaled length is $`O_\delta(1)`$. At two unweighted positions 0 and 1 the bilinear estimate places each large value within $`O_\delta(1/B_i)`$ of a bounded-denominator rational. Thus $`\alpha`$ is within $`O_\delta(1/Q)`$ of one $`a/q`$ with $`q\mid k x_{23}`$, $`k=O_\delta(1)`$, using coprimality of $`A_0,A_1`$. If $`q>L`$, then $`v=(q,x_{23})\gg_\delta L`$. The denominator of $`h_2a/q`$ is $`v`$ times a bounded factor. Given the edges missing position 2, each slightly enlarged large cell there holds at most one such fraction. There are boundedly many possible $`v\mid D_2`$, with total conditional probability $`\ll_\delta L^{-9/10}`$. Take the upper limits in $`H`$, then $`P`$, then $`L`$. The two-unweighted-position tail vanishes, also after averaging external data.

For the mass all four positions are unweighted. Choose a common multiple $`M`$ of $`q_*`$ and all positive integers through $`\lceil L\rceil`$. Retain $`q\mid M`$ with triangular weight of width $`B_*/Q`$. The error is bounded by the tail plus $`O(L^4/B_*)`$. Fix $`B_*`$ before increasing $`P>M`$. On each arc the prime number theorem for fixed moduli replaces the residues of $`U_i m_i`$ by uniform units, with the prescribed class test still imposed, and $`Y_i/Q`$ by $`\tau_i`$ times the product of two smooth real variables. This is uniform in the allowed boxes because the lower endpoints of both prime ranges tend to infinity. Summing yields

```math
 M1_{\sum b_iY_i\equiv0\bmod M},\qquad
 B_*\operatorname{sinc}^2\left(\pi B_*\sum b_iY_i/Q\right).
```

Compatibility at the center and bounded real densities positive there give a fixed positive lower bound and a finite upper bound on the real integral. For $`p^a\Vert q_*`$ the unit solution and one unit coefficient give the factor $`p^a/\varphi(p^a)^4`$ by lifting. Elsewhere $`j=3`$ or $`4`$ coefficients are units. Orthogonality modulo $`p`$ and lifting give $`1+(-1)^j/(p-1)^{j-1}`$. As $`2\mid q_*`$ the product stays between positive constants. Use the lower bound for retained main mass, choose the two errors to be a small fraction of this bound, then enlarge $`P,H`$. A fixed private pool has only finitely many configurations, so a single threshold works. No tail estimate uniform in all future pools is invoked.

## 3. Two observations of an endpoint

Fix $`\lambda`$ and observe position zero. Temporarily let $`a_i=b_iA_i`$. Write $`B_j=x_{0j}`$, $`C_j=x_{kl}`$ for $`\{j,k,l\}=\{1,2,3\}`$, $`B=\prod B_j`$, $`C=\prod C_j`$ and $`r_j=C_j/B_j`$. The integer equation and the observed main product are

```math
a_0 C m_0+\sum_{j=1}^3 a_j B r_j m_j=0,\qquad Bm_1m_2m_3.
```

Only one $`m_0`$ can complete a given triple, $`Q/m_0\ll_\lambda C`$, and averaging $`K`$ costs $`1/H`$. Dominate the marked law by the six-edge law on the entire range $`P<p\le T`$. The prescribed witnesses have weights $`O(1/p)`$ and forcing other high marks empty costs at most $`\prod_{T^\xi<p\le T}(1+O(1/p))=O_\xi(1)`$.

* Observation U sees $`B`$ without its colors. A prime enters it with probability $`1/(p+1)`$ and three equally likely colors. Given that it misses $`B`$, each $`C_j`$ receives it with probability $`1/(3p)`$. The conditional weight of a compatible assignment $`\mathfrak a`$ is
```math
\pi_{\mathfrak a}=3^{-\omega(B)}\frac{3^{-\omega(C)}}{C}
 \prod_{P<p\le T,\ p\nmid BC}(1-1/p).
```
* Observation D sees $`(B_1/q,B_2,B_3)`$, where $`q`$ is the large witness of $`B_1`$. Use the three root marks as reference. Replace $`3^{-\omega(B)}`$ in the formula by $`1/(3q)`$. The odds of reinsertion compare $`1/(3(q+1))`$ with the probability $`q/(q+1)`$ of missing the root, which includes non-root marks. The sum of the weights is bounded because the witness interval has bounded reciprocal mass.

In either case, relative to the observation law times $`1/(m_1m_2m_3)`$, the unnormalized density is bounded by

```math
 C_\lambda H^3\sum_{\mathfrak a}\pi_{\mathfrak a}C\sum_K 1_{V(\mathfrak a,K)}, \tag{1}
```

where $`V`$ allows a rough completion in the relevant boxes. Write $`F(n)=\prod_{p\mid n}(1+C_0/p)`$ with $`C_0`$ sufficiently large and $`L=\log T/\log P`$. For one equation the reciprocal weight of $`V`$ is $`\ll_\lambda F(BC)/(CH^4)`$. Indeed each prime of $`C_j`$ imposes one linear condition with two unit coefficients. Away from marks and fixed primes, three free coordinates and the quotient must avoid four distinct hyperplanes, giving $`1-4/p+O(p^{-2})`$.

For two configurations sharing the observation put

```math
 d_j=(C_j,C'_j),\quad d=\prod d_j,\qquad
 \Delta_j=C_k B_l C'_l B'_k-C_l B_k C'_k B'_l .
```

Two non-root marks of distinct colors omit different coordinates, giving rank two. For the same color $`j`$, both conditions read the two units $`m_k,m_l`$, hence compatibility forces rank one and $`d_j\mid\Delta_j`$. The fixed $`a_i`$ cancel. A single non-root mark gives rank one even against a root mark. The combined integrality density is $`d/(CC')`$. At an unmarked prime the five planes are pairwise distinct unless the two quotient forms are proportional, forcing all determinants to vanish there. For any $`\Delta_f\ne0`$ the double reciprocal weight is thus

```math
 \ll_\lambda \frac{d F(BB'CC')}{CC'H^5}
 \prod_{\substack{p\mid\Delta_f\\p\nmid BB'CC'}}(1+C_0/p). \tag{2}
```

If all three determinants vanish, the $`r'_j/r_j`$ coincide. The seven valuation vectors $`0,\pm e_j`$ are distinct modulo constant vectors, so assignments coincide, including the witness in D.

**Box errors.** Use the [even truncation of inclusion–exclusion](https://github.com/1337isnot1337/solved-conjectures/blob/43c68bf241d34a130975e3b04fb53048053a3d6a/results/erdos-301-density/ordinary/second-moment.md#L24-L54) for unexceptional $`p>10`$ outside the integrality modulus. On $`T^{2^{-j-1}}<p\le T^{2^{-j}}`$ the sum of failure probabilities is bounded by $`C_1`$ and the product of success probabilities is bounded below. The even upper polynomial of order $`k_j=2(J+j)`$ is nonnegative and exceeds the independent-model success probability in expectation by at most $`C_1^{k_j}/k_j!`$. The relative errors have bounded product. Both term count and prime product are at most $`T^{4J+4}`$ by squarefree encoding. The integrality modulus is at most $`T^{10}`$. On sides $`\gg_\lambda T^{R-5}`$ the period error relative to volume is $`O_\lambda(T^{8J+23-R})`$. Take $`R>8J+60`$. For the intersection use the first large box as an upper bound. In a progression of modulus $`M\le T^{.16}`$, sieve the index up to primes $`T^\beta`$ with $`(8J+8)\beta<.25`$. The length is $`\gg T^{.68}/M`$ for the witness boxes. Omitting primes dividing $`M`$ costs at most $`M/\varphi(M)`$. For $`X\ge T^{.68}/2`$ in this range we get

```math
\sum_{X\le p<2X,\ p\equiv c\bmod M}p^{-1}\ll\frac1{H\varphi(M)}
 \quad ((c,M)=1).
```

## 4. Summing the square

An intersection requires $`B'r'_j/(Br_j)\asymp_\lambda 2^{K'-K}`$ simultaneously. Only $`O_\lambda(H)`$ scale pairs remain. The diagonal contribution is bounded by $`O_\lambda(H^3)\mathbb E_{\rm obs}\sum_{\mathfrak a}\pi_{\mathfrak a}^2 C F(BC)`$. In U, $`\pi_{\mathfrak a}C\ll L^{-1}H^{-\gamma\log3}F(BC)`$, and in D it is at most $`1/(3q)`$. At fixed $`P`$ both contributions vanish since $`F(n)\le(\log H)^{O(1)}`$ uniformly for nonzero integers of size $`T^{O(1)}`$ and $`\gamma>2/\log3`$.

For off-diagonal terms the remaining power is $`H^2`$. Write $`C_j=d_j u_j`$, $`C'_j=d_j v_j`$. Keep the two root color weights or $`1/(9qq')`$. Apart from the final product in (2), the weight is bounded by a constant times

```math
 L^{-2}F(BB')\prod_j
 \frac{9^{-\omega(d_j)}F(d_j)}{d_j}
 \frac{3^{-\omega(u_j)}F(u_j)}{u_j}
 \frac{3^{-\omega(v_j)}F(v_j)}{v_j}.
```

The root factor has bounded expectation and the reciprocal masses of $`q,q'`$ are bounded. Dropping coprimalities gives Euler products of size $`O(L^{1/9})`$ for each $`d_j`$ and $`O(L^{1/3})`$ for each $`u_j,v_j`$, hence a crude total $`O(L^{1/3})`$.

**Shared witnesses.** Keep root overlaps. In U, given $`p\mid B`$, the two colorings can put it on different root edges with probability $`2/3`$, paying for only one occurrence in the marginal. The argument uses two *non-root* witnesses.

1. If $`p>H^{160}`$ divides $`d_j`$ and $`\Delta_j\ne0`$, remove the factor $`p`$. The determinant is independent of this factor and has modulus at most $`2T^{20}`$, so the eligible primes have reciprocal sum $`O(H^{-159})`$. Here one can use any nonzero determinant to bound the last product of (2).
2. Two vanishing determinants imply three. If only $`\Delta_j=0`$, the large witnesses $`s_k,s_l`$ of $`C_k,C_l`$ satisfy $`s_k\mid C'_kB'_l`$ and $`s_l\mid C'_lB'_k`$ by internal coprimality. The two same-edge cases were just discarded. Thus **both** $`s_k\mid B'_l`$ and $`s_l\mid B'_k`$ must hold. In U this contradicts $`B=B'`$. In D the two observations agree on root edges 2 and 3, and at least one of $`k,l`$ differs from 1. This also gives a contradiction.
3. All determinants may now be taken nonzero and $`d`$ has small prime factors only. For $`d>T^{.08}`$ insert $`(d/T^{.08})^{1/(160\log H)}`$. Each local growth factor is at most $`e`$, so the Euler products grow at most polylogarithmically in $`H`$ and the saving beats every power of $`H`$. Expand the last product for $`\Delta_1`$ into squarefree divisors $`z`$ prime to all marks with weight $`C_0^{\omega(z)}/z`$. The part $`z>T^{.08}`$ costs at most $`T^{-.08}(1+C_0)^{\omega(\Delta_1)}=T^{-.08+o(1)}`$. These errors absorb both $`H^2`$ and the crude sum.
4. Fix everything except the three large witnesses $`s_j`$ of the $`u_j`$. Intersecting boxes constrain $`\log(s_j/s_1)`$ to bounded-length intervals, leaving $`O_\lambda(H)`$ triples of dyadic boxes. Modulo $`d_j`$ the ratio $`s_k/s_l`$ is prescribed, and modulo $`z`$ so is $`s_2/s_3`$. The moduli are pairwise coprime and all coefficients units. For $`M=dz\le T^{.16}`$ at most $`\varphi(M)^2`$ unit triples remain. The progression bound costs $`O_\lambda(H\varphi(M)^2/(H\varphi(M))^3)`$, cancelling $`H^2`$. The resulting $`d_j,z`$ Euler factors are $`1+O(p^{-2})`$. The other six products absorb $`L^{-2}`$.

Thus (1) has bounded $`L^2`$ norm in the iterated upper limits in $`H`$ and then $`P`$, with constant depending on $`\lambda`$. The free factors are $`T`$-rough and $`\le T^{R+2}`$ so the number of ordered decompositions of their product is bounded in terms of $`R`$. The geometric reference gives uniformly positive probability to the empty state in this latter range. By conditional Jensen this gives the square bound for the uncolored endpoint against the geometric product. In D combine the last two colors. The reference for the first and combined colors is the product of independent negative binomial laws of parameters $`1/3,2/3`$ conditioned on squarefree total on the marked range. This conditioning has bounded density. Conditional Jensen gives the second square bound.

## 5. Two cylinder approximations

Let $`\nu`$ be the geometric valuation product outside the low primes. Integrating the fixed real window and all units leaves a marginal loss $`0\le f\le1`$, independent of the arithmetic parameters. For fixed $`\lambda`$, let $`\nu_\lambda`$ fix only private valuations to those of $`E_*\prod_{j\ne i}A_j`$. The actual valuation measure $`m_{\lambda,P,H}`$ of mass $`Z_\lambda`$ has the preceding square bound against $`\nu_\lambda`$. Approximate $`f`$ by a cylinder $`g_\lambda`$ in $`L^2(\nu_\lambda)`$. Once $`P`$ exceeds its support, the two cylinder integrals agree after scaling by $`Z_\lambda`$. The discrepancy for $`f`$ is bounded by

```math
 \left(\|dm_{\lambda,P,H}/d\nu_\lambda\|_2+Z_\lambda\right)
 \|f-g_\lambda\|_{L^2(\nu_\lambda)}.
```

For a fixed pool there are finitely many configurations. The configuration-dependent constant multiplies only the approximation error.

For $`\nu'=\int(Z_\lambda/Z)\nu_\lambda\,d\mu`$, the tilt is bounded in terms of the boxes. Each private low prime is active at a given endpoint with probability $`(3+3)/(6(p+1))=1/(p+1)`$, the squarefree-conditioned geometric law. In the high range the empty-state cost is bounded. Each witness insertion contributes a density factor $`p`$ canceled by its reciprocal weight. At most three inserted witnesses leave a factor bounded by the cube of the total exponent, which has a uniformly bounded small exponential moment there. Witness collisions have vanishing mass. Consequently $`\|d\nu'/d\nu\|_2\le C_{\rm box}`$. For a cylinder $`g`$ supported below $`P_0`$, $`\nu'(g)=\nu(g)`$ and

```math
 |\nu'(f)-\nu(f)|\le(1+C_{\rm box})\|f-g\|_{L^2(\nu)}.
```

In actual parameter order first choose $`g`$, then $`P_0`$, then the private pool, and only then the $`g_\lambda`$ and $`P,H`$. The joint loss is $`O(\alpha)+O(\eta)+o(1)`$. This applies simultaneously to a fixed finite family of marginal errors. It avoids multiplying the original loss by a constant chosen after the private configuration.
