# Recovering a representative on the valuation tails

[Supplements](README.md) · [Anchor](anchor.md) · [Chapter 30](../book/30-original.md)

## 1. Comparing additive coefficients

Work on the enlarged base of the [anchor calculation](anchor.md) and let $`H=\mathbb R_{>0}\times\widehat{\mathbb Z}^{\times}`$. Take the additive lift $`\Gamma`$ from [Proposition 52](../book/26-splitting.md). Equivariance of $`P`$ gives a zero class for the difference on the left below. By the second part of Proposition 52, for almost every $`h`$ in Haar class, after correction we have for every input
```math
 \mathcal U_{1/h}\Gamma(y)-\Gamma(y/h)=\partial L_h(y)+R_h(y),
 \qquad R_h(y)\in Z_c .
```
Use Lemma 53 for the real and finite coefficients $`a_j,\ell_{h,j},r_{h,j}`$ of the three terms. Keep the finite-place plus sign. Comparing continuous characters in the input yields
```math
 a_j(s,hx)-a_j(s,x)/h_j
     =\ell_{h,j}(sx)-\ell_{h,j}(x)/s+r_{h,j}(s,x).
```
The twisted composition of $`\Gamma`$ gives $`a_j(ts,x)=a_j(t,sx)+a_j(s,x)/t`$, where $`t`$ temporarily denotes an arrow. Put
```math
 A_j=s x_j a_j,\qquad F_{h,j}=h_j x_j\ell_{h,j},\qquad
 G_{h,j}=s h_j x_j r_{h,j}.
```
Thus $`A`$ is an ordinary additive cocycle and
```math
 A(s,hx)-A(s,x)=F_h(sx)-F_h(x)+G_h(s,x),\quad
 G_{h,\infty}=0,\quad G_{h,f}\in K(k^h).
```
The coefficient formulas and the unit components of $`h`$ give $`A_f/(sz),F_{h,f}/z\in\mathbb A_f`$. We call potentials with this property legal. Comparison on all inputs is needed to recover coefficients.

## 2. A common finite profile

Set $`D(h,g)=F_{hg}-F_h\circ g-F_g`$. Its real part is invariant under rational dilations and so equals a constant $`d(h,g)`$ recovered measurably by averaging after a bounded injective transformation. The two expansions for $`F_{hgl}`$ give the two-cocycle law for $`d`$. Use [Austin–Moore, Theorem A](../SOURCES.md) for a continuous representative on this locally compact second countable group. Normalize, then split on the compact unit group by Haar averaging. On the logarithmic real line take $`f(a)=\int d(a,t)\phi(t)\,dt`$ for a smooth compactly supported bump of integral 1. With $`\delta f(a,b)=f(a)+f(b)-f(a+b)`$,
```math
 d'=d-\delta f=\int d(a,b+t)\phi(t)\,dt-f(a),\qquad
 \partial_2d'(a,b)=u(a+b)-u(b),\quad u(a)=\partial_2d'(a,0).
```
Differentiate only in the convolution variable. Hence $`d'=\delta(-\int_0^\cdot u)`$. The commutator of the two splittings in the central extension gives a continuous homomorphism from the compact units to the reals, so vanishes. Combine the splittings. Once $`\delta c=d`$, **add** $`c(h)`$ to $`F_{h,\infty}`$ so $`D_\infty=0`$ almost everywhere.

Now $`D_f/z`$ is legal, and
```math
 D_f(h,g,sx)-D_f(h,g,x)=
 G_{h,f}(s,gx)+G_{g,f}(s,x)-G_{hg,f}(s,x)
```
lies in the ball for the pointwise minimum of the three profiles. For typical $`h,g`$, put $`f(x)=[0,D_f/z]`$. Then $`\partial f\in Z_c`$. Apply (24.3) via the extension of the base to get $`f=[r/t,w]`$ with constant $`r`$ and $`zw`$ in an admissible ball. The representation kernel makes $`r/t`$ rational almost surely. Time is atomless, hence $`r=0`$ and then $`D_f/z=w`$ exactly. Essential lower valuation bounds give measurable profiles. Write $`J_b=\{|\log h_\infty|<b\}`$ with normalized Haar. For $`D_f`$ on $`J_{10}^2`$ and $`G_{h,f}`$ on $`J_{10}`$ over all arrows together, take the lower $`10^{-8}`$ quantiles at each prime, the minimum of the two and truncate above at 1. The profile argument of [Chapter 25](../book/25-cochains.md) gives admissible $`k`$.

## 3. Local modes

