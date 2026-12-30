# 22. A nonzero moment forces rational labels of small height

We prove (21.5) of [§21.3](21-homogeneous.md). Valuations always use the actual $`\lambda_p`$. The specified reciprocal weights apply only to additional prime draws. We use the prime number theorem in windows of fixed relative width, Mertens' estimate for sums of reciprocals of primes, and geometric sums. The first two estimates also follow by partial summation from the quantitative prime number theorem.

## 22.1. Bins and a tree with shared primes

**Lemma 45.** Fix an arbitrarily small $`0<\epsilon<.005`$ and a sufficiently large integer $`A`$ with $`e^A>M_0`$. For all sufficiently large integers $`T`$ there is a sampling subprobability of mass at least $`1-\epsilon`$ producing a scale $`u_0\ge1`$ and positive integers $`u_1,\ldots,u_L`$ and $`D_0`$, with constants $`C>2,\ 0<c\le1`$ independent of $`T`$, such that
```math
  L=\lfloor cT\rfloor,\quad
  0\le\log(u_l/u_0)\le\epsilon,\quad u_l\mid D_0,\quad
  \log u_0,\log u_l,\log D_0\le CT .
```
Each $`u_l`$ has prime factors only in $`e^A\le p<e^T`$, and its valuation subprobability there is dominated by the original geometric product. Moreover,
```math
                \sum_l e_l D_0/u_l\ne0\quad
          (e_l\in\{-1,0,1\},\ (e_l)_l\ne0).                        \tag{22.1}
```

**Proof.** For $`A\le n<T`$ split $`[n,n+1)`$ into $`n^2`$ equal bins and assign primes by $`\log p`$. First use the original valuation product to activate bins containing a prime with $`v_p\ge1`$. We can discard arbitrarily little mass in total to exclude the following events.

* Some $`v_p\ge2`$, two active primes in one bin, or fewer than $`e^{n/2}`$ primes in an active bin. Counting integers bounds the reciprocal prime sum in one bin by $`O(n^{-2}+e^{-n})`$, and the sum in the whole layer is $`O(1/n)`$. The three losses are respectively $`O_B(e^{-A})`$, $`O_B(\sum_{n\ge A}n^{-3})`$ and $`O_B(\sum_{n\ge A}n^2 e^{-n/2})`$.
* The total width of the active bins exceeds $`\epsilon`$ or the sum of their left endpoints exceeds $`C_0T`$. The expectations are $`O_B(\sum_{n\ge A}n^{-3})`$ and $`O_B(T)`$ respectively. Choose large $`A,C_0`$ and apply Markov's inequality.

Number the active bins $`1,\ldots,J`$ in decreasing order, with corresponding integer parts $`n_j`$. Choose $`0<\kappa<b`$ and fix an integer $`k`$ with $`\kappa\log k>1`$. At arbitrarily small further cost we can arrange
```math
                      k^J\ge c_0 T,\qquad
                      k^{j-1}n_j\ge c_0 T\quad(1\le j\le J)           \tag{22.2}
```
simultaneously for a fixed $`c_0>0`$. Indeed, for each positive integer $`l`$ with $`l\le\log(T/A)`$ the number of active primes satisfying $`Te^{-l}\le\log p<T`$ is a sum of independent Bernoulli variables with mean at least $`bl-O_b(1)`$. Choose $`s>0`$ with $`b(1-e^{-s})>\kappa s`$. The negative exponential moment bounds the probability of fewer than $`\kappa l`$ by $`O_{b,\kappa}(e^{-c_1l})`$. Require success simultaneously for all $`l\ge l_0`$ in this range, with $`l_0`$ sufficiently large. The largest $`l`$ gives the first bound. At the largest $`l`$ satisfying $`Te^{-l}>n_j+1`$ we have $`j-1\ge\kappa l,\ n_j\gg Te^{-l}`$ if $`l\ge l_0`$, and otherwise $`n_j\gg_{l_0}T`$. This gives the second bound. The retention rule itself checks only bin indices, activation counts and (22.2). It uses no cutoff from these $`l`$ to select positions within a bin.

Given the retained bin indices, the chosen primes are independent across bins. Within a bin the weights are proportional to $`\lambda_p/p`$, the mass ratio of valuation one to valuation zero. A single atom has mass at most $`(B/b)e^{1-n_j/2}`$. At each level $`j`$ independently draw $`k`$ candidates with replacement. All nodes at that depth **share** these candidates. Take $`u_0`$ to be the exponential of the sum of left endpoints and $`D_0`$ the product of all candidates. The width and endpoint bounds give the size bounds for sufficiently large $`C`$.

