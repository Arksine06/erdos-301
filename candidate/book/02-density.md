# 2. From four-position phase conditions to the integer lower bound

We retain the notation of [Chapter 1](01-base.md). All tests are functions of the original system. Extra phases enter through conditional distributions. We state two inputs and derive (1.2) from them.

## 2.1. Genuine tables and compatible laws

A **row** of length $`r`$ is a primitive integer vector $`c`$ with nonzero entries, $`\sum_i c_i=0`$ and exactly one negative entry. Allow arbitrary relabeling. For fixed $`L\ge1`$ a **genuine table** $`a=(a_i)`$ satisfies

```math
 a_i\in G,\qquad \sum_i c_i/a_i=0,\qquad
 \operatorname{ht}(a_i/a_j)>L\quad (i\ne j).
```

Here $`\operatorname{ht}`$ is the larger of the positive numerator and denominator in lowest terms. At $`x`$ read the table only if all $`a_i x`$ are defined. A **compatible law** is a probability on $`X^r`$ whose individual marginals are absolutely continuous with respect to $`\mu`$ and which satisfies almost surely

```math
                  \sum_i c_i/t_i=0,\qquad
                  \sum_i c_i/z_{ip}=0\quad (\text{all }p).          \tag{2.1}
```

Give a rational vector space $`\mathcal V`$ of at most countable dimension the discrete topology. Write $`\Sigma=\widehat{\mathcal V}=\operatorname{Hom}(\mathcal V,\mathbb R/\mathbb Z)`$, let $`\eta/s`$ take the value $`\eta(\xi/s)`$ at $`\xi`$, and write characters as $`e(\eta(\xi))=\exp(2\pi i\eta(\xi))`$. Let $`m_c`$ be Haar probability on $`\sum_i c_i\eta_i=0`$. Any $`r-1`$ positions determine the remaining one uniquely and carry product Haar measure. Scaling the row by a nonzero rational leaves this measure unchanged. The product law on $`X\times\Sigma`$ with transport $`(x,\eta)\mapsto(sx,\eta/s)`$ defines a **pure reciprocal phase system**.

Take the ergodic stationary system $`W_0/X`$ and admissible event $`E`$ of mass $`m=C_*`$ from [Proposition 2](01-base.md). A **cover** is a stationary system having the indicated systems as factors. For a common cover $`\widetilde W`$ of $`W_0`$ and $`X\times\Sigma`$ put

```math
 h_F(x,\eta)=\mathbb E_{\widetilde W}[F(W_0)\mid x,\eta].
```

Here $`\Sigma`$ may be trivial. We use one cover for all rows. For now take nonnegative tests normalized to $`[0,1]`$. Suppose every genuine table satisfies

```math
              \int\prod_i F_i(U_{a_i} w)\,d\nu_x^{W_0}(w)=0
                  \quad(\text{almost every admissible }x).                       \tag{2.2}
```

We seek the following almost sure conclusion under every compatible law.

```math
     \mathcal M(x_1,\ldots,x_r)=
          \int \prod_i h_{F_i}(x_i,\eta_i)\,dm_c(\eta)=0 .              \tag{2.3}
```

Number positions from zero or one as convenient.

**Input A (base points).** Given a four-position row and a compatible law, if $`\Pr(x_i\in B_i\ \forall i)>0`$ then there are positive rationals $`a_i`$ with $`\sum c_i/a_i=0`$ and $`\mu\{x:\ a_i x\in B_i\ \forall i\}>0`$.

**Input B (diagonal).** There is an ergodic cover as above such that for every four-position row, every $`L`$ and every choice of tests, (2.2) implies $`\mathcal M(x,x,x,x)=0`$ for $`\mu`$-almost every point.

Input A concerns only $`X`$ and follows from the single-position estimates in the arithmetic sampling argument below. Input B is the main difficulty. The assertion needed for (2.3) is a special case of a general bound for sums of products, applied to the negative of one product.

## 2.2. From four positions to arbitrarily many

