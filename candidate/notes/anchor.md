# Extending the base and classifying a direction by a fixed anchor

[Technical supplements](README.md) · [Representatives](representatives.md) · [Chapter 30](../book/30-original.md)

We justify the changes of base used in [Chapter 30](../book/30-original.md) and the second enlargement in §30.3. In the latter argument slot zero remains unchanged while the same random set of primes is inserted into every other slot. This will force an additive representation of the original class with full real and unit equivariance.

## 1. Positive intensities and the full positive time axis

[Chapter 21](../book/21-homogeneous.md) and [Chapter 24](../book/24-compact.md) work on $`X=(0,1]\times\widehat{\mathbb Z}`$. The anchor argument uses $`\mathscr X=\mathbb R_{>0}\times\mathbb A_f`$, while the comparison of frozen differences uses the full positive time axis with integral finite coordinates. The following construction covers both extensions.

Enumerate the positive rationals $`q_j,\ j\ge1`$. On $`\mathscr X`$ take $`\bar\mu_\lambda=\sum_j 2^{-j}(q_j)_*\mu_\lambda`$. For integral finite coordinates restrict and renormalize this probability. Each legal arrow preserves the measure class, and on $`X`$ the class is the original one. Indeed, on each piece only finitely many valuations are shifted, the units undergo multiplication and the real coordinate is dilated.

The class on the full domain is also the product of the Haar class on the positive reals, Haar measure on the local unit groups and a countable mixture of all finitely supported integer shifts of the original valuation product. After any such shift, a typical point still has infinitely many active primes. First multiply by an integer to clear negative exponents. Then use an arbitrarily large active prime as denominator to return the time coordinate to $`X`$. The return can be partitioned into countably many pieces, on each of which the law is equivalent to a translated law from the mixture. At the original intensity one this is the restriction of the additive Haar class to the full positive-time domain. For general positive intensities we use the specified measure class throughout. The Poisson version uses the equivalent change of law in Chapter 21.

### 1.1. Restriction and extension

Let $`d(x)`$ be the first positive rational in the enumeration for which $`d(x)x\in X`$, with the choice one on $`X`$. Write $`R`$ for restriction and define
```math
 E_MF(x)=d(x)F(d(x)x),\qquad
 E_Z b(s,x)=d(sx)b\big(d(sx)s/d(x),d(x)x\big).
```
Partitioning according to the countably many values of $`d`$ gives jointly measurable maps. Direct composition gives the twisted cocycle identity, $`E_Z\partial=\partial E_M`$ and $`R E=1`$. Since $`d\,j_{dx}=j_x`$, both extensions preserve the same ball profile. For $`b`$ already defined on the full domain,
```math
 E_Z R b=b+\partial D,\qquad D(x)=d(x)b(d(x),x).
```
This follows by applying the composition law to the two factorizations of $`d(sx)s`$. If $`\partial F\in Z_c`$ then also $`E_MR F-F=d(x)\partial F(d(x),x)\in M_c`$. Thus (24.3) transfers in both directions, preserving the real constant term by $`E_M(r/t)=r/t`$. Apply Proposition 49 on $`X`$ to test for vanishing modulo compact subgroups and to choose a splitting. Extend back and subtract $`D`$ from the transfer function. If restriction of a given kernel is everywhere Haar up to null sets, transport along the return arrows gives the same conclusion for the original kernel. For a stationary extension pulled back from a section, identify fibers by transport along the same return arrow.

We apply $`\mathcal U_h`$ only to twists **defined on the original base**. An arbitrary extension need not carry an action of the external group $`H`$, where
```math
 H=\mathbb R_{>0}\times\prod_p\mathbb Z_p^\times.
```
On the full domain, idele precomposition $`\mathcal U_h b(s,x)=b(s,x/h)`$ preserves null sets and is jointly measurable on $`L^0`$. After normalization the finite-place depth shifts by $`+v_p(h_p)`$, changing at only finitely many places. For a positive rational diagonal element $`q`$ compare the two orders of $`s,1/q`$ to get
```math
 \mathcal U_q b=q b+\partial\big(b(1/q,\cdot)\big).
```
If finite coordinates are still required to be integral, first extend to the full domain before applying arbitrary ideles, or restrict the action to $`H`$. Infinite sparse insertions require a separate argument.

### 1.2. The domain of the additive map for frozen differences

