# Sieve restriction, the arc estimates and the order of the limits

This supplement proves the analytic estimates for the [four-slot experiment](experiment.md) in [Arithmetic Proposition 57](../book/29-arithmetic.md). With two uncolored slots the minor-arc and arc-extension errors are uniform over legal private products, even when the colors of the other slots read the full private configuration first. For signed expressions without uncolored slots, §6 requires separation by slot.

The pairing and integrality counts build on OpenAI Codex and Cinna Davis, [*Sampling one reciprocal equation in any number of positions*, §§2–3](https://github.com/1337isnot1337/solved-conjectures/blob/43c68bf241d34a130975e3b04fb53048053a3d6a/results/erdos-301-density/transfer/sampling.md). That sampling law chooses uniformly among solutions given the marks. Here the modified weights require separate estimates for mass, minor arcs and individual slots. We adapt the restriction argument of Ben Green and Terence Tao, [*Restriction theory of the Selberg sieve, with applications*, JTNB 18 (2006), Proposition 3.1 and §4, (4.1)–(4.8)](https://www.numdam.org/article/JTNB_2006__18_1_147_0.pdf#page=8), giving the details for Hilbert-valued weights, suprema and denominators that may have square factors after mixing. We use the prime number theorem in progressions only for fixed moduli, as in Kiran Kedlaya, [*Notes on analytic number theory*, Theorem 4.12](https://kskedlaya.org/ant/chap-primes-in-ap.html).

## 1. Fixed data and weights

Fix a primitive integer row with nonzero coefficients $`b_i`$ for $`0\le i\le3`$, and a unit solution $`Y_i\bmod q_*=a_i`$, where $`q_*`$ contains 2 and all bad primes of the coefficients and $`\sum b_i a_i=0\bmod q_*`$. Fix positive real centers $`\tau_i`$ satisfying $`\sum b_i\tau_i=0`$. If a bad prime is missing from the modulus, prescribe a corresponding unit solution and partition into finitely many cells. Constants may depend on these fixed data and the shapes of the boxes.

In the private range $`P_0<p\le T_0^\xi`$, each $`A_i`$ alone is marked with probability $`1/(6(p+1))`$, and the common factor $`E`$ (denoted by $`E_*`$ in the experiment) alone with three times this probability. These cases are mutually exclusive. For each $`A_i`$ independently draw a further prime witness in $`(T_0^{.68},T_0^{.70}]`$ with normalized reciprocal weights and discard collisions. In legal configurations the $`A_i`$ are pairwise coprime and coprime to $`q_*\prod b_i`$. Set $`A=\prod A_i`$. The factor $`E`$ does not enter $`Y_i`$. Leave the interval $`T_0<p\le P`$ unmarked. Once the private pool is fixed we can require $`A\le T`$ even when collisions are restored.

In the main range take $`T=2^H`$ and $`Q=2^K,\ RH\le K<(R+1)H`$, choosing the integer exponent uniformly. Use six edge products $`x_e`$. At each $`P<p\le T^\xi`$ mark each individual edge with probability $`1/(3(p+1))`$, exclusively. Give each edge an independent reciprocal-weighted prime witness in $`(T^{.68},T^{.70}]`$. Discard collisions, multiply by a smooth cutoff of the total logarithm of the lower range that is one through $`.01\log T`$ and zero beyond $`.02\log T`$, and require $`\omega(W)\ge\gamma\log H`$ with $`2/\log 3<\gamma<2`$. The total product is $`W\le T^5`$. Write $`D_i`$ for the product of edges incident to $`i`$ and $`U_i=W/D_i`$ for the complementary product. All deletions, count restrictions and smooth cutoffs contribute factors in $`[0,1]`$. Under the unrestricted law, conditional on all edges not incident to $`i`$, every squarefree $`d`$ satisfies
```math
 \Pr\big(d\mid D_i\,\big|\,\text{edges avoiding }i\big)\le C^{\omega(d)}/d\ll d^{-9/10}.
 \tag{1}
```
Indeed the small-prime choices are independent across primes, the conditional probability for one edge is still $`\ll1/p`$, and the independent large witnesses each have weights $`\ll1/p`$. We use this upper bound before conditioning on success. Functions of the edges avoiding $`i`$ are extended by zero if those edges themselves conflict or if $`U_i>T^5`$. All expectations under the unrestricted law use this convention.

Put $`Y_i=A_iU_i m_i`$ where $`m_i=xy`$ is a product of two primes. Independently in each slot average over the $`\asymp H`$ dyadic bins $`X\in[T^{R/3},T^{R/3+1}]`$, and set $`Z=\tau_i Q/(A_iU_iX)`$. The single-bin weight is
```math
 \frac{\log x\log y}{XZ}\psi_i(x/X)\psi_i(y/Z)1_{Y_i\equiv a_i\bmod q_*},
```
with nonnegative smooth functions compactly supported near one and positive at one. The combined weight $`w_i(m)`$ is supported on $`m\asymp B_i=Q/(A_iU_i)`$ with $`P^-(m)>T`$ and satisfies $`w_i\ll H/B_i`$. Indeed each $`m`$ has at most two ordered factorizations and its first prime belongs to boundedly many bins. Take, for example, $`R\ge 3000`$ and meet any further lower bounds in the experiment. The legal weight is $`Q\prod w_i`$ times the indicator of $`\sum b_iY_i=0`$. Average over $`K`$ and the marks and normalize once for the fixed data. Sections 2–5 apply at every $`K`$.

## 2. A square sieve and a restriction estimate

Let $`G_0=\sum_{l\le T}\mu^2(l)/\varphi(l)\gg H`$, grouping the harmonic sum by squarefree kernel. For squarefree $`d\le T`$ define by inversion
```math
 y_l=\sum_{l\mid d}\lambda_d/d=\mu(l)/(\varphi(l)G_0),
 \qquad {\cal B}(n)=G_0\big(\sum_{d\mid n}\lambda_d\big)^2 .
```
Set all other $`y_l,\lambda_d`$ to zero. Then $`\lambda_1=1,\ |\lambda_d|\le d/\varphi(d)`$, by writing $`l=dk`$ after inversion. The weight is nonnegative on all integers and equals $`G_0`$ on integers with no prime divisor at most the sieve level. In the expansion at reduced frequency $`a/q`$ the coefficient is $`w(a/q)=G_0\sum_{q\mid[d,e]}\lambda_d\lambda_e/[d,e]`$. Only squarefree $`q\le T^2`$ occur, and the zero coefficient is $`G_0\sum_l\varphi(l)y_l^2=1`$. We also have
```math
                 |w(a/q)|\le 6^{\omega(q)}/\varphi(q).           \tag{2}
```
Indeed for each $`p\mid q`$ expand the condition that the prime divide $`d`$ or $`e`$ into three terms. This gives $`3^{\omega(q)}`$ signed sums with $`a'\mid d,b'\mid e,[a',b']=q`$. After division by $`G_0`$ each sum is $`\sum_l\varphi(l)y_{[l,a']}y_{[l,b']}`$ by $`(d,e)=\sum_{l\mid d,e}\varphi(l)`$. Its absolute value is at most
```math
 G_0^{-2}\sum_{h\mid q}\frac1{\varphi(q/h)}
 \sum_{l\le T,\ (l,q)=h}\frac{\mu^2(l)}{\varphi(l)}
 \le\frac{2^{\omega(q)}}{G_0\varphi(q)}.
```
This proves (2) and also gives the product bound needed for the later integrality count.

### 2.1. Mixed weights

Suppose $`T^{20}\le N\le T^{C_0}`$ and let $`\rho`$ be a subprobability on $`1\le a\le T`$ with $`\rho\{d\mid a\}\ll_\epsilon d^{-1+\epsilon}`$ uniformly. Define
```math
 V(n)=\sum_a\rho(a)a1_{a\mid n}{\cal B}(n/a).
```
On $`1\le n\le N`$ we have $`V(n)\ll_\epsilon T^\epsilon`$, since $`a\rho(a)\ll_\epsilon a^\epsilon`$, by the divisor bound with $`C_0`$ fixed. For fixed $`a`$, expansion of the divisibility indicator modulo $`a`$ shows that a reduced frequency $`b/q`$ arises only from $`ab/q\bmod1`$, with original denominator $`d=q/(q,a)`$. Thus the zero coefficient is at most one, denominators are at most $`T^3`$, and each coefficient is bounded by
```math
 \ll_\epsilon\sum_{d\mid q}d^{-1+\epsilon}\rho\{q/d\mid a\}
 \ll_\epsilon q^{-1+2\epsilon}.
```
after adjusting the small exponent in the divisor bound. The new denominator need not be squarefree. Summing over periods gives $`\sum_{1\le n\le N}V(n)\le N+O(T^9)`$, since there are at most $`T^6`$ frequencies with geometric-sum errors $`O(T^3)`$.

### 2.2. Restriction at exponent 5/2

For $`p=5/2`$ and Hilbert-valued $`f_n`$ with $`\|f_n\|\le V(n)/N`$ we claim
```math
 F(t)=\sum_{1\le n\le N} f_ne(nt),\qquad
 \|F\|_\infty\ll1,\qquad
 N\int_{\mathbb T}(\|F\|^p+\|F'/N\|^p)\ll1.                  \tag{3}
```
Here $`e(t)=\exp(2\pi it)`$. For any $`S\subset\mathbb Z/N,\ s=|S|\ge1,\ \|u_j\|\le1`$ first prove
```math
 N^{-1}\sum_{n=1}^N V(n)\|\sum_{j\in S}u_j e(jn/N)\|^2
 \ll_\epsilon s^{1+\epsilon}.
```
If $`s\ge T`$ this follows from Parseval and the pointwise bound. Otherwise majorize the cutoff by a nonnegative Schwartz function $`K(n/N)`$ on all integers with $`K\ge1`$ on $`[-1,1]`$ and $`\widehat K`$ supported on $`[-1,1]`$. One can rescale the squared modulus of the inverse transform of a smooth function of small support. Expand the inner products and the weight, apply Poisson summation and bound each inner product by one. Only terms satisfying $`\|(j-j')/N-b/q\|\le1/N`$ remain, with weight $`\ll_\epsilon q^{-1+\epsilon/3}`$. For $`q>s`$ the rational frequencies have spacing $`\ge T^{-6}>2/N`$, hence at most one per pair. Their total is $`\ll s^{1+\epsilon/3}`$.

For the remaining terms extract $`s^{\epsilon/3}`$ and enlarge to all $`b\bmod q`$. Majorize the distance indicator by the periodization of $`K`$ scaled by $`N`$. A second Poisson summation, now scalar, and orthogonality in $`b`$ bound the remaining expression by a constant times
```math
 N^{-1}\sum_{|n|\le N}|\sum_{j\in S}e(jn/N)|^2 d_s(n),
 \qquad d_s(n)=\sum_{q\le s,\ q\mid n}1.
```
The zero term $`s^3/N`$ is negligible. Away from zero every fixed positive integer moment of order $`m`$ of $`d_s`$ has average at most $`2\sum_{q_1,\ldots,q_m\le s}1/[q_1,\ldots,q_m]\ll_m(\log(2s))^{O_m(1)}`$. Indeed, grouping prime powers by the maximum exponent gives local factors at most $`1+\sum_{j\ge1}(j+1)^m p^{-j}=1+O_m(1/p)`$. Hölder's inequality, Parseval and the trivial bound $`s`$ give $`s^{1+1/m}(\log(2s))^{O_m(1)}`$. Taking $`m`$ greater than $`3/\epsilon`$ proves the weighted square estimate.

On any translated $`N`$-point grid let $`S`$ consist of the points with $`\|F\|>t`$. Align unit vectors with the values there and absorb the translation phase in $`f_n`$. Cauchy–Schwarz and the mass bound for $`V`$ give $`ts\ll_\epsilon s^{(1+\epsilon)/2}`$. Choose $`\epsilon`$ small enough that $`2/(1-\epsilon)<p`$. Integrate the level sets and average over translations to obtain (3). The normalized derivative only multiplies coefficients by bounded scalars. On equal cells of length $`\asymp1/N`$ the suprema $`z_j`$ of the norms therefore satisfy $`\sum_j z_j^p\ll1`$ by one-dimensional calculus and Hölder's inequality. The same holds under domination by a fixed multiple and with scale $`B`$ when $`N\asymp B`$. In particular for the uncolored coefficients,
```math
 \sup_k |\lambda_B^{*4}(k)|\le\int_{\mathbb T}|F(t)|^4\,dt\ll 1/B.
```
For a fixed private configuration use the point mass at one and the unmixed scale. For the mixed scale in §6 average the private product **inside** the sum. In both cases average the dyadic bins first.

## 3. Three scales for the circle integral

Fix a legal private configuration and write
```math
 F_i(t)=\sum_m w_i(m)f_i(m)e(tm),\quad h_i=b_i A_i U_i ,
```
where $`\|f_i\|\le1`$. Apart from the fixed private configuration, independent external parameters and $`K`$, each function may read only edges avoiding $`i`$. Apply (3) with $`\rho=\delta_1,\ N\asymp B_i`$ covering the support. We estimate the following integral.
```math
                {\mathbb E}\, Q\int\prod_i\|F_i(h_i\alpha)\|\,d\alpha.    \tag{4}
```

### 3.1. Uniformity over private products

Write $`\alpha=(u+l)/(WA)`$ with $`u\in[0,1)`$ and $`l\bmod WA`$ and put $`C_i=A/A_i`$. By the Chinese remainder theorem each private prime coordinate is read by exactly three slots and each main prime coordinate by exactly two. **First** apply counting-measure Hölder with exponent three separately to the former, and then exponent two separately to the latter. After the first step factor $`i`$ is
```math
 G_i(b_i(u+l)/D_i),\qquad
 G_i(t)=\Big(\sum_{a\bmod C_i}\|F_i((t+a)/C_i)\|^3\Big)^{1/3},
```
Indeed, fixing $`l\bmod D_i`$, multiplication by $`b_i`$ permutes all $`C_i`$ lifted values. Set $`B'_i=B_i/C_i=Q/(A U_i)`$. The suprema of $`G_i`$ on cells of length $`\asymp1/B'_i`$ still satisfy $`\sum z_j^p\ll1`$, since the original grid can be split into exactly $`C_i\lceil B'_i\rceil`$ parts and $`p<3`$. If we first truncate $`\|F_i\|`$ in one slot to $`\min(\eta,\|F_i\|)`$, that slot also satisfies $`\sup G_i\ll\eta^{1-p/3}=\eta^{1/6}`$.

After the second step apply Hölder with exponent four to $`(Q/(WA))\,du`$ together with the marks and external parameters. This bounds (4) by $`\prod I_i^{1/4}`$ with
```math
 I_i={\mathbb E}\,B'_i\sum_{a\bmod D_i}
       \int G_i(t)^2G_i(t+a/D_i)^2\,dt .                          \tag{5}
```
Indeed square $`\sum_{l\bmod D_i}G_i(b_i(u+l)/D_i)^2`$, group the two indices by their difference, concatenate $`u+l`$ and use periodicity and $`(b_i,D_i)=1`$.

The zero shift contributes $`\ll{\mathbb E}\sup G_i^{4-p}`$. Reduce each nonzero shift to $`a/d`$ with $`d\mid D_i,\ d>P`$. Under the conditioning in (1), $`G_i,B'_i`$ are fixed. Keep the restriction $`U_i,D_i\le T^5`$, bounding the probability of each squarefree $`d`$ by the unrestricted law. For $`L\le d<2L`$ the reduced shifts have spacing at least $`1/(4L^2)`$, while $`B'_i\gg L^2`$. Thus each ordered cell pair occurs with bounded multiplicity and each cell has degree $`O(L^2)`$. For $`x=z_j z_k`$,
```math
 \sum_{j,k\ {\rm matched}} x^{p}\ll1,\qquad
 \sum_{j,k\ {\rm matched}} x^{p/2}\ll L^2.
```
For the first inequality extend to all pairs, and for the second use the arithmetic–geometric mean inequality. After multiplication by $`B'_i`$, the integral is controlled by $`\sum x^2`$. Extract $`(\sup G_i)^{1/16}`$ and interpolate the remaining power $`2-1/32`$ between $`p,p/2`$ with weights $`23/40,17/40`$ to get $`O(L^{17/20})`$. Multiply by $`L^{-9/10}`$ and sum dyadically from $`P/2`$ to obtain
```math
 I_i\ll {\mathbb E}\sup G_i^{3/2}
         +P^{-1/20}\,{\mathbb E}\sup G_i^{1/16}.                 \tag{6}
```
Thus (4) is uniformly bounded. If the integral is restricted to frequencies with at least one $`\|F_i\|\le\eta`$, split into four terms and use the truncated version above. The total contribution is $`\ll\eta^{1/384}`$. Conditioning on all edges before using a marginal divisibility estimate would invalidate this calculation.

### 3.2. Fixed private configuration and independent mixture

For fixed private data one can instead put $`\alpha=(u+l)/W`$. Each prime dividing an edge is read by exactly its two endpoints. Cauchy–Schwarz over those residue coordinates and Hölder as above give
```math
 \mathbb E Q\int\prod_i\|F_i(h_i\alpha)\|\,d\alpha
 \le\prod_i I_i^{1/4},\qquad
 I_i=\mathbb E A_i B_i\sum_{a\bmod D_i}
 \int\|F_i(t)\|^2\|F_i(t+a/D_i)\|^2\,dt.
```
The zero shift contributes $`\ll A_i\mathbb E\sup\|F_i\|^{3/2}`$. For the nonzero shifts interpolate the two bounds on cell pairs directly with weights $`3/5,2/5`$ to get $`\sum x^2\ll L^{4/5}`$. Thus the dyadic sum of $`L^{4/5}L^{-9/10}`$ from $`P/2`$ gives $`\ll A_iP^{-1/10}`$. Truncating one slot to $`\min(\delta,\|F_i\|)`$ gives a total small-value contribution
```math
 \ll_\lambda (\delta^{3/2}+P^{-1/10})^{1/4}.
```
In the independent mixture of §6 the factor $`A_i`$ enters the Fourier sum. Use $`h_i=b_iU_i`$, replace the outside factor by one and use scale $`B=Q/U_i`$. It suffices for one slot to satisfy $`\sup_{K,U_i}\int\|F_i\|_\infty\,d\zeta=o(1)`$, since the uniform bound then controls the moment of order $`3/2`$. One can first fix the common private factor and then apply bounded convergence. The external parameter must be independent of the edges incident to that slot. The matching application needs smallness of the integral at each scale, without a uniform bound over every external point.

## 4. Minor arcs with two uncolored slots

An uncolored slot retains the original prime boxes and fixed residue classes, allowing a fixed finite sum of separated bounded prime multipliers but no arbitrary color depending on $`m`$. In the two-point application the other slots carry $`F_{v_*}(L_0m_1),G_{v_*}(L_1m_0)`$. The vectors read only edges avoiding the slots they occupy, so (4) applies after fixing the new root. Put
$`\mathcal M(L)=\bigcup_{q\le L,(a,q)=1}\{a/q+s/Q:|s|\le L\}`$.
Then
```math
 \lim_{L\to\infty}\limsup_{H\to\infty}
       {\mathbb E}\,Q\int_{\mathcal M(L)^c}\prod_i\|F_i(h_i\alpha)\|\,d\alpha
       =0,                                                     \tag{7}
```
The upper limit is uniform in $`K`$, legal $`A\le T`$, allowed colors and the lower cutoff of the main range. Bounds for the multipliers and the number of separated terms are fixed. For total mass use four uncolored slots.

### 4.1. Peaks of an uncolored slot

If $`|F_i(t)|>\eta`$ then $`q\le C_\eta,\ \|t-a/q\|\le C_\eta/B_i`$ for some rational frequency. Choose a bin with large contribution and separate the congruence by $`x\bmod q_*`$. Put $`B=XZ\asymp B_i`$ and $`D=10`$. If $`t`$ lies outside all arcs with $`q\le T^D`$ of radius $`T^D/B`$, Dirichlet approximation gives $`T^{D/2}<u\le B/T^{D/2}`$ and a reduced $`a/u`$ with error $`\le u^{-2}`$, allowing constant factors for integer rounding. Apply Cauchy–Schwarz in $`x`$ and extend its range to the integer interval. Expanding the differences in $`y`$ bounds the squared modulus by
```math
 \ll H^4\left(Z^{-1}+B^{-1}\sum_{1\le j\ll Z}\min(X,\|jt\|^{-1})\right)
 \ll H^4\log(2u)(Z^{-1}+X^{-1}+u^{-1}+u/B)=o(1).
```
For the final estimate use blocks of length $`u/2`$, with spacing at least $`1/(2u)`$ within each block.

Inside an arc write $`t=a/q+s/B`$. Partition the real variables $`x/X,y/Z`$ into cells of length $`\Delta\asymp T^{-4D}`$. Spread each side uniformly within its cells, retaining residues modulo $`q`$. The absolute density relative to uniform measure on all residue classes times Lebesgue measure is $`\ll q/\varphi(q)`$. To see this, in a unit class on an interval of length $`V\asymp X\Delta`$ use the square sieve of §2, removing divisors involving $`p\mid q`$. The new normalizer satisfies $`G_q\ge G_0\varphi(q)/q`$ by grouping the original sum by $`(l,q)`$. Expansion and summation over periods bound the unnormalized square-sieve count by $`V/(qG_q)+O(T^4)`$. The primes exceed $`q`$, so no nonunit class occurs. The other side is identical. The modular kernel $`e(auv/q)`$ has operator norm $`q^{-1/2}`$ for normalized counting measure by finite Fourier orthogonality. The real kernel $`e(sxy)`$ on fixed bounded ranges has norm $`\ll(1+|s|)^{-1/2}`$ by Plancherel. Taking the tensor product and including the cell error bounds the bin sum in modulus by
```math
 \ll (q/\varphi(q))^2 q^{-1/2}(1+|s|)^{-1/2}+O(T^{-3D}).
```
Thus $`q,|s|\ll_\eta1`$.

### 4.2. All four slots large

Each slot has at most $`O(\eta^{-p})`$ candidate cells of width $`1/B_i`$. Fix four cells. The difference of any two solution frequencies lies within $`O(1/Q)`$ of some $`k_i/h_i`$ for each $`i`$. Since $`|h_i|\ll T^6`$, these fractions must agree modulo one. Also $`\gcd_i h_i=1`$, by primitivity at the small primes, private coprimality and the two omitted slots at each main prime. Hence the intersection has length $`O(1/Q)`$. For each configuration the full large-value contribution after multiplication by $`Q`$ is at most $`O_\eta(1)`$.

Let slots zero and one be uncolored. The peak condition places $`\alpha`$ within $`C_\eta/Q`$ of a common reduced $`a/q`$ with $`q\mid d_i h_i,\ d_i\le C_\eta`$ for both slots. The two candidate fractions cannot differ since their denominators are $`\ll_\eta T^6`$. Private coprimality and $`(U_0,U_1)=x_{23}`$ give $`q\mid d_0d_1|b_0b_1|x_{23}`$. On $`\mathcal M(L)^c,\ L>C_\eta`$ we have $`q>L`$, hence $`v=(q,x_{23})\gg_\eta L`$. Since $`(h_2,x_{23})=1`$, the reduced denominator $`r`$ of $`h_2a/q`$ is a multiple of $`v`$ with $`r\ll_\eta v`$.

Condition on all edges avoiding slot two. Its function and large cells are now fixed. Each cell admits at most one reduced fraction within distance $`O_\eta(1/B_2)`$ and denominator $`\ll_\eta T^6`$. Thus $`r`$ has only $`O_\eta(1)`$ possibilities, and each requires testing only $`O_\eta(1)`$ values of $`v`$ since their quotient is bounded. By (1), the probability of $`v\mid D_2`$ is $`\ll_\eta L^{-9/10}`$. Together with the length bound and §3.1, the whole tail is at most $`O(\eta^{1/384})+O_\eta(L^{-9/10})`$. Choose $`\eta`$ first and then $`L`$ to obtain (7). Using both uncolored slots allows the cutoff $`L`$ to be uniform in $`A_i`$. This gives no assertion that four arbitrary colors concentrate on bounded arcs.

## 5. Major arcs and uniform normalization

In the uncolored case choose $`M`$ to be a common multiple of $`q_*,1,\ldots,\lceil L\rceil`$. It need not include all $`A_i`$. Fix $`B_*>L`$, take $`P>M`$ and then take $`H`$ sufficiently large. Keep all arcs with $`q\mid M`$, weighted by $`(1-|s|/B_*)_+`$. These fixed arcs eventually become disjoint. The absolute error from the original expression is at most the tail in (7) plus $`O(L^4/B_*)`$, since the $`Q`$-scaled length of the central arcs is $`O(L^3)`$ and the weight change there is at most $`L/B_*`$. Summation gives the kernel
```math
 M1_{\sum b_iY_i=0\bmod M}\,
 B_*\operatorname{sinc}^2(\pi B_*\sum b_iY_i/Q),\qquad
 \operatorname{sinc}(t)=\sin(t)/t .
```
Once $`M,B_*`$ are fixed, the prime number theorem for fixed moduli replaces each **$`U_i m_i`$** by a uniform unit modulo $`M`$, and replaces the real coordinate $`Y_i/Q`$ by $`\tau_i xy`$ with $`x,y`$ having respective densities $`\psi_i`$. This is uniform because the lower bounds for $`X,Z`$ tend to infinity, $`U_i`$ is a unit and $`A_i\bmod M`$ takes only finitely many values. The private factors themselves may be nonunits modulo the enlarged modulus. The real densities are bounded and bounded below near the centers. Restrict three variables to fixed small neighborhoods of their centers, then the remaining one to within $`c/B_*`$ of the zero of the equation. This gives a uniform positive lower bound. Integrating in one variable gives a uniform upper bound.

At $`p^a\Vert q_*`$ the $`A_i`$ are units and a unit solution has been prescribed. Since the primitive row has a unit coefficient, lifting to $`p^e\Vert M`$ gives normalized factor $`p^a/\varphi(p^a)^4`$. At every remaining prime let $`j=\#\{i:p\nmid b_iA_i\}\in\{3,4\}`$. A nontrivial additive character modulo $`p`$ has mean $`-1/(p-1)`$ on the units. The local factor is therefore $`1+(-1)^j/(p-1)^{j-1}`$ and is unchanged by successive lifts. The product has uniform positive upper and lower bounds since $`p>2`$ here.

The mass of retained main marks also has a uniform positive lower bound. Choose the lower-range exponent $`\xi`$ sufficiently small and use the expected total logarithm $`O(\xi\log T)`$ to bound the loss. The count has mean $`2\log H+O_P(1)`$ and variance $`O(\log H)`$, giving the required lower cutoff for $`\gamma<2`$. Removing duplicate witnesses costs $`o(1)`$. The threshold for $`H`$ may depend on $`P`$. Thus choosing a small tail error and then large $`B_*`$ gives
```math
                    0<c\le Z_\lambda\le C
```
for each legal private configuration **after averaging the main marks**. The constants are independent of the private configuration, though the threshold may depend on the pool. This controls the private collision loss and justifies one overall normalization for each set of fixed data.

For two-point terms we need (7) only up to finitely many arcs. On a major arc each uncolored slot contributes
```math
 \frac1{\varphi(M)}\sum_{z\in(\mathbb Z/M)^\times}
 1_{A_i z\equiv a_i\bmod q_*}e(a b_iA_i z/q)
 \int\psi_i(x)\psi_i(y)e(s b_i\tau_i xy)\,dx\,dy+o(1),
```
The weights $`\log x,\log y`$ cancel the logarithms in the prime density, so the main term is independent of the fine colors of the main range. After fixing $`P`$ take the endpoint of a finite moving range and then take $`H`$. During the change of variables hold the actual $`m`$ fixed so that $`\log x\log y`$ do not change. The projection argument in §7 needs only a fixed private configuration. Its constants may depend on that configuration.

## 6. Signed tests without uncolored slots

Keep the original integer equation and all smooth and congruence weights. Replace $`A_i,E`$ by independent variables with their original marginals, allowing coincident witnesses. Call the new law $`\mathbb P`$ and let $`r`$ be the density of the old subprobability. At each prime the empty-state probability ratio is $`1+O(p^{-2})`$, that for a single mark is $`1+O(p^{-1})`$, and multiple marks have new probability $`O(p^{-2})`$ and density zero. Taking the independent product and accounting for witness collisions gives $`\|r-1\|_2^2\ll\sum_{p>P_0}p^{-2}`$.

### 6.1. Second moment of the total equation weight

Fix allowed main marks and $`K`$. Write $`g=\gcd_i h_i=\gcd_i A_i`$ and $`k_i=h_i/g`$, and put
```math
 {\cal G}=Q\sum_{\sum k_i m_i=0}\prod w_i(m_i).
```
Even with private collisions,
```math
 {\cal G}\ll g\prod_{p\mid W\prod A_i}(1+C/p)+o(1).            \tag{8}
```
Indeed, if at some $`p\le T`$ only one $`k_i`$ is a unit, the original rough-number equation has no solution. Otherwise majorize each weight on its support box by $`C{\cal B}(m_i)/B_i`$. Freely choose $`m_1,m_2,m_3`$ in integer boxes of lengths $`\asymp B_j`$. The root variable $`m_0`$ is determined by the equation. Retain its integrality and drop its box restriction, using nonnegativity of the square sieve on all integers. Expand the four square sieves with frequencies $`\theta_i`$. Average over $`l`$ modulo $`|k_0|`$ by orthogonality to enforce root integrality, equivalently replacing the root frequency by $`\theta_0+l`$. The free frequencies become
```math
 \theta_j-k_j(\theta_0+l)/k_0,\qquad j=1,2,3.
```
If one is nonintegral the box average is $`O(T^{11}/\min B_i)`$, since the denominator is at most $`|k_0|T^4\ll T^{10}`$. There are $`O(T^4)`$ terms in each of the four expansions. The coefficients are uniformly bounded by (2) and $`l`$ is averaged. Even after multiplying by the outside factor $`O(Q/B_0)\ll T^6`$ the contribution is $`o(1)`$.

When all are integral we have precisely $`\theta_i=k_i\beta\bmod1`$ with $`\beta=(\theta_0+l)/k_0\bmod1`$. Each $`\beta`$ is counted once with weight $`1/|k_0|`$. Since $`k`$ is primitive, the denominator of $`\beta`$ is squarefree with prime factors at most $`T`$. Enlarging the sum using (2) gives
```math
 \ll\frac{Q}{B_0|k_0|}\prod_{p\le T}
 \left[1+(p-1)\left(\frac6{p-1}\right)^{j_p}\right],
 \qquad j_p=\#\{i:p\nmid k_i\}.
```
Now $`j_p\ge2`$ and it equals four except at fixed bad primes and marks. This proves (8).

At a private small prime the event $`p\mid g`$ has probability $`O(p^{-4})`$ and any activation has probability $`O(1/p)`$. Even including $`g^2`$ the second-moment factor is $`1+O(p^{-2})`$. The extra cost of equality of all four witnesses is $`\ll\sum p^2/p^4`$, and the other large witnesses are bounded in number. Enlarge the main law to its unrestricted version in the same way. Thus $`{\mathbb E}{\cal G}^2\ll1`$. For any equation sum $`Z`$ with bounded slotwise extension to collision configurations and $`|Z|\le{\cal G}`$, Cauchy–Schwarz gives $`|{\mathbb E}(r-1)Z|=o_{P_0}(1)+o_H(1)`$. This avoids paying a full-circle total variation cost multiplied by $`Q`$.

### 6.2. Mixing before taking frequency suprema

Under the new law, given the independent external parameter $`\zeta`$, which may include $`E`$, the color at slot $`i`$ reads only $`\zeta,K`$, edges avoiding $`i`$, and its own $`A_i,m_i`$. Average the private product before taking absolute values. Define
```math
 F_i(t)=\mathbb E_{A_i}\sum_m w_i(m)f_i(A_i,m)e(t A_i m).
```
Combine the coefficients at $`n=A_i m`$ and change scale to $`B_i^*=Q/U_i`$. They are dominated by $`CV(n)/N`$ from §2 with $`N\asymp B_i^*`$. Here $`\rho`$ is the single private product law, whose divisibility bound follows from independent prime choices and the reciprocal witness weights. Apply (3) and §3 with $`b_iU_i`$ in (4) and $`C_i=1,A=1`$, with no further sum over private residue classes. Thus the absolute value of the original unnormalized test is bounded by
```math
 o_{P_0}(1)+o_H(1)+C\prod_i
 \left(P^{-1/20}
   +\sup_{K,\ \text{edges avoiding }i}
         \int\|F_i\|_\infty^{3/2}\,d\zeta\right)^{1/4}.          \tag{9}
```
The common external parameter has a probability law independent of the main marks. A bounded density costs a constant. If the remaining parameter bound depends on $`E`$, fix $`E`$ first and integrate separately. Integrate independent characters only after fixing the chosen $`U_i,Q`$. Formula (9) allows signed weights. Keep the real boxes and congruences through the change of law and control the error absolutely.

For a nonnegative matching test in a fixed representation, first change the common root and then separate by character orthogonality. For additive terms at a fixed place, integrate at the exceptional place first to obtain a nonnegative bound. With infinitely many places, integrate units on the genuine table and reduce to the integrality event before changing laws. For multiplicative terms first cancel the common factor by triviality of the total character. The remaining characters of the individual $`d_i/Y_i`$ allow (9) with the original weights. One still needs the individual smallness estimates in the [experiment](experiment.md). The estimate cannot be applied directly to switches, genuine table hit indicators or inner products before changing the root.

Fix the initial data, boxes and list before choosing $`P_0`$ large enough to control the change of law. Keep it fixed in the single-slot limits. Next choose $`T_0`$ large, then all needed arc cutoffs, moduli and real widths. Choose $`P`$ beyond the fixed bounds, then a finite moving range depending on $`P`$, and finally $`H`$ sufficiently large for the power bounds and all estimates with fixed initial data. Uniformity in §§3–5 does not justify exchanging these other limits.

## 7. Application to the two-point projection

We detail the limits for the signed two-point estimate in [§29.2](../book/29-arithmetic.md), using the notation of the [pair tests](pairs.md). First use a fixed real-window and unit-cell density $`\zeta`$ at the first endpoint in place of the actual external law, inserting at the second endpoint an indicator of its entire possible band. Pay the error $`O(\eta)`$ before transporting the low-prime atoms back. Indeed the real window has center error of order $`\eta^2`$ and width comparable to $`\eta`$, and the external variables of the two endpoints are linked by their actual multiplier ratio. If the direct integral $`\mathcal H_v=\int^\oplus E_{v,d'}dm(d')`$ over the base with an additional external variable $`d`$ had a nonzero invariant field, set $`d'=hd`$ and fix a contributing $`h`$ by Fubini. This would give a nonzero field of the original bundle. The initial endpoint sections need only lie in $`P_*^\dagger`$.

Before removing $`qm_2m_3`$ and resampling $`x_{01}/q`$, ensure uniform absolute continuity of the colored marginals at both endpoints by the [second-moment estimates](experiment.md). Use tightness of the total exponent in the range for the first operation and the square bound after deleting a witness for the second. Along any failing subsequence choose disjoint entire ranges and concatenate them into one full splitting law for each of the two operations separately. After intertwining, use finite frozen cylinder approximations only, leaving the active arrows unchanged.

The two vectors actually occupy slots one and zero respectively. Their arguments are $`L_0m_1,L_1m_0`$, where $`L_i=x_{i2}x_{i3}`$ reads exactly the required edges avoiding the occupied slot. The new root $`v_*`$ is independent of the edges. Thus the fixed-private-data versions of §§3–4 apply, leaving slots two and three uncolored. Only after restricting to finitely many arcs do we use $`Qd\alpha=ds'`$ to pay $`O_L(\sum_{p>P}p^{-2})+o_H(1)`$ directly for replacing the lower range by independent negative binomial laws of shape $`1/3`$ and removing the count and large-witness distinctness restrictions. Keep the smooth cutoff. First sum over the uncolored slots. The $`U_im_i`$ are uniform units modulo the fixed modulus, so their main terms do not read the marks.

### 7.1. Conditional averaging on the moving range

Now fix $`S=(P,R_0]`$ and remove the contribution of $`a=L_0|_S`$ from the total-logarithm cutoff at cost $`o_{P,R_0;H}(1)`$. The variable $`a`$ is independent with product law $`p_S`$ of shape $`2/3`$. More explicitly, at a prime the negative binomial law of shape $`t`$ is
```math
 N_p(t)\{j\}=(1-1/p)^t\frac{(t)_j}{j!p^j},
```
where $`(t)_j`$ is the rising factorial. The independent frozen and active parts have shapes $`1/3`$ and $`2/3`$, with sum geometric. Fix $`m`$ in slot one and put $`v'=v_*+v(L_0m/a)`$. Independently take $`d`$ from the equivalent probability $`h\,dm`$, where $`dm`$ denotes multiplicative Haar measure. Insert a normalized window $`\psi(d)`$ on $`|\log d_\infty|\le\epsilon,\ d_f\equiv1\bmod M`$ and set $`r=d/\Delta(a)`$. In the scalar coefficients replace the real $`a`$ by $`r_\infty^{-1}`$ and the residue of $`a`$ by $`r_f^{-1}`$. The latter substitution is exact. Only the second prime weight, its normalization and the real phase vary. Their logarithmic derivatives are controlled by bounded weights on slightly expanded boxes, so the total loss is $`O_{L,\lambda}(\epsilon)`$ without any continuity hypothesis on the vectors. First truncate at $`a\le T^{.001}`$. After substitution retain only $`1/2\le r_\infty^{-1}\le T^{.002}`$ and then restore all $`a`$. For fixed $`S`$ the error tends to zero.

Given $`r`$, the conditional kernel for the active product on $`S`$ is
```math
 k_r(a)={p_S(a)h(r\Delta(a))\over \sum_b p_S(b)h(r\Delta(b))}.
```
The denominator times $`dm(r)`$ is the marginal. Let $`U(v,w)`$ denote isometric transport between valuation fibers, write $`v(a)`$ for the valuation vector of the product and transport the active part to zero before conditional averaging. This gives
```math
 V_S=\sum_a k_r(a)\psi(r\Delta(a))
       U(v'+v(a),v') f(v'+v(a)).
```
The remaining transport from $`v'`$ back to the new root is independent of $`a`$. Returning the averaged vector to the original fiber gives the orthogonal projection onto fields invariant under active changes within $`S`$ with synchronous external translation. Indeed transport is isometric and conditional expectation is an orthogonal projection. The norm in the reference law of $`B^*_S,v'_{S^c},r`$, with $`B^*_S`$ the frozen part and the actual marginal of $`r`$ as above, is exactly $`\|\Pi_S(\psi f)\|_2`$.

The projections decrease. A nonzero field in their intersection could be transported from a contributing low-prime active atom to every other low-prime atom, adjusting the external variable synchronously. The resulting field would be invariant for the full active action. Negative binomial and corresponding Poisson coordinates have full support, with summable total variation distances in the tail. The products are equivalent, by coupling and saturation of null sets under finite changes. [Lemma 37](../book/17-freezing.md) with frozen proportion $`1/3`$ now gives a contradiction. This proves convergence in the reference norm and requires no uniform convergence at a rare frozen value.

### 7.2. Returning to the actual weights

For fixed $`m,r`$ the projection no longer reads $`K`$. Each $`m`$ occurs for only boundedly many $`K`$, so $`H^{-1}\sum_K|\widetilde w_K(m)|\ll1/m`$. Bound the total mass in the remaining slots first. On the lower range in $`S^c`$ the two colors convolve to the geometric product. At the higher witnesses the reciprocal weights for two insertions cancel against the geometric density even when the witnesses coincide. The remaining number of candidates is bounded by the square of the total exponent, with uniformly bounded second moment. Indeed the higher range has bounded reciprocal sum and the total exponent has a uniformly bounded exponential moment of small fixed order. On the rough range the weight $`1/m`$ is controlled by the positive lower bound for the geometric empty-state mass. Cauchy–Schwarz now bounds the error on each finite arc by
```math
 C_{L,\lambda}\!\left(\epsilon+\sum_{p>P}p^{-2}
             +\|\Pi_S(\psi f)\|_2\right)+o_{P,R_0,\epsilon;H}(1).
```
The constant is independent of $`P,R_0`$. After choosing the private pool, the order of choice is therefore $`L,\epsilon,P,R_0,H`$. The two-point argument requires no construction of a genuine root under the independent private collision law.

---

[Technical supplements](README.md) · [The experiment](experiment.md) · [Chapter 29](../book/29-arithmetic.md)