**Proposition 3.** Inputs A and B give (2.2) ⇒ (2.3) for every $`r\ge4`$.

**Four positions.** Suppose the left side of (2.3) is $`>2\kappa>0`$ with positive probability. Partition the maps $`x_i\mapsto h_{F_i}(x_i,\cdot)`$ into small cells in $`L^1(\Sigma)`$. By separability and measurability of conditional expectations, we can choose cells with preimages $`B_i`$ hit simultaneously with positive probability on this event and with phase function diameters $`<\tau`$. Replacing each function by any member of its cell costs at most $`r\tau`$ in the integral since the plane has Haar marginals. Take $`r\tau<\kappa`$. Obtain $`a_i`$ from Input A. For the diagonal test replace the row by $`c_i/a_i`$, clearing denominators and dividing out the gcd, and replace the functions by $`F_i\circ U_{a_i}`$ extended by zero. Use threshold $`L\max_{i,j}\operatorname{ht}(a_i/a_j)`$. Submultiplicativity of height makes each expanded table genuine for the old row, so (2.2) persists. Input B gives $`\mathcal M((a_i x)_i)=0`$ for almost every admissible $`x`$. Indeed conditional expectations transport along fixed arrows and dividing the respective phases by $`a_i`$ carries the new plane to the old one. This contradicts strict positivity throughout the chosen cells.

**Induction.** Let $`r\ge5`$ and fix a counterexample with $`\kappa,\tau,B_i`$ as before. Take positions 1 and 2 to have positive coefficients. Choose compatible centers and boxes $`D_i`$ in reciprocal coordinates $`h_i=c_i/x_i`$ such that

```math
                   \mu(D_i\setminus B_i)\le \epsilon\mu(D_i).
```

Here $`h_i`$ without a function index denotes the reciprocal coordinate at each place. Boxes specify the real place and all $`p\le P`$ with $`P>10r+\max|c_i|`$, leaving the rest free. At each prime use balls with common difference subgroup $`p^j\mathbb Z_p`$ small enough for constant pullback Jacobian and valuation on each ball. Use real radius $`\rho`$ except for the first two positions, where we use $`\rho/10`$. Require Jacobian ratios within each interval at most 2. To obtain the boxes, retain the real variable and condition on increasing finite sets of primes with increasing precision. The martingale theorem gives almost sure convergence to the indicators. Apply differentiation in the real variable for each of the countably many finite cylinders. By marginal absolute continuity choose compatible centers in all the cells at points good for both conclusions. Take a sufficiently advanced common stage and then a sufficiently small common real radius. This works for any $`\epsilon`$ and merely measurable $`B_i`$.

Sample $`x_1`$ from $`\mu`$, then $`x_2=b x_1`$ uniformly in its $`Z`$-smooth column, and condition on

```math
             x_i\in D_i\ (i=1,2),\qquad\operatorname{ht}(b)>L .        \tag{2.4}
```

As $`Z\to\infty`$ the probability of this event tends to $`\mu(D_1)\mu(D_2)`$ and each marginal converges in total variation to normalized measure in the appropriate box. Indeed column averaging is the projection of [Lemma 1](01-base.md), symmetric in the endpoints. Given the first endpoint, the probability of hitting the second box converges in $`L^1`$ to a constant, and the finitely many low-height multipliers have vanishing total probability. Given $`x_1`$, also sample a root $`\tilde w`$ in $`\widetilde W`$. Applying the same lemma on this ergodic cover to $`1_{D_i}G_i`$ yields for any two fixed bounded tests

```math
 \lim_{Z\to\infty}\mathbb E\left[G_1(\tilde w)G_2(U_b\tilde w)\mid (2.4)\right]
     =\prod_{i=1}^2\frac{1}{\mu(D_i)}\int_{D_i}\mathbb E(G_i\mid x)\,d\mu(x).            \tag{2.5}
```

Complete a pair satisfying (2.4) to a compatible tuple as follows.