For the independent Poisson splitting $`v=I+u`$ and active arrow $`s`$ one has
```math
       (p^{-I_p}A^I_p/(s z_p))_p\in\mathbb A_f
```
for almost every $`I`$ and almost everywhere simultaneously for the countably many arrows. Here the valuation part of $`z`$ contains only $`u`$. In this formula $`A^I(u,w)=A(I+u,I+w)`$ for the ordinary valuation-tail cocycle, with $`w=u+\mathbf v(s)`$. Consequently $`y\mapsto j_{sx}(y A^I)`$ is continuous and additive on $`D_I`$ in the notation of [Chapter 26](../book/26-splitting.md). First use adele multiplication in the normalized restricted product, then take the phase and pass to $`L^0`$. There is no requirement that $`(p^{-I_p})_p`$ itself be an adele.

Restrict two such maps to $`\mathbb A`$. If the subgroup on which their difference has zero class has positive Haar measure, the open subgroup argument in §4 below makes it the whole group. [Proposition 52, part 2, and Lemma 53](../book/26-splitting.md) now give the coefficient identity
```math
 A^I(u,w)-A^J(u,w)
 =F_I(w,\Delta(s)d)-F_I(u,d)+G_I(s,u,d),\qquad G_I\in K(k^I).
```
The profile may depend on $`I`$. To make the choices jointly in external parameters, first fix a typical $`J`$ and apply Proposition 52 on the event of $`I`$ for which the difference has zero class for all inputs. Test this event by requiring probability one for the zero-class inputs under a probability equivalent to Haar. Additivity makes a conull subgroup the entire group, avoiding a direct intersection over uncountably many inputs. Passing from a finite-place character with a minus sign to the plus sign in Chapter 21 negates all finite-place coefficients simultaneously, preserving balls and legality.

## 2. A positive-probability identity for the anchor

We start with compatible positions for which the common-table tests and [Lemma 56](../book/28-system.md) give a non-Haar affine kernel over the common root for a fixed original twist direction on a positive-measure set of parameters.

