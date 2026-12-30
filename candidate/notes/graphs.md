# Private marks, characters and vertical relations

[Supplements](README.md) · [Experiment](experiment.md) · [Joint fitting](joint.md)

## 1. Comparing the two private laws

Start with the full positionwise separated formula on the **integer equation**. Remove hit indicators where justified, integrate the genuine root and cancel common dilations first. Only for the resulting bounded separated expressions draw $`A_0,\ldots,A_3,E_*`$ independently from their respective marginals, allowing repeated witnesses. For the old subprobability relative to the new law, the density $`r`$ has

```math
 \|r-1\|_2^2\ll\sum_{p>P_0}p^{-2}.
```

Indeed the empty-state density is $`1+O(p^{-2})`$, the single-hit density $`1+O(1/p)`$, and multiple hits have new probability $`O(p^{-2})`$ and old probability zero. Thus the local second moment is $`1+O(p^{-2})`$. Witness collisions have the same summed error order. Multiplication of this variation bound by $`Q`$ would be insufficient.

Fix $`K`$ and the main marks. With $`g=\gcd_i A_i`$, $`k_i=b_iU_iA_i/g`$, $`B_i^*=Q/(A_iU_i)`$, the uncolored weight satisfies

```math
 {\cal G}=Q\sum_{\sum k_i m_i=0}\prod_iw_i(m_i)
 \ll_{\rm box} g F(W\prod A_i)+o_H(1),
 \qquad F(n)=\prod_{p\mid n}(1+C_0/p).
```

The row $`k`$ is primitive since a main prime is absent from two positions and private primes avoid both the main block and the coefficients. Three free entries determine the root. Integrality at $`|k_0|`$ has density exactly $`1/|k_0|`$, by primitivity at each of its primes. Elsewhere omit nonvanishing restrictions at fixed bad primes and marks. At the remaining primes four distinct zero planes give success probability $`1-4/p+O(p^{-2})`$. Use the [even-order sieve](experiment.md) to get density $`\ll F(W\prod A_i)/(|k_0|H^4)`$ plus the box error. The private product may be taken $`\le T`$ since the pool is chosen first. With modulus $`O_{\rm box}(T^6)`$ and sides $`\gg_{\rm box} T^{R-6}`$ the same sufficiently large $`R`$ absorbs the extra $`H^4T^6`$. Multiply by $`Q\prod_i(CH/B_i^*)\prod_{j>0}B_j^*`$ and use $`Q/(B_0^*|k_0|)=g/|b_0|`$.

The probability of all four private low marks is $`O(p^{-4})`$ and that of any mark $`O(p^{-1})`$. Thus $`g^2F(\prod A_i)^2`$ has expectation bounded by a product of $`1+O(p^{-2})`$, including the analogous four-witness collision contribution. Domination by the original main marking law bounds $`\mathbb E F(W)^2`$. For any separated sum of modulus at most $`\mathcal G`$, Cauchy–Schwarz now permits the change of law at cost

```math
 O_{\rm box}\left((\sum_{p>P_0}p^{-2})^{1/2}\right)+o_H(1).
```

On collisions extend only the separated expression. This argument neither produces a new root there nor permits a change of law inside the original two-point transport.

## 2. Reducing to one position

Given common independent parameters $`\zeta`$, possibly including $`E_*`$, set

```math
 F_i(t)=\mathbb E_{A_i}\sum_m w_i(m) f_i(A_i,m)e(t A_i m),\qquad B=Q/U_i .
```