* At the real place choose positions $`i=3,\ldots,r-1`$ independently and uniformly within $`\rho/(4r)`$ of their centers, then solve for the last coordinate to make the sum zero. It stays in its box, and at least one free coordinate gives a conditional density bound. Each marginal density relative to its normalized box law is at most $`8r`$.
* At each small prime sample independently and uniformly in the corresponding balls and solve for the last coordinate. The common difference subgroup makes this coordinate uniform too. Use independent auxiliary randomness at the real and small prime places.
* For the large primes partition the remaining positions into two fixed nonempty groups $`A_1,A_2`$ and set $`h_{ip}=-h_{jp}/|A_j|`$ for $`i\in A_j`$. This makes $`z_{ip}`$ a fixed unit multiple of $`z_{jp}`$, so each large-prime marginal is within $`o_Z(1)`$ of product Haar law in total variation.

The marginals are absolutely continuous for every finite $`Z`$. The probability that some of the last $`r-2`$ positions miss their $`B_i`$ is $`O_r(\epsilon)+o_Z(1)`$. Indeed, at fixed large-prime coordinates take sections of the missing parts of the boxes, use the conditional density bounds at the real and small prime places, then apply the large-prime marginal estimate.

Put $`C=c_1+c_2,\ v=C/(c_1+c_2/b),\ x_*=v x_1`$, so $`C/x_*=h_1+h_2`$. To make the intermediate position admissible choose an integer $`D`$ clearing the denominator of $`v`$. Among large primes of positive valuation at $`x_1`$ take the first $`p>D\max(1,v)`$ outside the prime supports of $`b,v`$. Almost surely infinitely many qualify. By the large-prime completion all positions can be divided by $`p`$. With $`s=D/p`$ the points $`s x_*,s x_i\ (i\ge3)`$ are all defined. Partition into countably many pieces fixing $`b,s`$. The new marginals remain absolutely continuous.

Apply induction to $`(C,c_3,\ldots,c_r)`$ after removing the gcd. At the merged position read

```math
       F_1(U_{1/(sv)}w_*)\,F_2(U_{b/(sv)}w_*),
```

and elsewhere read $`F_i(U_{1/s}w_i)`$, setting undefined tests to zero. Use threshold $`L\max(1,\operatorname{ht}(v),\operatorname{ht}(v/b))`$. After expanding a genuine table the first pair meets the height requirement by (2.4), the other pairs by the new threshold, and the reciprocal identity follows from $`v(c_1+c_2/b)=C`$. Thus on each piece the merged plane integral vanishes almost surely. Multiply all phases by $`s`$ and the merged phase further by $`v`$ to obtain $`\eta`$. This gives

```math
 0=\int_{(c_1+c_2/b)\eta+\sum_{i\ge3}c_i\eta_i=0}
    \mathbb E[F_1(w)F_2(U_b w)\mid x_1,\eta]
       \prod_{i=3}^r h_{F_i}(x_i,\eta_i)\,dm .                       \tag{2.6}
```

Here $`w`$ denotes the $`W_0`$ coordinate and $`dm`$ is Haar probability on the indicated plane. We use phase transport only where both endpoints are defined.

For $`i\ge3`$ replace the phase functions by fixed cell representatives and approximate those in $`L^1`$ to error $`<\tau`$ by trigonometric polynomials taking values in $`[0,1]`$. First condition on a torus quotient corresponding to a finitely generated free subgroup, then use Fejér smoothing. By the plane marginals and the box estimates, the total average cost is $`O_r(\epsilon+\tau)+o_Z(1)`$ independently of the number of polynomial terms. Fix one frequency $`\xi_i`$ from each polynomial. Given $`\eta`$, integration over the remaining positions vanishes unless $`\xi_i=c_i\xi\ (i\ge3)`$, by eliminating a coordinate and using character orthogonality. The surviving phase is

```math
  e(-\eta((c_1+c_2/b)\xi))
       =e(-c_1\eta(\xi))\,e(-c_2(\eta/b)(\xi)).
```

