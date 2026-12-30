# Appendix B. From finite labels to the integer test in Lean

We relate [§2.4](02-density.md) to [IntegerTransfer](../lean/IntegerTransfer.lean) and [Limit](../lean/Limit.lean). [LocalTest](../lean/LocalTest.lean) verifies the integer step from local witnesses to `LongTest`. Producing and counting the witnesses remains a paper argument. The original modulus may be too small for cancellation of nonunits after clearing denominators.

Take the finite $`P,K,(B_p,r_p)`$ of Chapter 2, with $`r_p\ge1`$ throughout, and set

```math
 M'=\prod_{p\in P}p^{R_p},\qquad R_p=K B_p+r_p .
```

This is a multiple of $`M`$. For $`u\bmod M'`$ and rational $`y`$ define $`F(u,y)`$ to mean that $`u\bmod M`$ is readable and $`y\in F_{\lambda(u)}`$. The interval endpoints and valuation caps are unchanged.

**Lemma B.1.** An interval certificate passing the test of §2.4 satisfies `LongTest` with $`K,M',F`$.

**Proof.** Take a finite index set $`B\subset\mathbb N`$ with $`3\le k=|B|<K`$. The head has a separate index outside $`B`$. Lift each residue arbitrarily to a positive integer $`n_i`$. If all are readable, at each small prime their valuations $`e_i`$ are at most $`B_p`$. The cleared polynomial `Poly` gives

```math
   \sum_i \sigma_i \prod_{j\ne i} n_j=0\pmod {p^{R_p}} .
```

Put $`T=\sum_i e_i,\ m=\max_i e_i`$ and write $`n_i=p^{e_i}v_i`$. Each term contains $`p^{T-m}`$ and $`T-m\le kB_p`$. Divide out this common factor in the integers. The surviving modulus is at least $`p^{r_p}`$. Multiplying by the unit $`(\prod_i v_i)^{-1}`$ gives the small-prime conditions of (2.8). The real sum hypothesis of `LongTest` follows by embedding the rational equality into the reals. The phase-free test rules out simultaneous satisfaction. Residues, labels and rational numbers may repeat in these lifts. ∎

**Correspondence with `Approx`.** Use the column head $`b_0`$ as index $`i`$. Let $`\mathrm{col}(n)`$ for a positive integer $`n`$ be its head after stripping the entire $`Y`$-smooth part, with arbitrary value at zero. Let $`I`$ consist of heads at most $`N`$. Multiply each column's optimal multiplier set by the head to obtain $`A(i)`$. Common positive integer multiplication preserves admissibility for two-term tails. The labels and open band imply `Readable`, excluding in particular $`n=N`$. The slightly wider band $`(N/K,N]`$ in `Covered` agrees with the requirement on the deletion set $`U`$ in §2.4. Since $`M'`$ has the same prime support, reduction of units modulo $`M`$ has all fibers of size $`\varphi(M')/\varphi(M)`$. The column choices and $`Q`$ are unchanged. Count with the original period or take the new $`P_0`$ and $`E=2P_0J_0A`$. First specify $`c<C_*`$, then secure $`Q-D>c`$ and finally allow arbitrary $`N`$ at least $`V`$, exactly as in `Approx`.

Arbitrarily close approximation for `Approx` here requires both inputs of Chapter 2. In Lean the upper input `hu` comes from the limsup identification. `MaxSpec` only specifies the extremal function. The code extrapolates neither `Approx` nor `hu` from finite samples.

The code's `NormDiff` negates the sum after common-factor division, retaining the product of units in each term. Modulo $`p^{r_p}`$ this differs from the left side of (2.8) by a unit factor. Given the real equality of the $`y_i`$ and readable labels, the old certificate excludes (2.8), so some $`p`$ fails. Use that prime as a witness for `LocalExclusion` with $`h=e_0,\ l=B_p,\ a=v_0`$. Representatives agree modulo $`M'`$ because the positive lift is taken for the entire residue class before factoring in the integers. A lift at just one prime would be insufficient.

## An alternative interface independent of the limsup theorem

[Upper](../lean/Upper.lean) directly defines the original extremal function `extremal` and proves existence of a maximizer, preservation of admissibility on dividing a selected column back down and additivity of missing counts over disjoint columns. We construct its `UpperCert` on paper from [§1.4](01-base.md). Given $`c>C_*`$ take $`Z,L`$ with $`U=B(Z,L)<c`$. For $`N`$ let $`I`$ consist of $`Z`$-rough column heads $`b`$ at most $`N`$. Put

```math
 S(b)=\{a\in S_Z:a\le L,\ ab\le N\},\qquad
 k(b)=\sum_{a\in S(b)}(1-\delta_a).
```

The definition of $`g_Z`$ and telescoping give $`k(b)=|S(b)|-g_Z(\min(L,\lfloor N/b\rfloor))`$, proving `Cost`. Uniqueness of the smooth part of each positive integer gives `Blocks`. Sum first by $`a`$. Inclusion-exclusion counts at least $`d_ZN/a-2^{\pi(Z)}`$ eligible heads. Taking $`E=2^{\pi(Z)}|S_Z\cap[1,L]|`$ gives $`(1-U)N\le \sum_b k(b)+E`$. This requires no cancellation between columns.

On the other side the `LocalExclusion` and column selections above give `LowerCert`. The theorem `ordinary_of_blocks` deduces ordinary convergence from these two hypotheses without first using the limsup theorem of Codex and Davis. Existence and counting of both families of actual certificates remain outside the Lean proof.

Extend the column functions in both constructions by the empty set or zero off their respective index sets. Take $`V=1`$ in `UpperCert`. Arbitrarily close approximation for `LowerCert` uses both inputs and §2.5. Section 2.4 alone implements a given certificate.

---

[Previous · A](A-removal.md) · [Contents](README.md)
