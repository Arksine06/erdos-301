# 23. A common representative for a column and cancellation over two primes

We complete the proof of [Theorem 43](21-homogeneous.md). We use the Brun–Titchmarsh bound in [Kevin Ford, *Sieve Methods Lecture Notes*, Spring 2023, Theorem 2.7](https://ford126.web.illinois.edu/sieve2023.pdf#page=22), retaining the $`\varphi`$ factor for growing moduli. No asymptotic for primes with varying modulus is assumed.

## 23.1. Approximately invariant weights

Take the sequence from [Proposition 46](22-labels.md). Choose a Lipschitz function $`0\le\phi\le1`$ equal to one on $`[0,.005]`$ and zero on $`[.02,\infty)`$. Set
```math
                    W_Z=J_Z(x)\phi(\log h_q(w)/\log Z).
```
Each fixed $`s`$ eventually preserves $`J_Z`$, since $`n_Z`$ and $`t`$ both scale by $`s`$ and both bands lie outside the prime support of $`s`$. At the finite place we have $`w'_q=w_q/s+k_s`$ with $`k_s`$ taking finitely many rational values by Lemma 44. This transformation and its inverse increase label heights by at most a fixed factor for all sufficiently large $`q`$. Thus the endpoint values of $`\log h_q`$ differ by a bounded amount. Take a weak-star limit $`W`$ of $`W_Z`$ along a subsequence with mass bounded away from zero. Nonsingular change of variables gives invariance under each fixed arrow. The limit is nonnegative with positive integral. By (21.4),
```math
                \lim\Re\int W_Z F(x)e(r)\,d\Lambda
                             \ge\gamma\int W\,d\Lambda>0.            \tag{23.1}
```
We now compute this integral without further conditioning and show that it tends to zero.

## 23.2. Unnormalized weights at the root

Form columns according to $`n=n_Z(x)`$. The root $`x_0=x/n`$ has valuation zero at every $`p\le Z`$ and time $`1/R,\ R=R_Z`$. Its phase $`\psi_0=n\psi`$ has standard representative $`(r_0,w_0)`$. Write
```math
              w(n)=\prod_p\lambda_p^{v_p(n)},\qquad
              M_Z=\prod_{p\le Z}(1-\lambda_p/p)^{-1}.
```
For any bounded test $`f`$, compute $`\int f\,d\Lambda`$ as follows. Use root time measure $`dR/R^2`$ on $`R\ge1`$, keep the original product on all units and on valuations at $`p>Z`$, and draw the root phase from $`\nu_{x_0}`$. At each root evaluate
```math
                   \frac1{M_Z}\sum_{\substack{n\le R\\n\in S_Z}}
                                     w(n) f(n x_0,\psi_0/n).
```
Indeed, the small-prime valuations have mass $`M_Z^{-1} w(n)/n`$, the time substitution cancels $`1/n`$, unit multiplication preserves Haar measure and the conditional phase kernel transforms by the reciprocal multiplier. The points in a column need not have equal weights. In the range $`Z^{.60}\le R\le Z^{.90}`$ where $`J_Z>0`$, all $`n\le R`$ are already smooth. Write $`w[n]\in[0,n)`$ for the integer representative of $`w_0\bmod n`$. Divisibility at each place and (21.1) give the standard representative
```math
                 r_n=(r_0+w[n])/n,\qquad w^{(n)}=(w_0-w[n])/n .       \tag{23.2}
```

## 23.3. Uniqueness of the rational label in a column

Fix the root. For each $`n`$ with $`h_q(w^{(n)})\le Z^{.02}`$ choose a height minimizer $`a_n`$. Then
```math
        a_*=n a_n+w[n]\equiv w_{0q}\bmod q,\qquad
                            {\rm ht}(a_*)\le2R Z^{.02}.
```
The rational representative is unique at this height, since the absolute cross-difference of two representatives is at most $`8R^2 Z^{.04}<q`$. All candidates in the column therefore share $`a_*`$. If none exists the column contributes zero. Write $`a_*=A/D`$ in lowest terms with $`D\ge1`$ and put
```math
     G_0=A-Dw_0,\quad g_n=(n,G_0),\quad M_n=Dn/g_n,\quad
                            u=(r_0+a_*)/R.
```
Read the greatest common divisor modulo $`n`$. For every $`n`$ the rational $`a(n)=(a_*-w[n])/n`$ represents $`w^{(n)}_q\bmod q`$ and has reduced denominator $`M_n`$ because $`(A-Dw[n],D)=1`$.

Write $`e_M(y)=e(y/M)`$, first reducing integral finite coordinates modulo $`M`$. Then
```math
       {\rm ht}(a(n))=M_n\max(1,|uR/n-r_n|),\qquad
       e(r_n)=e(uR/n)e_{M_n}(-G_0/g_n).                            \tag{23.3}
```
Indeed $`G_0-(A-Dw[n])`$ is a multiple of $`nD`$. We can substitute $`{\rm ht}(a(n))`$ for the minimum height in $`\phi`$. Whenever the minimum lies within the cutoff, uniqueness gives $`a(n)=a_n`$, and outside that range no representative contributes.

For $`n/R\ge\tau`$,
```math
       \tfrac12M_n\max(1,|u|)\le {\rm ht}(a(n))
                                 \le(1+1/\tau)M_n\max(1,|u|).
```
We can therefore replace the argument of $`\phi`$ by $`\log(M_n\max(1,|u|))/\log Z`$ at integrated cost $`O_{\tau,\phi}(1/\log Z)`$, since the total column mass is one and $`J_Z`$ is bounded. If $`M_n\max(1,|u|)\le K`$ then $`h_q(w^{(n)})\le(1+1/\tau)K`$. For each fixed $`K`$ the contribution of this part under the original law tends to zero by [Lemma 44](21-homogeneous.md) and a finite union bound.

## 23.4. A bilinear estimate over two primes

It remains to treat $`K<M_n\max(1,|u|)\le Z^{.02}`$. Expand the counts in $`J_Z`$ and write $`n=m\ell_1\ell_2,\ \ell_j\in\mathcal L_j`$ with prime band factors. Here $`m\le Z^{.90-.30-.35}=Z^{.25}`$ lies below both bands, so each contributes exactly one prime factor of multiplicity one. In particular $`(m,\ell_1\ell_2)=1`$. Both primes must divide $`G_0`$, since otherwise $`M_n\ge\ell_j`$. Conversely, for fixed $`m`$, if both primes divide $`G_0`$ and neither divides $`m`$, then
```math
      g_n=g_m\ell_1\ell_2,\quad M_n=M_m=:M,\qquad
      e_{M_n}(-G_0/g_n)=e_M(-a\bar\ell_1\bar\ell_2),
                          \qquad a=G_0/g_m\bmod M.
```
We have $`(a,M)=1`$ by $`g_m=(m,G_0)`$ and $`(D,G_0)=1`$. The inverses exist since $`\ell_j>M`$. The cutoff now depends only on $`m`$. To evaluate the test at fixed modulus $`M_0`$ first prescribe the residue of each prime and then use $`m`$ and the root. The real condition puts $`n/R`$ in a fixed interval, and the weight $`w(n)=w(m)\lambda_{\ell_1}\lambda_{\ell_2}`$ also separates.

Place each $`\ell_j`$ in the intersection of its band with a dyadic bin $`[L_j,2L_j)`$. For bin pairs that can contribute, $`\tau/4\le mL_1L_2/R\le1`$. Set $`y_j=\ell_j/L_j\in[1,2),\ \xi=uR/(mL_1L_2)`$. Then $`|u|\le|\xi|\le 4 Z^{.02}/\tau`$. For arbitrary separate weights $`c_{\ell_1},d_{\ell_2}`$ in the closed unit disk and a real interval $`I`$ we have
```math
\begin{split}
 \frac{(\log Z)^2}{L_1L_2}\left|
  \sum_{\ell_1,\ell_2} c_{\ell_1}d_{\ell_2}1_{\{y_1y_2\in I\}}\,
            e\!\left(\frac{\xi}{y_1y_2}\right)
                      e_M(-a\bar\ell_1\bar\ell_2)\right|
 &\ll_\tau
     \min(1,\sqrt M/\varphi(M))\,
            \sqrt{\frac{\log(2+|\xi|)}{1+|\xi|}}+o(1).              \tag{23.4}
\end{split}
```

Partition $`[1,2)`$ into equal cells of length $`\Delta\asymp Z^{-.05}`$. Spread each prime's mass $`\log Z/L_j`$ uniformly over its cell, keeping its inverse modulo $`M`$. On each side the absolute density relative to interval length times normalized counting measure on the unit group is bounded. Indeed, with $`h=L_j\Delta\gg Z^{.25},\ M\le Z^{.02}`$, Ford's Theorem 2.7 bounds the number of primes per cell and unit class by
```math
                         O(h/(\varphi(M)\log Z))
```
using a full cell even at the endpoints. The real phase incurs error $`O(|\xi|\Delta)=o(1)`$ and the interval indicator incurs $`O(\Delta)`$, since the neighborhoods of the two boundary level curves have area of this order and the spread positive unweighted measures dominate the error.

The remaining kernel is a tensor product of a finite matrix and a real kernel. For normalized counting measure on the unit group, the operator norm of $`e_M(-a i j)`$ is at most $`\min(1,\sqrt M/\varphi(M))`$ by the trivial bound and Fourier orthogonality after extension by zero to the full group. Use one for $`M=1`$. The product of the real kernel $`L(y,z)=1_{\{yz\in I\}}e(\xi/(yz))`$ with its adjoint has kernel bounded in absolute value by
```math
                         O\!\left(\min\left(1,
                               \frac1{|\xi||y-y'|}\right)\right),
```
since the integration domain in $`z`$ is an interval and the change to $`1/z`$ gives a linear phase with a weight of bounded variation. Integrate in each direction, apply Schur's test and take a square root to obtain the real operator norm. Multiplying the two bounds proves (23.4), allowing the weight on each side to depend jointly on its real cell and inverse residue.

## 23.5. Summation

When $`M\max(1,|u|)>K`$, the main bound in (23.4) is at most some $`b_1(K)\to0`$, since $`|\xi|\ge|u|`$ and $`\sqrt M/\varphi(M)\to0`$. For instance the prime product gives $`\varphi(M)\gg M^{3/4}`$. For each $`m`$ there are only $`O_\tau(\log Z)`$ possible bin pairs, each satisfying $`L_1L_2\le R/m`$. Thus the remaining contribution to one column has absolute value at most
```math
    O_{B,F,\tau}\left((b_1(K)+o(1))\,
                 \frac R{M_Z\log Z}\sum_{m\le R}\frac{w(m)}m\right)
                 \ll_{B,F,\tau}(b_1(K)+o(1))\,\frac R{\log Z}.
```
Here $`R<Z`$, so all $`m`$ in the sum are $`Z`$-smooth and the positive Euler product bounds the sum by $`M_Z`$. This estimate is uniform in the units, root phase and other column data. Integrate against $`dR/R^2`$ over $`Z^{.60}\le R\le Z^{.90}`$ and let $`Z\to\infty`$ followed by $`K\to\infty`$. The left side of (23.1) is zero, a contradiction. This proves [Theorem 43](21-homogeneous.md). ∎

The argument requires a uniform positive lower bound on the intensities throughout. Ergodicity of the base alone does not supply this bound. Each freezing step below keeps a fixed positive active proportion.

---

[22](22-labels.md) ← [Contents](README.md) → [24](24-compact.md)