Allow dependence on $`K,\zeta`$ and edges missing $`i`$. Average over $`A_i`$ before taking the modulus. The [mixed square sieve](arcs.md) gives a bounded sum of the $`5/2`$ powers of the suprema on the mesh $`1/B`$. Indeed collect $`n=A_i m`$ and majorize by $`C\mathbb E[A_i1_{A_i\mid n}\mathcal B(n/A_i)]/B`$. If the initial sieve majorant has frequency coefficients $`\ll_\epsilon d^{-1+\epsilon}`$, replacing it by $`a1_{a\mid n}\mathcal B(n/a)`$ gives a reduced denominator $`q`$ from $`d=q/(a,q)`$. Multiply by $`\Pr(q/d\mid A_i)\ll_\epsilon(q/d)^{-1+\epsilon}`$ and sum over $`d\mid q`$ to get $`\ll_\epsilon q^{-1+3\epsilon}`$. Apply the shift argument of the experiment with $`h_i=b_iU_i`$. The zero shift costs $`\ll\mathbb E\|F_i\|_\infty^{3/2}`$ and nonzero shifts $`\ll P^{-1/10}`$. Thus it suffices at one position to prove

```math
 \sup_{K,U_i}\int\|F_i\|_\infty\,d\zeta\longrightarrow0. \tag{1}
```

The integral in external parameters comes after fixing $`K,U_i`$. For $`E_*`$ one may first work on each good realization then use bounded convergence. The same estimate with the uncolored majorant gives $`\sup_k\lambda_B^{*4}(k)\ll1/B`$.

## 3. Reference measure and a multiplicative color

Fix $`P_0`$ and suppose that (1) fails along $`T_0\to\infty`$ with arbitrarily large subsequent main parameters. Write $`A=A_i`$, $`z=x/X`$, $`t=Axy/B`$. Strip off the congruence and second box shape, using weight $`(\log y)Ax/B`$ and restricting $`t`$ to a positive open interval compactly containing the support. The removed factor is

```math
 1_{U_i n\equiv a_i\bmod q_*}\psi_i(t/(\tau_i z))/(\tau_i z).
```

The prime number theorem gives the reference limit $`dt\,\psi_i(z)dz`$ times the product of binary coordinates $`p>P_0`$ of activation probabilities $`q_p=1/(6(p+1))`$. Use only multipliers $`s,r`$ supported on the active input primes $`p>P_0`$, excluding the frozen finite set and, in the split test, the output half. For fixed dilation $`s`$ with binary source and target and legal real time, ultimately only $`A\mapsto sA`$ changes. The primes $`x,y`$, box $`X`$ and private witness stay fixed. The reference weight ratio is exactly $`s`$ times the Bernoulli change of variables. Keep a bit for each such positive rational $`r`$ recording whether $`rn`$ is integral and good. The bit for 1 has positive mass before conditioning. Dilation by $`s`$ reads the old $`rs`$ bit. Finite cylinders and interior continuous time tests pass this equality to the limit. The active base is ergodic by the prime pairing argument of [§1.3](../book/01-base.md) with real time alone. This holds almost surely for a fair independent half of the input primes too, since deviations from positive proportions in a prescribed countable family of geometric interval sequences have summable Chebyshev bounds along each sequence.

For a nonpretentious multiplicative color $`\chi(n)`$, resolve the fixed congruence into finitely many frequency shifts. A positive proportion of $`A`$ must have a large bilinear box. The one-peak estimate places the frequency $`\beta`$ within $`O(1/B)`$ of a rational of denominator dividing $`dA`$, $`d=O(1)`$. Two such $`A,A'`$ can be taken with bounded gcd since independently shared large primes have summable probabilities and the small exponents are bounded. Fraction spacing forces the same fraction. Pass to $`\beta=b+u_B/B`$ with $`b`$ fixed rational and $`u_B`$ convergent.

Retain the conditional first moment of $`\chi(n)`$ jointly with the residue of $`n`$ modulo the denominator of $`b`$. Some residue component is nonzero. Freeze the excluded finite primes and $`z`$. Simultaneously diagonalizing the permutation action of the finite unit group gives an eigenfunction for $`\chi(s)\delta(s)`$ with $`\delta`$ a character of fixed modulus. Extend to all times. Comparing the ratio at $`t`$ and $`rt`$ by ergodicity separates a factor $`t^{i\tau}`$. The remaining unit phase is close in $`L^2`$ to a finite cylinder. Resampling any sufficiently remote finite block therefore gives a ratio with expectation close to one, uniformly in the block. But the expectation equals