On a $`k`$-ary tree preassign $`L`$ leaves according to the bin indices. Split as evenly as possible at each level, giving one extra leaf to each of the first children until the remainder is exhausted, and recurse. For sufficiently small $`c`$, (22.2) ensures enough leaves, and each node immediately before the choice at depth $`j`$ has at most
```math
                         \lceil L/k^{j-1}\rceil\le n_j/10
```
leaves. For each leaf multiply the candidates along its path to form $`u_l`$. Each preassigned leaf thus has the original conditional valuation marginal.

Exclude signed relations among reciprocals from the bottom up. Fix the deeper candidates. If the child subtrees have no relation, a nonempty relation requires $`\sum_{h=1}^k a_h/p_{j,h}=0`$ with at least one $`a_h\ne0`$. Given the remaining candidates, at most one value of this $`p_{j,h}`$ works. The failure probability at a node is at most $`3^{n_j/10}(B/b)e^{1-n_j/2}`$. At each depth there are at most two leaf counts. Subtrees of equal leaf count have identical shape and, after removing the common prefix, identical relation events. Thus the total cost is at most
```math
                   2(B/b)\sum_{n\ge A} n^2 3^{n/10}e^{1-n/2}.
```
This sum can be arbitrarily small. After removing failures each single leaf remains dominated by the original product law. Adding the discarded masses proves the lemma. ∎

## 22.2. Rows of genuine points and a reference point

**Proposition 46.** Under the normalized restriction of [§21.3](21-homogeneous.md), (21.5) holds.

**Proof.** Choose $`\epsilon<\min(.005,\gamma/100)`$ and fix the constants of Lemma 45. Set
```math
     C'=6C+60,\qquad V>1000C',\qquad U=5V,\qquad
                  Z=e^{VT}.
```
We also choose a small $`0<\sigma<.1`$ and a large integer $`m`$ by the fixed inequalities in §22.4 before letting $`T\to\infty`$. Independent and conditional draws of primes below use normalized reciprocal weights on their respective intervals.

* Draw $`m`$ independent primes $`P_i`$ with $`\log P_i\in[UT,(U+\sigma)T]`$. Discard repetitions at cost $`o(1)`$.
* Given the tree data draw a shared $`q`$ with logarithm between $`UT-\log u_0-3\sigma T`$ and $`UT-\log u_0-2\sigma T`$. Given these data draw the $`b_i`$ independently subject to $`-3\epsilon\le\log(q b_i u_0/P_i)\le-2\epsilon`$. Thus $`e^{\sigma T}<b_i<e^{4\sigma T}`$.
* Independently draw $`P_0`$ with $`\log P_0\in[(C+2)T,(C+3)T]`$. Draw $`b_0`$ subject to $`-3\epsilon\le\log(b_0u_0/P_0)\le-2\epsilon`$, so $`e^T<b_0<e^{(C+3)T}`$.

Each $`b_i`$ window has fixed relative width. Its reciprocal prime sum is $`\asymp 1/T`$ uniformly over all allowed preceding data, with constants depending on the fixed parameters. All other pools have reciprocal sums bounded below by fixed positive constants.

For the root $`x_*`$ take uniform time on $`[\epsilon,1]`$ and independent Haar units. Initially set valuations to zero on $`[e^A,e^{(C+5)T})`$. On $`[e^{(C+5)T},Z]`$ take the original geometric product conditioned on exactly one prime of valuation one in each of $`\mathcal L_1,\mathcal L_2`$ and all other valuations in this range zero. This event has probability bounded below by a positive constant, by $`\prod(1-\lambda_p/p)`$ over the full range and $`\sum\lambda_\ell/\ell`$ in each band. Use the original law elsewhere. Finally insert $`P_0,P_1,\ldots,P_m`$ once each. Discard samples for which the logarithm of the valuation product over $`p<e^A`$ exceeds $`.01VT`$, at cost $`o(1)`$. Let $`\mathcal G`$ denote all retention conditions including those on the tree. Put
```math
            x_{il}=(q b_i u_l/P_i)x_*,\qquad
            x_\circ=(b_0u_1/P_0)x_*
                   \quad(1\le i\le m,\ 1\le l\le L).                \tag{22.3}
```
All multipliers lie in $`[e^{-4\epsilon},e^{-\epsilon}]`$ and are legal. The reference point $`x_\circ`$ has no insertion of $`q`$. The two band primes contribute a quantity in $`[.65VT,.69VT]`$ to $`\log n_Z(x_\circ)`$. The smaller factors add at most $`(2C+3)T+.01VT`$ and time adds $`O_\epsilon(1)`$ to the logarithm of the ratio, so $`J_Z(x_\circ)\ge1`$.

## 22.3. Densities at one endpoint and at the reference point

Each retained subprobability of $`x_{il}`$ has uniformly bounded density in $`L^2`$ relative to $`\mu_\lambda`$. The same holds for $`(x_\circ,q)`$ relative to the product of $`\mu_\lambda`$ and the independent normalized reciprocal law on
$`e^{(U-C')T}<q<e^{UT}`$.

