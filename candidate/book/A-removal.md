# Appendix A. Elementary removal of two-term tail triples in the upper band

We prove the second budget of [§2.4](02-density.md) directly. For more general removal by compatible splits see [OpenAI Codex and Cinna Davis, *Removing reciprocal relations with compatible prime splits*, 43c68bf, Theorem 1](https://github.com/1337isnot1337/solved-conjectures/blob/43c68bf241d34a130975e3b04fb53048053a3d6a/results/erdos-301-density/tree-removal.md). For a stronger explicit estimate see [Howe et al., 2611.00752v1](https://hexagonmath.org/pdf/2611.00752v1#page=10). We combine a quadratic upper-bound sieve with a uniform estimate for short ranges of the common multiplier.

**Proposition A.1.** Let $`K\ge4,\ T\ge2(K+1)`$ be integers with $`\log T\ge10^8`$. From every $`(N/K,N]`$ one can remove at most $`10^{80}K(\log T)^{-1/400}N`$ integers meeting every triple of the form

```math
                       m(uv,u(u+v),v(u+v)),\quad T\le u<v
```

For $`1\le u<T`$, the inequality $`v(u+v)/(uv)<K`$ gives $`v<(K-1)u`$, so $`u,v,u+v`$ are all $`(K+1)T`$-smooth.

## A.1. Prime factors counted with multiplicity

Use natural logarithms. Write $`\theta(x)=\sum_{p\le x}\log p,\ \psi(x)=\sum_{p^j\le x}\log p`$ with $`j\ge1`$ in the second sum. For $`x\ge2`$,

```math
 \theta(x)\le4x,\quad\psi(x)\le20x,\quad
 \left|\sum_{p\le x}\frac{\log p}p-\log x\right|\le6,\quad
 \log\log x\le-\log d_x\le\log\log x+20.
```

For the first estimate the product of primes in $`(n,2n]`$ divides $`\binom{2n}n\le4^n`$. Sum over powers of two. For the second use $`4x+4\sqrt x\log_2 x`$. For the third take $`n=\lfloor x\rfloor`$ and use the prime valuations of the factorial. Replacing $`\log(n!)`$ by $`n\sum_{p\le n}(\log p)/p`$ gives an upward error at most $`\theta(n)`$ and a downward error at most $`n\sum_{j\ge2}\log j/(j(j-1))<4n`$. Use $`n\log n-n\le\log(n!)\le n\log n`$. The last lower bound follows from $`d_x^{-1}\ge\sum_{n\le x}1/n`$ and the upper bound from the third estimate by partial summation, with higher-power contribution $`\le\sum_{j\ge2}1/(j(j-1))=1`$.

Write $`\Omega(n;X)=\sum_{p\le X}v_p(n)`$. Delete points for which $`\Omega(n;X)>a\log\log X,\ a=27/25`$ for some real $`X\ge T`$. Since $`a^{\Omega(n;X)}`$ expands prime by prime as a divisor sum with nonnegative coefficients,

```math
 \frac1N\sum_{n\le N}a^{\Omega(n;X)}
  \le\prod_{p\le X}\frac{1-1/p}{1-a/p}
  \le e^{10}(\log X)^{a-1}.
```

For the last step expand logarithms. Terms of order two and higher sum to at most $`\sum_{j\ge2}(a/j)^2/(1-a/j)<4`$. On $`\log X\in[2^j\log T,2^{j+1}\log T]`$ estimate the exponential moment at the right endpoint and the threshold at the left. By Markov's inequality the total deleted count divided by $`N`$ is at most

```math
 e^{10}2^{a-1}\sum_{j\ge0}(2^j\log T)^{-(a\log a-a+1)}
                  \le10^9(\log T)^{-1/400}.
```

using $`a\log a-a+1>0.003`$.

## A.2. An upper-bound sieve on three lines

Put $`q=3/5,\ \kappa=3(1-q^2)=1.92`$. For integers $`R\ge T`$ and any two positive integer intervals of lengths $`R,3R`$,

```math
 \sum_{u,v}q^{2(\Omega(u)+\Omega(v)+\Omega(u+v))}
                         \le 10^8 R^2(\log R)^{-\kappa}.                \tag{A.1}
```

Here $`\Omega(n)=\sum_p v_p(n)`$. Keep only $`5\le p\le z=R^{1/20}`$ and use a single factor $`q^2`$ whenever a line is divisible by the prime, increasing the weight. Modulo $`p`$ the three lines intersect pairwise only at the origin, giving local mean

```math
       V_p=1-\kappa/p+(\kappa-1+q^6)/p^2,\qquad
       \rho_p=1-V_p\in[0,2/p].
```

By convexity $`(1-1/p)^\kappa\ge1-\kappa/p`$, hence $`V_p\le(1-1/p)^\kappa e^{6/p^2}`$.

For each prime independently choose a uniform number in $`[0,1]`$. A lattice point is forbidden at that prime when the number exceeds its local weight. The enlarged total weight is the expected count passing every test. For squarefree products $`d`$ of the participating primes write $`\rho(d)=\prod_{p\mid d}\rho_p,\ g(d)=\prod_{p\mid d}\rho_p/(1-\rho_p)`$. Set $`D=R^{0.16}`$ and support the sieve coefficients on such $`d\le D`$ with $`\lambda_1=1`$. Bound the indicator of passing pointwise by

```math
                 \left(\sum_{\substack{d\le D\\
                  \text{forbidden at every }p\mid d}}\lambda_d\right)^2
```

Expand and take expectations. For $`\ell=[d,e]`$ the expected intersection count of the forbidden sets differs from $`3R^2\rho(\ell)`$ by at most $`5R\ell`$ by counting each residue class and using $`\ell\le R`$.

Put $`G=\sum_{l\le D}g(l)`$. Expanding prime by prime gives

```math
 \sum_{d,e}\lambda_d\lambda_e\rho([d,e])
        =\sum_{l\le D}\frac{1}{g(l)}
                     \left(\sum_{l\mid d}\lambda_d\rho(d)\right)^2 .
```

Set the parentheses equal to $`\mu_{\rm Mob}(l)g(l)/G`$, where $`\mu_{\rm Mob}`$ denotes the Möbius function. Inversion yields $`\lambda_1=1,\ |\lambda_d|\le g(d)/\rho(d)\le d`$, so the counting error is $`\le 5RD^6`$. The main term is $`3R^2/G`$. Now $`G\prod V_p`$ is the probability that the product of independently selected primes, each included with probability $`\rho_p`$, is at most $`D`$. Its expected logarithm is at most $`2\log z+12\le0.12\log R`$. Markov's inequality gives probability at least $`1/4`$. Insert the upper bound for $`V_p`$ and use $`d_z\le1/\log z`$ and $`\sum_{n\ge5}n^{-2}\le1/4`$ to obtain (A.1).

## A.3. Short ranges of common multipliers and the total error

Let $`w(m)=(q^3)^{\Omega(m;X)},\ X\ge2,\ G\ge1`$. Then

```math
       \sum_{m\le G} w(m)
         \le 10^{14}G(1+\log\min(G,X))^{-0.784}.                      \tag{A.2}
```

By complete multiplicativity and $`\psi(y)\le20y`$,

```math
 \sum_{m\le G}w(m)\log m
  =\sum_{r\le G}w(r)\sum_{p^j\le G/r}w(p^j)\log p
       \le20G\sum_{r\le G}\frac{w(r)}r .
```

Use $`1+\log(G/m)\le G/m`$ to complete the left side to $`(1+\log G)\sum w(m)`$. For $`U=\min(G,X)\ge2`$ the reciprocal sum has Euler product upper bound $`d_G^{-1} d_U^{1-q^3}`$ by the logarithmic power series. Apply both bounds from §A.1 and $`1-q^3=0.784`$ to prove (A.2). The case $`U<2`$ is immediate.

Split $`u`$ into blocks $`R=2^i T,\ R\le u<2R`$, omitting $`R>\sqrt N`$, and set $`X=2(K+1)R,\ G=N/R^2`$. We have $`v<2(K-1)R,\ u+v<X,\ m\le G`$. If a whole triple survives §A.1, the sum of $`\Omega(\cdot;X)`$ over its entries is at most $`3a\log\log X`$. Since $`3a\log(1/q)<1.66`$, the survival indicator is at most

```math
    (\log X)^{1.66}\;w(m)\;q^{2(\Omega(u)+\Omega(v)+\Omega(u+v))}.
```

Cover the range of $`v`$ by at most $`K`$ intervals of length $`3R`$. Using (A.1), (A.2) and $`X\le R^2`$, the count in each block divided by $`N`$ is at most

```math
   10^{23}K(\log R)^{-0.26}(1+\log\min(G,X))^{-0.784}.
```

For $`R\le N^{1/4}`$ we have $`G\ge X`$. Summing with step $`\log2`$ and bounding by the first term plus an integral gives total $` \le10^{26}K(\log T)^{-0.044}`$. For $`R>N^{1/4}`$ we have $`X\ge R>\sqrt G`$, so $`1+\log\min(G,X)\ge(1+\log G)/2`$. The values of $`\log G`$ have spacing $`2\log2`$, giving $`\sum(1+\log G)^{-0.784}\le10(1+\log N)^{0.216}`$, while $`\log R\ge(\log N)/4`$. This contribution is also $`\le10^{26}K(\log T)^{-0.044}`$, or zero if there are no blocks. Delete one point from each remaining triple and add the loss in §A.1. This proves Proposition A.1 with room in the constants. ∎

---

[Previous · 31](31-ascent.md) · [Contents](README.md) · [Next · B](B-integer-test.md)