Use the full $`L^0(\mathscr X,L_p)`$ with $`L_p=\mathbb Q_p/p^{k_p}\mathbb Z_p`$. Define
```math
 (h,f)(g,l)=(hg,f\circ g+l),\qquad
 \sigma(h)=(h,F_{h,p}\bmod p^{k_p}),\qquad
 R_h(a)=\sigma(ha)\sigma(a)^{-1}.
```
The product is Borel by joint representatives and nonsingularity. Fill exceptional cases measurably. For each fixed $`h\in J_1`$ and independent $`a,b\in J_3`$, test $`(ha,a^{-1}b)`$ and $`(a,a^{-1}b)`$. Their densities relative to $`J_{10}^2`$ are at most $`(10/3)^2`$. Hence
```math
 \Pr(R_h(a)\ne R_h(b))\le2(10/3)^2\,10^{-8}<10^{-5}.
```
There is a unique atom $`\tau_p(h)`$ of mass above $`1-10^{-5}`$, read from the law. The pairs satisfying the translation identity for $`A`$ modulo the ball form a subgroup by composition and inversion. Both $`ha,a`$ qualify with probability above $`0.99`$, so the atom qualifies. For $`h,g,hg\in J_1`$ take $`a\in J_2`$. The densities of $`ga,a`$ on $`J_3`$ are at most $`3/2`$, so $`R_h(ga),R_g(a),R_{hg}(a)`$ can simultaneously hit their atoms. Cancellation gives a local homomorphism. Extend by subdivisions and powers on the logarithmic line. Common multiples ensure consistency and local commutation permits combination with the units.

The choices of $`a`$ can differ across primes. For $`h\in J_1`$ fixed the random function in the ratio is represented by $`(F_{ha}-F_a)\circ a^{-1}`$ and is legal almost surely. Select fixed quotient representatives for the atoms. For almost every $`x`$ the agreement probability modulo the ball exceeds $`0.99`$ at each place by Fubini. Omit the finitely many places where $`K(k)/z`$ is nonintegral. Restrict the number of nonintegral places in the random representative divided by $`z`$ to at most $`N(x)`$ at probability cost below $`0.1`$. Each nonintegral place in the normalized atom forces nonintegrality there in the restricted random sample with probability above $`0.89`$. Their number is therefore at most $`N(x)/0.89`$. Each extension uses finitely many factors independently of $`p`$ and unit multiplication preserves legality. The resulting jointly measurable finite potentials satisfy translation and composition in a fixed ball quotient. Almost-everywhere composition suffices at the real place.

## 4. Restoring the original twist

Write the base in product measure class $`(v,d)`$ with $`d\in H`$. Work exactly at the real place and modulo $`K(k)`$ at finite places. The change $`(d_*,d)\mapsto(d_*,d/d_*)`$ preserves measure class. Fix a typical $`d_*`$ by Fubini and set $`V(v,d)=F_{d/d_*}(v,d_*)`$. This potential is legal and $`V(hx)-V(x)=F_h(x)`$ for almost every $`h,x`$. Changing $`d_*`$ to $`d`$ changes only units at finite places. Thus $`A(s,x)-V(sx)+V(x)`$ is invariant modulo the ball under almost every $`h`$. Changing variables from $`(d,h)`$ to $`(d,hd)`$ shows that it reads only valuations. Take a common saturated conull set for all rational arrows. Their valuation differences determine them uniquely, giving a tail cocycle $`\bar B(v,w)`$.

Let $`\pi_n v`$ zero the first $`n`$ exponents, with $`\pi_0 v=v`$. These are countable piecewise finite shifts. Use fixed sections of the finite-place quotients and put
```math
 b_n(v)=\sum_{j=1}^{n}\operatorname{rep}\bar B_f(\pi_j v,\pi_{j-1}v),
 \qquad B_f(v,w)=b_n(w)-b_n(v)
```
when $`v,w`$ differ only in the first $`n`$ places. Enlarging $`n`$ adds identical terms. This gives exact additivity and lifts $`\bar B_f`$ even for finitely many negative valuations. Use the original real value. We have
```math
 A(s,x)=B(v,w)+V(sx)-V(x)+G(s,x),\qquad G_\infty=0,\quad G_f\in K(k).
```
Division of the finite parts by $`sz`$ shows $`B_f(v,w)/(sz)\in\mathbb A_f`$. In particular $`V(x)/(sz)`$ differs from $`V(x)/z`$ only by a fixed rational factor.

For every $`y\in\mathbb A`$ we now have
```math
 \Gamma(y)-j_{sx}(yB)=\partial\big(j_x(yV)\big)+j_{sx}(yG).
```
The last term is in $`Z_c`$ since $`y_f`$ is nonintegral at finitely many places. This represents the entire map $`P`$. If $`P(\mathbf1)=[\beta]`$, Lemma 49 separately gives $`\beta-\Gamma(\mathbf1)=\partial T_0+e`$ with $`e\in Z_c`$. Retaining this transfer gives (30.1),
```math
 \beta(s,x)=j_{sx}B(v,w)+\partial(T_0+j_xV)(s,x)+e(s,x)+j_{sx}G(s,x).
```