```math
 \prod_p\left(1-q_p(1-q_p)|1-\chi(p)\delta(p)p^{-i\tau}|^2\right)
```

over the resampled primes. The weighted sum of the squared differences with weights $`1/p`$ must converge, contradicting nonpretentiousness.

## 4. A finite vertical relation lemma

Here we give the combinatorial step for arbitrary discrete abelian label groups $`V`$. Compare [the dense graph argument in Zhao, Theorem 7.13.6](https://ocw.mit.edu/courses/18-225-graph-theory-and-additive-combinatorics-fall-2023/mit18_225_f23_lec_full.pdf#page=282) and [Petridis, Proposition 2.1](https://arxiv.org/pdf/1101.3507#page=5).

Suppose a positive finitely supported measure $`\mu`$ of bounded mass on $`\mathbb Z\oplus V`$ has first coordinates in $`[cB,CB]`$, with $`0<c<C`$ fixed. Suppose $`\sigma=\mu^{*4}`$ has

```math
 \sup_n\sum_z\sigma(n,z)\ll B^{-1},\qquad
 \|\sigma*\sigma\|_2^2\gg B^{-1}.
```

Dropping points of weight below $`\tau/B`$ in $`\sigma`$ loses at most $`4\tau\|\sigma\|_1^3/B`$ in energy because three points determine the fourth. For small fixed $`\tau`$ the surviving set $`S`$ has $`N\asymp B`$ points, boundedly many per column, and additive energy $`\gg B^3`$. For small fixed $`\delta`$, sums with at least $`\delta N`$ representations form a set $`P`$ of size $`\le N/\delta`$ supporting a bipartite graph on two copies of $`S`$ of density at least $`\delta`$. For the neighborhood $`U`$ of a uniform right vertex the expected size is at least $`\delta N`$ and the expected number of ordered pairs with fewer than $`\eta N`$ common neighbors is at most $`\eta N^2`$. With probability at least $`\delta/2`$ the size is at least $`\delta N/2`$. Take $`\eta`$ small to get such a $`U`$ with at most $`|U|^2/16`$ bad pairs. Remove vertices with over $`|U|/4`$ bad neighbors. For any two remaining vertices $`x,y\in D`$ at least $`|U|/2`$ intermediate $`z`$ give two good pairs. Thus $`x-y=(x+b)-(z+b)+(z+d)-(y+d)`$ has $`\gg N^3`$ representations from $`P^4`$, recoverable for fixed $`x,y`$. This gives $`|D-D|\ll N`$ and $`|D|\gg N`$.

Choose nonempty $`X\subset D`$ minimizing $`\kappa=|X-D|/|X|=O(1)`$. Then $`|C'+X-D|\le\kappa|C'+X|`$ for finite $`C'`$. Indeed if $`h+X_0`$ is the part of a new translate already covered, $`h+X_0-D`$ is already present too. The gain is at most $`|X-D|-|X_0-D|\le\kappa(|X|-|X_0|)`$. Iteration and $`|mD-lD|\,|X|\le|mD-X|\,|X-lD|`$ bound every fixed sum and difference by $`O_{m,l}(B)`$. For the latter inequality fix one representation per difference and insert any point of $`X`$.

Since $`\sigma(D)\gg1`$, fix a sum $`t`$ of three summands giving $`\mu(A)\gg1`$ for $`A=D-t`$. Keep this entire translate so its projection $`U_0`$ still has $`\gg B`$ points. Set $`A_0=A\cup(-A)\cup\{0\}`$, $`M=\max_{n\in U_0}|n|\asymp B`$, $`g=\gcd U_0`$. Some bounded $`k`$ gives a lift in $`kA_0`$ for every multiple of $`g`$ in $`[-M,M]`$. Indeed modulo $`M`$ the symmetric projection has size $`\gg M`$ and generates $`g\mathbb Z/M\mathbb Z`$. On a shortest path in its Cayley graph, the closed one-neighborhoods of every third vertex are disjoint. The diameter is bounded. Correct a lift by adding or subtracting a bounded number of copies of $`M`$.

Put $`F_B=\{w:(0,w)\in(2k+1)A_0\}`$. Adding this vertical set to $`\gg B`$ distinct columns gives distinct points in $`(2k+2)A_0`$, so $`|F_B|`$ is bounded. Whenever $`h`$ elements of $`A_0`$ have first coordinates summing to zero, their vertical sum lies in $`hF_B`$. Order the terms by alternating against the sign of the current partial sum, staying in $`[-M,M]`$. Lift each partial sum, using zero at both ends. Subtract each new lift from the previous lift plus the current term and telescope.

Two consequences will be used.

* For labels in a vector space, a single lift of $`g`$ in the integer span and the bounded set $`F_B`$ span all labels of the positive-mass set $`A=D-t`$ over the field. This avoids division by $`g`$ in positive characteristic.
* Pad $`F_B`$ with zeros to a fixed length $`d`$. Pass to a subsequence on which the image of each element of $`\mathbb Z^d`$ either stabilizes or escapes every finite set. The stabilizing combinations form a finitely generated subgroup. In integer-valued graphs the limiting map is bounded linearly in the coefficient norm by extending from a lattice basis on the real span. In a discrete torsion group its image is finite.

## 5. Additive graphs

Write $`a_\infty(s),a_p(s)`$ for the additive coefficients of one rational direction. For fixed $`s`$, only finitely many $`a_p(s)`$ are nonintegral and the primes with $`a_p(s)\notin p\mathbb Z_p`$ have summable reciprocals. These are the conditions for almost sure legitimacy after division by the root coordinates, by independence and Borel–Cantelli. Call a prime set sparse if its reciprocal sum is finite. Write $`A_{pq}=a_p(q)`$. The weak conditions on a direction are as follows.

* For some real $`c`$, $`\sum_p\min(1,|a_\infty(p)-c\log p|^2)/p<\infty`$. At each fixed finite place the coefficients lie in a fixed ball outside sparse input columns.
* Off the diagonal, entries are integral outside finitely many rows and sparse columns.
* Deleting sparse rows and sparse columns leaves $`\sum 1/(pq)<\infty`$ over off-diagonal entries outside $`p\mathbb Z_p`$.

The strong conditions also require a sparse set of nonintegral diagonal entries. Both define rational subspaces, since multiplying by a fixed rational changes valuations at only finitely many rows.

Use graph labels $`t a_\infty(n)`$ at the real place, $`n a_\ell(n)`$ at a fixed place modulo a fixed ball, and the vector

```math
 (n a_p(n)\bmod p^{e_p}\mathbb Z_p)_{P_0<p\le T_0^\xi},
 \qquad e_p=0\quad\text{or}\quad 1_{p\mid E_*}
```

for multiple places. Extend $`E_*`$ to the infinite low-prime product before taking subsequences. For almost every realization every fixed rational multiplier has finite output support modulo these balls by the two legitimacy conditions.

If the graph-character integral violates (1), a Lipschitz bound $`O(B)`$ in circle frequency gives an integrated sixteenth moment $`\gg1/B`$. At the real place majorize the parameter window by a scaled squared sinc, at a fixed finite place use a large ball, and for discrete labels use dual Haar. The resulting eight-against-eight vertical differences lie in a bounded real band, a fixed ball, or the zero class respectively. Round the real graph to integers. The finitely many possible differences are bounded by the zero-difference energy by Cauchy–Schwarz. Thus the measure on the integers and graph labels satisfies §4, using the uncolored fourfold bound of §2.

For a fixed $`s=d'/f'>0`$ with $`n,sn`$ both good, subtract $`f'`$ copies of the second point from $`d'`$ copies of the first. The vertical difference is $`-d't a_\infty(s)+O(d'+f')`$ or $`-d'n a_p(s)`$ modulo the prescribed ball. Each fixed $`s`$ gives values in a fixed finite set by rounding, bounded order or the preceding almost sure finite-support property. Eventually only stabilizing combinations contribute. The ratio $`s`$ lies in a compact positive range. Thus in the real case $`|a_\infty(s)|=O(1)`$ with bound independent of $`s`$. At a fixed place $`\ell\le P_0`$ both inputs are units and we can divide by $`d'n`$. In the multiple-place case randomly partition primes into input and output halves and use multipliers supported on the input half. At an output prime require $`v_p(n)=0`$, and in the second test also $`e_p=1`$. Only there divide by $`d'n`$. Take the limit for each fixed output and each pair of true bits before intersecting countably. The resulting real bound, fixed ball or finite set of exceptional output rows is uniform in the multiplier. The initial scale may depend on it.

**Why the random split detects a failure.** In the two multiple-place tests write $`O_p,I_q`$ for the output and input indicators. Their means are $`r_p\asymp1`$ or $`r_p\asymp1/p`$ and $`1/2`$, respectively. Consider only off-diagonal offending edges. Suppose that after deleting a fixed finite set of rows, on an event $`D`$ of probability $`\delta>0`$ the reciprocal sum of input columns still having an output neighbor is bounded. Apply Bessel's inequality to the centered normalized row indicators, to the column indicators and to the products, separating $`p<q`$ and $`p>q`$ to avoid reversed pairs. Rows whose covariance with $`1_D`$ exceeds $`\delta r_p/8`$ in absolute value have finite total $`r_p`$. Columns exceeding $`\delta/16`$ are finite in number. Edges whose centered product error exceeds $`\delta r_p/8`$ have finite total $`r_p`$ as well. Remove these rows, including rows of exceptional edges, and the exceptional columns. Each remaining edge satisfies $`\mathbb E1_D O_p I_q\ge\delta r_p/4`$. For a fixed column and a finite collection of its output neighbors let $`Z`$ be their active count, $`R=\mathbb E Z`$. Since $`\mathbb E Z^2\le R+R^2`$, Cauchy–Schwarz gives

```math
 \Pr(D,I_q=1,Z>0)\gg_\delta\min(1,R).
```

Exhaust the neighbors and sum with weights $`1/q`$. In the first test this removes all nonintegral edges after deleting finite rows and sparse columns. In the second, delete the sparse columns of inner sum at least one. The remaining offending edges have finite $`\sum1/(pq)`$. This contradicts failure of the corresponding weak condition. Finite row deletions are countable and a finite sum on a positive-probability event can first be bounded on a smaller event. Thus the divergence persists almost surely, including the exterior half valuations and the choice of $`E_*`$.

**Recovering a potential.** Choose a good slice with positive probability of a true bit. Conditional probability of the existence of a true bit is invariant and therefore a positive constant. Condition on existence. At the real place use a conditional median of $`-\inf_{r\ {\rm true}}a_\infty(r)`$, finite by bounded diameter. In the discrete cases take the set of largest conditional atoms of $`-a(r)`$ for any true bit, modulo the fixed ball or exceptional outputs. The class is independent of the choice. The finite set of maximizers has invariant translation orbit in a countable space. Choose one representative and read its translation modulo the finite stabilizer. Under an input arrow $`s`$ the resulting potential translates by $`a(s)`$. Comparing time ratios removes $`c\log t`$ at the real place. Connectedness makes the discrete time contribution zero.

Differences of potentials under resampling any finite remote block are uniformly tight. For the real potential take a sufficiently small frequency interval, and in the discrete case all characters annihilating a sufficiently large fixed finite subgroup. Their difference characteristic functions have real part above $`1/2`$. As in §3 they are products of one-prime factors. Taking logarithms and averaging over characters gives the real truncated square condition by $`1-\sin u/u\gg\min(1,u^2)`$ or a sparse set of inputs outside the finite subgroup. This gives the fixed-ball condition at a fixed place and contradicts the divergence just proved after deleting the finite support of the subgroup at multiple places. Thus failure of the relevant weak condition forces (1).