We may therefore apply (2.5) to the two fixed functions $`F_i(w)e(-c_i\eta(\xi))`$. The multiplier $`b`$ occurs only in transport to the second endpoint. Pass to the limit in the finite sum and reverse the character calculation. The result is the original plane integral (2.3) with the first two $`h_{F_i}`$ averaged over their boxes and the remaining functions replaced by the polynomials. The box averages are within $`\tau+2\epsilon`$ of the cell representatives in $`L^1`$. The result is thus at least $`2\kappa-O_r(\epsilon+\tau)`$, whereas (2.6) bounds it above by $`O_r(\epsilon+\tau)`$. Taking $`\tau,\epsilon`$ sufficiently small before sending $`Z\to\infty`$ gives a contradiction. ∎

## 2.3. Open sets from phase constraints

Put $`h=h_{1_E}`$ and $`S=\{h>0\}`$. Given $`\epsilon>0`$ choose an integer $`K\ge4,\ 1/K<\epsilon`$. In coordinates $`y=1/t`$ use

```math
 g(y,z,\eta)=1_{\{1<y<K\}}\,1_S((1/y,z),\eta),
```

extended by zero off the band. For a finite prime set $`P\supset\{p:p\le2K+4\}`$ specify labels

```math
   \lambda=\big((e_p,u_p)\big)_{p\in P},\quad
   e_p=v_p(z_p)\le B_p,\qquad
   u_p=p^{-e_p}z_p\bmod p^{r_p},\qquad r_p\ge1.
```

Discard points exceeding the caps. The label is readable from $`z\bmod M,\ M=\prod_{p\in P}p^{B_p+r_p}`$. Average $`g`$ in $`z`$ under conditional Haar measure within the label, then on $`\mathbb R\times\Sigma`$ average over shifts $`Z'-Z`$, where $`Z,Z'`$ are independently uniform on the same relatively compact open neighborhood of zero. The resulting $`g_\lambda(y,\eta)`$ is continuous by translation continuity of the convolution density in $`L^1`$. Set

```math
           O_\lambda=\{(y,\eta):1<y<K,\quad g_\lambda(y,\eta)>1-1/(2K)\}.
```

Parameters can be chosen so that

```math
       \Pr_{\widetilde W}\{E,\ \lambda\text{ readable},\
                             (1/t,\eta)\in O_\lambda\}\ge m-2\epsilon. \tag{2.7}
```

Indeed first refine labels without caps by increasing the primes and precision. Conditional expectations converge in $`L^1`$. Then take the finitely many valuation caps large enough and shrink the translation neighborhood. The total error with respect to $`dy\,dz\,d\eta`$ can be made smaller than $`\epsilon/(2K)`$, counting over-cap values as zero. In the open band $`dt=|dy|/y^2`$ and $`E`$ almost surely projects into $`S`$. The threshold therefore costs at most $`\epsilon`$ and truncating the band costs another $`<\epsilon`$. Positive values of $`h`$ need not be close to 1.

**Lemma 4.** Let $`3\le k<K,\ \sigma=(-1,1,\ldots,1)`$. There are no $`k+1`$ labels and points $`(y_i,\eta_i)\in O_{\lambda_i}`$ satisfying simultaneously

```math
 \sum_i \sigma_i y_i=0,\qquad \sum_i \sigma_i\eta_i=0,\qquad
 \sum_i\sigma_i p^{m_p-e_{ip}}u_{ip}^{-1}\equiv0\bmod p^{r_p}
       \quad(p\in P),\quad m_p=\max_i e_{ip}.                          \tag{2.8}
```

Repetitions are allowed.

**Proof.** Draw independent $`Z_i`$ from the preceding neighborhood, indexing cyclically. Shift each $`(y_i,\eta_i)`$ by $`\sigma_i(Z_{i+1}-Z_i)`$ to obtain $`(y'_i,\eta'_i)`$. Both sums are preserved and the individual shift laws are precisely the smoothing law. Given $`Z_0`$, the first $`k`$ consecutive differences come from the remaining variables by invertible successive translations and sign changes. Hence the joint law is absolutely continuous relative to Lebesgue measure on the real hyperplane times Haar measure on the phase plane. Independently generate the $`z_{ip}`$ at each place so that $`\sum_i\sigma_i/z_{ip}=0`$.