Leave slot zero unchanged and insert the same set $`I`$ at the other positions. The map $`j_I`$ multiplies the finite coordinate at each prime in the set by that prime, leaving the other coordinates and time unchanged. Use independent insertion probabilities $`\rho_p=1/(p\log\log p)`$ at sufficiently large primes. Under the geometric law of Chapter 21, the single-place mixture density $`f_p`$ and its second moment are
```math
   1+\rho_p(\alpha_p^{-1}1_{\{v_p\ge1\}}-1),\qquad
   \mathbb E f_p^2=1+(\alpha_p^{-1}-1)\rho_p^2 .
```
Since $`\sum p\rho_p^2<\infty`$, the finite products form a martingale bounded in second moment, proving absolute continuity of the averaged law. In each fixed reduced residue class $`\sum\rho_p=\infty`$ by partial summation from [Kedlaya, *Notes on analytic number theory*, §4.4, Theorem 4.12](https://kskedlaya.org/ant/chap-primes-in-ap.html). Almost surely $`\sum_{p\in I}1/p<\infty`$.

First fix the original representative $`b`$ and all countably many required identities and null sets. Then choose a conull set of $`I`$, intersecting again over the countably many finite changes in the insertion range. Thus $`b_I(s,x)=b(s,j_Ix)`$ is a twisted cocycle, since insertion commutes with rational dilation. For a prescribed infinite $`I`$ one cannot infer that $`j_I`$ is nonsingular. This procedure does not define an insertion operator on arbitrary elements of $`H_c`$.

Write the actual positions as $`q_i y`$ with $`y=x/h_0`$ at the anchor and $`y=j_Ix/h_i`$ elsewhere, where $`q_i`$ is the low-prime valuation product and $`h_i\in H`$. The composition law gives the exact identity
```math
 b(s,q_i y)=q_i^{-1} b(s,y)+b(q_i,sy)-b(q_i,y)/s.
```
Apply Proposition 49 and §1 on the common root before discarding the last two terms as a coboundary. Thus for $`a_i=c_i/q_i,\ B_0=[b],\ B_i=B_I=[b_I]\ (i>0)`$ the identity
```math
                      \sum_i a_i\mathcal U_{h_i} B_i=0
```
holds with positive probability. Theorem K applies to the common root. Conditioning on one infinite insertion may give a singular individual row.

## 3. From a pair of differences to local additivity

Let the number of positions be $`r\ge4`$. Put $`e_{0p}=0,\ e_{ip}=1_{p\in I}`$ for $`i>0`$, $`y_i=h_i/(p^{e_{ip}})_p`$ with the real component unchanged, $`w_i=a_i y_i`$ and $`\Phi_i(y_i)=\mathcal U_{h_i}B_i,\ F_i(w_i)=a_i\Phi_i(w_i/a_i)`$. On the success event $`\sum w_i=\sum F_i(w_i)=0`$. The natural domain for the additive part in row $`i`$ is the group $`D_{e_i}`$ of Chapter 26. At a large prime the row variable ranges over $`p^{-e_{ip}}\mathbb Z_p^\times`$. The joint law at that prime is normalized Haar measure on the compatible plane restricted to these layers.

Fix $`I`$ with positive conditional success probability. Choose a cutoff so that the tail sum $`\sum_{p>N}(p^{-2}+e_{1p}/p)`$ is $`<\epsilon`$. First pass at the real and small-prime places to the restriction of Haar measure on the plane, using absolute continuity. Martingale convergence on finite cylinders and differentiation on the real hyperplane give boxes centered at a genuine solution, with common real radius $`\delta`$ and additive balls of equal precision across the rows at each small prime, for which the conditional success probability is $`>1-\epsilon`$. The compatible plane has $`r-1`$ free coordinates. Compare the real box with the free-coordinate box shrunk by a factor of $`r`$.

### 3.1. Resampling with a nonanchor partner

For each $`i`$ choose a different, nonanchor partner $`j`$, so $`e_{jp}\ge e_{ip}`$. Draw $`u,v`$ independently in row $`i`$, using real radius $`d=\delta/(100r)`$, the original small-prime balls and uniform measure on the corresponding layer at each large prime. Set $`h=v-u`$. Given $`h`$ draw the partner $`b`$ independently with real radius $`d`$, the same small-prime balls for that row, and the requirement at large primes that $`b,b-h`$ both belong to its layer.

At an ordinary large prime, given the leading residue $`u\ne0`$ the shift $`h`$ excludes only $`-u`$. For $`h=0`$ modulo the prime the partner residue can be any nonzero value. Otherwise it must also avoid $`h`$. The leading-residue density relative to independent units is therefore
```math
   \frac1{p-1}+\frac{p-2-1_{\{b\ne-u\}}}{p-2}.
```
The exceptional relation $`b=-u`$ occurs with probability only $`1/(p-1)`$ under the reference law, so total variation is $`O(p^{-2})`$. The terminal pair obeys the same bound. For the original two-row marginal the remaining $`m=r-2`$ units give relative weight before normalization
$`1+(-1/(p-1))^m(p1_{\{u+b=0\}}-1)`$,
since each nontrivial additive character of the finite field averages to $`-1/(p-1)`$ on the units. As $`m\ge2`$, the error is of the same order.

At an activated large prime at least three rows are in the deepest layer. Removing two rows still allows one deepest unit to be solved for. Drawing freely before solving gives leading-residue failure probability at most $`1/(p-1)`$, and both marginal errors are $`O(1/p)`$. At small primes the initial and terminal pairs are exactly independent uniform samples. On the real inner box the new density is $`O(d^{-2})`$ and the original marginal is $`\gg_r\delta^{-2}`$. Sum the total variation errors over the tail product. Complete the remaining positions with the same conditional sample at the fixed sum. The error already accounts for cases in which completion is impossible. Subtracting the two identities gives
```math
   F_i(v)-F_i(u)=F_j(b)-F_j(b-h)
```
with failure probability $`O_r(\epsilon)`$. The two sides are independent given $`h`$. Therefore two conditionally independent copies of the left side disagree with probability at most twice this failure probability. For each $`h`$ take the majority class $`D(h)`$, using zero if no class has mass strictly greater than one half. We still have $`F_i(v)-F_i(u)=D(v-u)`$ except with probability $`O_r(\epsilon)`$. Indeed, if the conditional collision failure probability is $`\ge1/2`$, charge twice that probability. Otherwise use the unique majority class.

### 3.2. Measurable majorities for every small translation

Unlike the almost everywhere selection in [Chapter 25](../book/25-cochains.md), we will need majorities for **every small translation**, so the versions must be defined parameter by parameter. Simulate the conditional sampling with a fixed uniform seed. The test that the class containing a sample has mass greater than one half is Borel, by the equality criterion of Proposition 49.

One can select a point from each positive-measure Borel section. Encode the seed space in a compact metric space. First approximate rectangles in each section from inside by compact sets and from outside by open sets. Complements interchange the two approximations. For countable unions assign summable errors to the outer approximations. For the inner approximation use the section measures to choose a sufficiently large finite union. Finite unions and countable intersections of compact sets are measurable as compact-valued maps, the latter by compactness and decreasing finite intersections. Thus Borel sets admit measurable inner compact approximations to arbitrary precision. Select the first nonempty one and choose a point by nested small balls. This supplies $`Z`$-valued representatives without taking expectations in the abstract quotient.

### 3.3. Correcting the approximate difference

For three independent samples in the same row the two successive differences have density $`p^2(p-l)/(p-1)^3`$ at a large prime relative to Haar measure on two balls, where $`l`$ counts the distinct leading residues to avoid. Typically there are three. The other cases occupy $`O(1/p)`$ of the reference measure and total variation is $`O(p^{-2})`$. At the real place the joint density is $`\gg d^{-2}`$ whenever both differences are within radius $`d/2`$. Thus on this real box times the finite-place difference group $`J`$, the identity $`D(a+b)=D(a)+D(b)`$ fails with probability $`O_r(\epsilon)`$.

Fix $`|k_\infty|<d/16,\ k_f\in J`$. Draw $`a,b`$ with real radius $`d/4`$ and apply the preceding estimate to $`(a+k,b),(a,b+k)`$. The density ratios in both applications have absolute constant bounds. Hence $`D(a+k)-D(a)`$ has a unique majority value $`A(k)`$ of mass $`1-O_r(\epsilon)`$. When $`k,l,k+l`$ all lie in this domain, use a common $`a`$ of real radius $`d/8`$. The three required hits at $`a,a+k,a`$ can hold simultaneously. Consequently $`A(k+l)=A(k)+A(l)`$ without exceptions.

Averaging over $`k`$ gives $`A=D`$ outside a proportion $`O_r(\epsilon)`$ of the small box. Extend along the real axis by subdivision. For the finite part multiply by a positive integer to enter $`J`$ and divide back. Common multiples show consistency. Shrink the real radius of $`u,v`$ to $`d/64`$. The two-difference marginal bound, or the density bound for one difference, then shows that $`F_i-A`$ equals a constant with probability $`1-O_r(\epsilon)`$.

## 4. Classification and the open subgroup argument

Returning to $`y`$ gives $`\Phi_i=P_i+C_i`$ with high probability, where the first term is additive. If the low-place ball is a translate of $`p^{n_p}\mathbb Z_p`$, the exponent of the unit modulus for $`h_i`$ is $`n_p-v_p(a_i)+e_{ip}`$. Take $`g`$ preserving this row's unit class with real multiplier sufficiently near one. The good sets at $`y,gy`$ have positive overlap. Thus the additive difference $`\mathcal U_gP_i(y)-P_i(gy)`$ is constant on a set of positive measure in the unit box.

The difference of two independent points from this set has law absolutely continuous with respect to additive Haar measure. It suffices to check the full unit box. At each large prime the second moment of the density of the unit difference is $`1+(p-1)^{-3}`$. Their product is bounded, and the real and finite initial coordinates have densities. The kernel of the difference map therefore has positive additive Haar measure. This kernel is measurable by Proposition 49, and its difference set contains a neighborhood of zero.

**An open rational subspace is the entire group.** A positive integer multiple of an arbitrary point need not enter a specified neighborhood. For example a point of real coordinate one cannot enter a neighborhood of real radius $`1/2`$ in this way. Instead the kernel, being an open subgroup, contains the **entire connected real axis**. For the remaining finite vector, multiplication by a suitable positive integer takes it into a compact open ball in the kernel. Closure under rational multiples now gives the whole domain.

It follows that the additive difference vanishes identically and the constant term is also invariant under $`g`$. These $`g`$ generate the full real and unit subgroup preserving the row's residue class. A single good point thus propagates the representation throughout the class. The same difference law gives uniqueness. Only after doing this row by row choose a common multiple $`m`$ of the moduli. Partition into finitely many residue classes and retain one with positive success probability. We do not require every class to retain a high success probability.

### 4.1. Comparing the additive parts

Hold all other positions fixed and independently resample a pair twice given its sum. The probability of two successes is the expectation of the squared conditional success probability, which is strictly positive. The difference has law absolutely continuous with respect to additive Haar measure on the intersection $`D_{\min(e_i,e_j)}`$ of the two domains. Indeed at each large prime the sampling excludes at most two leading residues $`E,\ |E|=l`$ in a coset of a ball. The relative density of the difference of two samples is
```math
      p(p-2l+|E\cap(E+t)|)/(p-l)^2 .
```
There are at most four exceptional residue classes of $`t`$, giving total variation $`O(p^{-2})`$. Replace the tail by Haar measure and pass to the limit using the summable errors.

On double success the difference of the two additive maps vanishes on this increment. Thus the open subgroup argument gives $`P_i=P_j`$ on the intersection. All nonanchor rows have the same domain and it contains the anchor domain. Consequently $`\sum a_i C_i=0`$. We can approximate the real boxes by compatible rational centers and rational radii while leaving slack in the success threshold. Together with finite-place patterns, moduli, residue classes and tail bounds, these choices are countable. Since conditional success probabilities are measurable, we can fix a positive-probability family of $`I`$ sharing these data. Uniqueness makes the anchor terms $`P_0,C_0`$ independent of $`I`$.

### 4.2. Forcing one insertion in each unit class

For each unit class $`\delta\bmod m`$ choose an arbitrarily distant block of primes in that class with $`1\le L=\sum\rho_p\le2`$. Draw one place with probability $`\rho_p/L`$ and force activation there. The new density is the number of activations in the block divided by $`L`$, with second moment at most $`1+1/L\le2`$. Approximate the positive-probability family by a finite cylinder. A distant insertion preserves the cylinder and the approximation error under the new law is at most $`\sqrt2`$ times the square root of the original error. The probability of selecting an already active prime is at most $`\max\rho_p`$. Hence there is a pair of successes $`I,I'=I\cup\{p\}`$ with the prime initially absent.

Let $`g_p`$ equal $`1/p`$ only at this place and one elsewhere, and write $`g_p=(1/p)u_p`$. The preselected versions give $`B_{I'}=\mathcal U_{g_p} B_I`$. Each nonanchor domain changes at only one place and has the same topology. The identity $`\Phi'_i(g_p y)=\mathcal U_{g_p}\Phi_i(y)`$ and uniqueness yield
```math
          P'_i(y)=\mathcal U_{u_p}P_i(y/u_p),\qquad
          C'_i=p^{-1}\mathcal U_{u_p} C_i .
```
For $`\delta=1`$ compare the constant-sum identities to get $`(1-1/p)a_0 C_0=0`$. Since the anchor coefficient is nonzero this forces the anchor constant to vanish. For each remaining $`\delta`$, comparing restrictions to the anchor domain gives the missing equivariance, hence full $`H`$-equivariance. Finally take any $`h`$ in the chosen unit class of the anchor. With $`B=[b]`$ we have $`\mathcal U_h B=P_0(h)=\mathcal U_hP_0(\mathbf1)`$, whence $`B=P_0(\mathbf1)`$. We need only one pair $`I,I'`$ for each class. The initial $`I`$ need not work for all insertions simultaneously.

## 5. Finite residue counts

For $`p=5,7,11,13,17`$ the following checks give 6,044 equalities using integer and rational arithmetic.

* For every nonzero pair $`u,b`$ evaluate $`\sum_{v\ne0,\ v-u\ne b}1/(p-2+1_{v=u})`$ and compare with the leading-residue density in §3.1.
* For each $`t,r\bmod p`$ count the nonzero triples $`u,v,w`$ satisfying $`v-u=t,w-v=r`$ and compare with $`p-|\{0,t,t+r\}|`$.
* For every excluded set of size at most two and every difference $`t`$ compare the number of surviving ordered pairs with $`p-2l+|E\cap(E+t)|`$.
* With unit-difference counts $`n_t`$ verify $`p\sum_t n_t^2/(p-1)^4=1+(p-1)^{-3}`$.

These checks concern only the leading residues. The conclusions about product measures use the summable bounds above.

---

[Technical supplements](README.md) · [Representatives](representatives.md) · [Chapter 30](../book/30-original.md)