For $`x_{il}`$, given the tree, first dominate the transformed time and units by a constant times Lebesgue measure on the full time interval and independent Haar measure on the units, uniformly in the multiplier. Sum out $`P_i`$, which cancels at this endpoint. For fixed $`q,b_i,u_0`$, the prime $`P_i`$ lies in a fixed-ratio interval of reciprocal sum $`O(1/T)`$, compensating for the short window in the choice of $`b_i`$. Thus the joint mass of the additional primes is bounded above by
```math
                     O(1)/(q b_i P_0\!\!\prod_{j\ne i,\ j\ge1}P_j).
```
For $`x_\circ`$ sum out $`P_0`$ and the unused $`b_i`$ to obtain $`O(1)/(b_0 q\prod_{j\ge1}P_j)`$. The conditional density of $`q`$ relative to the stated large pool is bounded.

On dropping the joint constraints among the specified primes, one tree leaf is dominated by the original product over its entire range. Setting all valuations in $`[e^T,e^{(C+5)T})`$ to zero and imposing the two-band condition above costs only a bounded factor relative to the original law. Inserting a prime $`j`$ times gives density $`(p/\lambda_p)^j1_{\{v_p\ge j\}}`$. Summing over insertions and cancelling reciprocal weights bounds the density by
```math
                O(1)\left(1+\sum_{e^{\sigma T}<p\le e^{(U+1)T}}
                                                   1_{\{p\mid z\}}\right)^{m+2}.
```
The reciprocal sum in this range is bounded, so the count has uniformly bounded moments of each fixed order. Time scaling gives bounded density and units remain independent Haar, proving both $`L^2`$ bounds. Higher divisibility already accounts for a collision between $`b_i`$ and a leaf factor.

Let $`f_0(x)=\int f(x,\psi)\,d\nu_x(\psi)`$. We claim
```math
             \liminf_T\min_{i,l}\mathbb E[1_{\mathcal G}f_0(x_{il})]
                                                     \ge\gamma-15\epsilon .    \tag{22.4}
```
First take any test bounded in absolute value by one on a fixed cylinder of time and small modulus. Restricting and rescaling time changes the original time law by at most $`5\epsilon`$ in total variation even given all multipliers. Eventually the valuations read by this modulus involve only the untouched small primes and one leaf. The single-leaf law is dominated by the original law with missing mass at most $`\epsilon+o(1)`$. Units may be resampled. Thus the error for a fixed cylinder test is at most $`12\epsilon+o(1)`$. After fixing all parameters, approximate $`f_0`$ by these tests using the uniform $`L^2`$ bound. Equation (21.4) gives (22.4).

## 22.4. A simultaneous estimate for all large labels

At the root draw $`\psi=(r,w)`$ from the conditional kernel. For each fixed $`T`$ the root law is absolutely continuous, so homogeneous transport applies at the actual multipliers. Put
```math
 D_i=q b_i D_0,\qquad D_*=q D_0\prod_{i=1}^m b_i,\qquad
 D_{il}=q b_i u_l,\qquad W=w\bmod D_*,\quad0\le W<D_* .
```
The first character at $`x_{il}`$ is $`e(P_i(r+W)/D_{il})`$. Write
```math
             Z_{il}=\Re\big(F(x_{il})e(P_i(r+W)/D_{il})\big).
```
Fix $`0<\zeta<\gamma/20`$. Since $`P_i/D_{il}\le e^{4\epsilon}`$, approximate $`r`$ on a fixed finite grid at cost $`\le\zeta`$ per term. We prove
```math
          \Pr\left(\mathcal G,\ h_q(w)>e^{(C+4)T},\
                      \frac1{mL}\sum_{i,l} Z_{il}>2\zeta\right)=o(1). \tag{22.5}
```
The phase may depend on the entire sample, so the rows cannot be assumed independent given the phase.

For an upper bound on the event, first relax the exclusions of repetitions and excessive small-prime products. Then fix the tree, $`q,P_0,b_0`$, root time and the root residue modulo $`M_0`$. This residue depends on small-prime valuations and units. Eventually every inserted prime is a unit modulo $`M_0`$. Given the large-prime data, multiplying small-prime units by fixed units preserves Haar measure and the small-prime valuations are unchanged. Thus the small-modulus residue is independent of the large-prime draws and **has its original marginal law**, which need not be uniform. Retaining the cutoff on the small-prime product could bias the valuations.