* For $`p\in P`$ the congruence modulo $`p`$ forces at least two positions with $`e_{ip}=m_p`$. Reserve one, sample the others by conditional Haar in their labels and solve for the reserved inverse unit. It lies in the correct class and is uniform there since another inverse unit of maximal valuation is uniform in its class and has unit coefficient. Inversion preserves unit Haar measure.
* For $`p\notin P`$ use a common valuation with the original geometric law. Sample inverse units by normalized restriction of additive Haar on the signed zero-sum plane to the unit locus. Equivalently sample the first $`k`$ units independently and solve for the last. It is a nonunit with probability at most $`1/(p-1)`$. Rejecting those samples gives the stated law. Common unit multiplication makes every marginal uniform. Use independence between primes.

Each $`g(y'_i,z_i,\eta'_i)`$ equals 1 with probability greater than $`1-1/(2K)`$, so all equal 1 with positive probability. Let $`p`$ be the first prime $`p\notin P`$ of positive common valuation, which almost surely exists. Partition by $`s=1/p`$ and on the part where all real coordinates are admissible set

```math
 c=(-k,1,\ldots,1),\qquad x_i=(1/y'_i,z_i),\qquad
 x'_i=s|c_i| x_i,\qquad \eta_i''=\eta'_i/(s|c_i|).
```

All $`x'_i`$ are defined and their law is compatible. Conditional on the base the law of $`(\eta_i'')_i`$ is absolutely continuous relative to $`m_c`$ by the joint absolute continuity above and the group isomorphism of the two planes. We have yet to condition on simultaneous success.

Take $`F_i=1_E\circ U_{1/(s|c_i|)}`$ extended by zero. Each genuine table at sufficiently high threshold expands to distinct multipliers $`a_i/(s|c_i|)`$ satisfying the original unit fraction equation. Thus admissibility gives (2.2), and Proposition 3 gives (2.3). Yet the conditional expectations satisfy $`h_{F_i}(x'_i,\eta''_i)=h(x_i,\eta'_i)`$, with strictly positive product on simultaneous success, a contradiction. ∎

## 2.4. Finite certificates

Drop the phase condition in (2.8). For each label take a finite union $`F_\lambda`$ of closed rational intervals in $`(1,K)`$. Require that no tuple $`y_i\in F_{\lambda_i}`$ with $`3\le k<K`$ satisfy all remaining conditions. This test uses only congruences, interval sums and intersections. For integers $`n\le N`$ read $`z=n,\ y=N/n`$. Every forbidden equation with at least three terms on the right would violate the test, since the open band already excludes $`k\ge K`$. The same applies on $`X`$ with $`y=1/t`$.

Take integers $`Y\ge\max P`$ and $`A\ge1`$. For each column head $`b_0`$ retain only $`a\in S_Y,\ a\le A`$. Set $`u=b_0/N,\ c_0=b_0\bmod M`$. Check that $`\lambda(ac_0)`$ is readable and $`1/(a u)\in F_{\lambda(ac_0)}`$. Among passing positions choose a largest subset free of **all two-term tail relations** between distinct denominators, breaking ties lexicographically. Denote the optimum by $`G_F(u,c_0)`$. It is a finite step function with rational breakpoints, bounded by $`A`$ and defined as zero at $`u=0`$. Put

```math
 Q=\frac{d_Y}{\varphi(M)}
           \sum_{c_0\in(\mathbb Z/M)^\times}\int_0^1G_F(u,c_0)\,du.
```

On $`X`$ make the same choice for each head $`x_0`$ in $`B_Y`$ using $`u=t_0,\ c_0=z_0\bmod M`$. Column images are disjoint and measure preserving, so the mass is exactly $`Q`$. For integers put $`P_0=\operatorname{lcm}(M,\prod_{p\le Y}p)`$. Count the breakpoints, 0, 1 and intervening open intervals as $`J_0`$ pieces. On each piece and residue class the count differs by at most 2 from $`N`$ times its length divided by $`P_0`$. Eligible classes are units at all primes $`\le Y`$ and distribute uniformly over $`c_0`$. The density is thus at least $`Q-2P_0J_0A/N`$.

The primitive triples for two-term tails have the form

```math
                   (j_0,j_1,j_2)=(uv,u(u+v),v(u+v)),\qquad
                    1\le u<v,\quad (u,v)=1 .                        \tag{2.9}
```

as follows from the reduced ratio of the two tail denominators and integrality of the head denominator. If $`u,v,u+v`$ are all $`Y`$-smooth, the three positions lie in one column since one can strip the $`Y`$-smooth part from a common root. The other triples require additional deletions.

Either estimate below suffices. For every $`N\ge V`$ we require a set of $`\le DN`$ integers meeting every cross-column triple in $`(N/K,N]`$. In each estimate we may first make $`D`$ arbitrarily small and then choose $`Y`$ sufficiently large.

**First estimate.** By [Howe, Huffman, Kohlmeyer and Kruer, *An Explicit Removal Estimate for Reciprocal-Sum-Free Sets*, v1, Lemma 3.2, Proposition 6.3, (6.7) and §7](https://hexagonmath.org/pdf/2611.00752v1#page=10), for integers $`h\ge1,l\ge0`$ we may take

```math
 V=2^{2h^{80}},\qquad Y\ge2V,\qquad
 D=500000(561/500)^{-l}+2\cdot10^{23}(20/13)^{3l}h^{-7}.
```

First remove irregular integers as in that paper and then one entry per remaining triple with $`v>V`$. Use $`\log N\ge\log V\ge h^{80}`$ to obtain this bound. The triple count applies to any previously selected subset. Triples with $`v\le V`$ necessarily lie in one column.

**Second estimate.** [Appendix A](A-removal.md) proves a coarser bound directly on the upper band. For an integer $`h\ge1`$ set $`T=2^{2h^{400}}`$, require $`h^{400}\ge10^8,\ T\ge2(K+1)`$ and take $`V=1,\ Y\ge(K+1)T,\ D=10^{80}K/h`$. All admissible triples with $`u<T`$ then lie in one column.

We transfer the integer budget to $`X`$ at arbitrarily small extra cost. Fix $`Z>Y`$. For $`u\in(0,1]`$ consider the finite set

```math
                \{a\in S_Z:1/K<au\le1\}.
```

Let $`H_{Y,Z}(u)`$ be the minimum number of points hitting its two-term tail relations whose three positions do not share one $`Y`$-column. Equality of the residual integers after stripping all primes $`\le Y`$ determines whether the column is shared, so a common multiplier has no effect. Choose a minimum cover lexicographically. On each $`[\delta,1]`$ the choice is a finite step function. Restricting any integer cover to each $`Z`$-column gives

```math
    \sum_{\substack{b\le N\\ p\mid b\ \Rightarrow\ p>Z}}
                                  H_{Y,Z}(b/N)\le DN\quad(N\ge V).
```

Keep only $`b/N\ge\delta`$, count with fixed period, let $`N\to\infty`$ and then $`\delta\downarrow0`$ to get $`d_Z\int_0^1H_{Y,Z}(u)\,du\le D`$. Making these choices on $`X`$ at each head in $`B_Z`$ gives a measurable cover of cost at most $`D`$ hitting every triple in the band sharing one $`Z`$-column but crossing $`Y`$-columns.

Given $`\gamma>0`$ take $`Z_0=Y<Z_1<Z_2<\cdots`$ tending to infinity with budgets $`D_j`$ at the respective thresholds satisfying $`D_0=D,\ \sum_{j\ge1}D_j<\gamma`$. Take the union of the preceding covers for consecutive thresholds. Every fixed triple crossing $`Y`$-columns eventually lies in one column and still crosses columns at the preceding level, so it is hit. The total cost is at most $`D+\gamma`$. After taking the supremum for capacity let $`\gamma\downarrow0`$. No measurable cover attaining exactly $`D`$ is needed.

Thus for every finite choice passing the test,

```math
           C_*,\ C_{\rm det}\ \ge Q-D,\qquad
           f(N)/N\ge Q-D-2P_0J_0A/N\quad(N\ge V).                   \tag{2.10}
```

where we also used $`C_{\rm det}\le C_*`$.

## 2.5. Column optimization and phase averaging

With the parameters and open sets of §2.3, fix a budget with $`D<\epsilon`$, then choose $`Y,A`$ so that

```math
                  1-d_Y\sum_{a\in S_Y,\ a\le A}1/a<\epsilon .
```

For $`x_0\in B_Y,\ \eta\in\Sigma`$ temporarily admit positions in the column according to

```math
         a\in S_Y,\quad a\le A,\quad a t_0\le1,\quad
                (1/(a t_0),\eta/a)\in O_{\lambda(a z_0)} .
```

Continue to discard over-cap positions. Forbid only two-term tail relations within the column and denote the optimum by $`G(x_0,\eta)`$. It is lower semicontinuous in $`\eta`$ since reaching any positive integer requires a finite union of finite intersections of open conditions. Given $`x_0,\eta`$ sample a common root in $`\widetilde W`$. Read the entire column. Positions selected by $`E`$ and meeting the conditions almost surely avoid two-term tail relations, hence number at most $`G`$. Changing variables by the measure-preserving map at each position and using (2.7) gives

```math
       \int_{B_Y}\int_\Sigma G(x_0,\eta)\,d\eta\,d\mu(x_0)
                                                    \ge m-3\epsilon . \tag{2.11}
```

Choose a basis of $`\mathcal V`$ indexed by $`J`$. For $`\alpha\in\mathbb R^J`$ write $`\iota(\alpha)(q)=\sum q_j\alpha_j\bmod1`$. Use one $`\alpha`$ for all columns and put

```math
                 F_\lambda^\alpha=\{y:(y,\iota(y\alpha))\in O_\lambda\}.
```

This is open and passes the long-relation test of §2.4 since the real equality implies the phase equality. The column optimum is exactly $`G(x_0,\iota(\alpha/t_0))`$. Choose the $`\alpha_j`$ independently and uniformly on $`[0,R]`$. For any fixed $`t_0>0`$ the law of $`\iota(\alpha/t_0)`$ converges weakly to Haar as the range grows. Each nonzero character reads finitely many coordinates and at least one factor has integral tending to zero. Character sums are dense in continuous functions. By lower semicontinuity, Fatou's lemma and (2.11), some fixed $`\alpha`$ gives integrated optimum at least $`m-4\epsilon`$. The trivial group needs no limit.

Exhaust each open set from within by increasing finite unions of closed rational intervals. The long-relation test persists and finite column optima increase to the original optima. Hence some finite $`F`$ passes the test with $`Q\ge m-5\epsilon`$. The choice of $`\alpha`$ proves existence and need not enter certificate verification.

**Conclusion.** Assuming Inputs A and B, (1.3), (2.10) and $`m=C_*`$ give

```math
  C_*\le\sup(Q-D)\le\min(C_{\rm det},\liminf f(N)/N)
       \le\max(C_{\rm det},\limsup f(N)/N)\le C_* .
```

For a positive rational $`\tau`$ enumerate rational upper and lower certificates in parallel until $`B(Z,L)-(Q-D)<\tau/2`$. Choose $`N_0\ge V`$ with $`(2^{\pi(Z)} b+2P_0J_0A)/N_0<\tau/2`$. Enlarge the interval at each end by the corresponding error to obtain a closed rational interval of length $`<\tau`$ containing the limit and every density for $`N\ge N_0`$. Optimization only requires enumerating finite subsets and their finitely many relations. The equality ensures termination without extracting numerical rates from the uncountable systems below.

---

[Previous · 1](01-base.md) · [Contents](README.md) · [Next · 3](03-systems.md)