Expand the joint mass of $`(P_i,b_i)`$ by $`b_i`$. For fixed $`b_i`$ the window for $`P_i`$ is
```math
 [e^{2\epsilon}N_i,e^{3\epsilon}N_i]\cap[e^{UT},e^{(U+\sigma)T}],
                       \qquad N_i=q b_i u_0.
```
For any nonnegative quantity in this row, its weighted sum over $`P_i`$ is bounded by applying the summation operator
```math
             \frac{O(T)}{b_i}\frac1{N_i}\sum_{P_i\text{ integer in the window}}    \tag{22.6}
```
Keep only unit classes modulo $`M_0`$, evaluating $`F`$ by root time and multiplication by rational units modulo $`M_0`$. We evaluate phases first at fixed $`W`$ and a grid real part, so no root kernel at composite integers is needed. Summing $`1/b_i`$ costs a bounded factor per row.

For each $`W`$ whose residue $`W\bmod q`$ meets the large-height condition in (22.5), and each grid value $`r'`$, consider
```math
           a=\sum_l e_lD_0/u_l,\quad e_l\in\{-1,0,1\},\quad
           (e_l)_l\ne0 .
```
By (22.1), $`0<|a|\le L e^{CT}`$, hence $`q>|M_0 a|`$. We have
```math
             \left\|M_0a(r'+W)/D_i\right\|_{\mathbb R/\mathbb Z}
                                      \ge e^{(C+3)T}/D_i .
```
Otherwise some integer $`h=M_0aW-jD_i`$ satisfies $`|h|\le e^{(C+3)T}+|M_0a|`$ and $`W\equiv h/(M_0a)\bmod q`$, contradicting the height condition. On any fixed progression modulo $`M_0`$ and any subinterval of the window, the geometric sum gives
```math
        N_i^{-1}\left|\sum_{P_i}e(P_i a(r'+W)/D_i)\right|
                 \ll D_i N_i^{-1}e^{-(C+3)T}\le e^{-3T}O(1).
```

On each progression the functions $`F(x_{il})`$ together partition the window into only $`O_F(L)`$ intervals, since the time at each point is monotone in $`P_i`$. Write $`Z'_{il}`$ for the version using $`r'`$. For $`0<t\le1`$ use $`\exp(tZ'_{il})\le\cosh t+Z'_{il}\sinh t`$. On expanding the product over a row, every nonconstant term corresponds to one of the signed combinations above. The sum of absolute coefficients is at most $`e^{tL}`$. Hence
```math
      N_i^{-1}\sum_{P_i}\exp(t\sum_l Z'_{il})
                \ll e^{t^2 L/2}+O_{F,M_0}(L)e^{tL-3T}.
```
Take $`t=\zeta`$. With all $`b_i`$ and the grid value fixed, multiply the $`m`$ integer sums. Apply exponential Markov and (22.6), taking a union bound or summing over all $`W`$, grid points and $`b_i`$. The probability in (22.5) is at most
```math
        O_{\rm fixed}(T^m)\exp\big((U+C+4m\sigma)T-\zeta^2mL/2\big).
```
Here $`\log D_*\le(U+C+4m\sigma)T`$ and an original average $`>2\zeta`$ gives a grid average $`>\zeta`$. First take $`4\sigma<\zeta^2c/8`$ and then $`m`$ such that $`U+C<\zeta^2cm/8`$. This proves (22.5), allowing both $`W,r`$ to vary with the actual primes in the rows.

## 22.5. Transfer to the reference point

Given the sampling data, integrating each term in the root phase gives $`f_0(x_{il})`$. By (22.4), (22.5) and the upper bound one on each term, the lower limit of the probability of retention with $`h_q(w)\le e^{(C+4)T}`$ at the root is at least $`\gamma-15\epsilon-2\zeta>0`$. Put $`D=b_0u_1`$. The reference phase is $`P_0\psi/D`$, with standard representative $`(r',w')`$ satisfying
```math
            h=P_0r-Dr'\in\mathbb Z,\quad |h|\le P_0+D,\qquad
            w'=(P_0 w+h)/D .
```
Indeed, $`D(r',w')`$ and $`P_0(r,w)`$ represent the same phase and their finite parts are integral. If $`w_q\equiv a'/b'\bmod q`$ is the small-height representative just obtained, then
```math
                          w'_q\equiv(P_0a'+b'h)/(b'D)\bmod q .
```
Since $`q\nmid D`$, this is well defined. Numerator and denominator each have absolute value at most $`e^{C'T}`$, which is less than $`Z^{.005}`$.

Given all the sampling data the reference phase still has law $`\nu_{x_\circ}`$. The density bound for $`(x_\circ,q)`$ in §22.3 and Cauchy–Schwarz show that under the product of $`\Lambda`$ with an independent large-pool draw of $`q`$, the probability of small height and $`J_Z\ge1`$ still has positive lower limit. For each sufficiently large $`T`$ choose one fixed $`q`$ from this pool. Throughout the pool $`q\ge Z^4`$. This proves (21.5) and Proposition 46. ∎

---

[21](21-homogeneous.md) ← [Contents](README.md) → [23](23-bilinear.md)
