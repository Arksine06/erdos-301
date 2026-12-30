# 14. Excluding one-dimensional equivariant families in the relation quotient

Assume [§9.1(1)](09-membership.md) and both equality tests of [§12.1](12-real.md). For four slots assume also [Proposition 30](13-probes.md). Let $`A/B`$ be a weakly mixing countable rational vector bundle with $`B/X`$ ergodic. Use the frame of [§8.1](08-fields.md) for four slots. For three slots take no preliminary quotient. Write

```math
 \begin{array}{c|cc}
      & R^\dagger & A^\dagger\\ \hline
   k=4 & R/R_0 & A/T\\
   k=3 & R & A .
 \end{array}
```

In the single-axis environment $`R^\dagger`$ projects injectively into each $`A^\dagger_{b_i}`$.

**Proposition 31.** On the single-axis environment and every stationary extension thereof, $`R^\dagger`$ has no nonzero finite equivariant label family on a set of positive measure for either transport $`L_s`$ or $`s^{-1}L_s`$. Over $`\mathbb F_p`$ the same holds for $`R^\dagger=R`$ and $`L_s`$.

## 14.1. Fixing quotient vectors

Write the transport as $`s^{-\delta}L_s`$ with $`\delta=0,1`$. On $`A^\dagger`$ take the union of all finite equivariant families for each transport and adjoin frames separately as in §8.1. Denote the resulting ergodic extension of the base again by $`B`$. Resample with the same net over this base. If some extension of the old single-axis environment gave a counterexample, retain the old projection and take a relative product to preserve the counterexample. Only the original endpoint base points, group operations and countably many determining relation membership indicators need be retained. These and the original frame have exactly the old projected law in the new environment. Alternatively take conditional averages over this projection and threshold the positive atom masses. This does not prescribe a joint law of new endpoints in the old limit.

If a nonzero finite family exists, restrict to the positive-measure invariant part where it does and sample a nonzero label uniformly, obtaining a new stationary law. Every $`b_i`$ still has its original ergodic law. By conditional averaging given $`b_i`$, each nonzero quotient projection belongs to the corresponding union of finite families. Record these vectors in the fixed frame. The values are countable and invariant, so we can fix nonzero quotient sections $`v_i`$ satisfying

```math
                  L_s v_i(b)=s^\delta v_i(sb).
```

The event $`E`$ that $`R^\dagger`$ contains these endpoints in the single-axis environment is invariant and has positive measure. Existence of a lift is a countable disjunction, so the added random label need not be realized on genuine tables.

For three slots or over $`\mathbb F_p`$, transport $`L_s`$ is already excluded by weak mixing of $`A`$. For three slots with $`\delta=1`$ the original relation membership has positive limiting probability on genuine tables and the frame gives $`\sum_{i\in I}v_i/a_i=0`$. Any nonzero coordinate row, extended by zero at the missing position, contradicts (12.2). It remains to treat four rational slots.

Choose measurable representatives $`e_i`$ in $`A`$ of the $`v_i`$. On $`E`$ any lift has the form

```math
                         (e_i(b_i)+\iota_{b_i}(w_i))_i\in R.
```

where $`\iota_b:V\to T_b`$, $`V=\mathbb Q^{(J)}`$. Some fixed tuple $`w_i`$ has positive probability in the limit, so the same genuine table match has positive limiting probability. Projecting to the quotient gives $`\sum_i a_i^{-\delta}v_i=0`$ in the frame. For $`\delta=1`$, (12.2) gives $`v_i=c_i v`$ and we may choose $`e_i=c_i e`$. For $`\delta=0`$, $`\sum_i v_i=0`$ and we may choose $`\sum_i e_i=0`$. After changing representatives we can again fix a tuple $`w_i`$ on a positive part of $`E`$.

Put $`\lambda_s=s^{1-\delta}`$ and define $`\alpha_i`$ by

```math
         L_s e_i(b)=s^\delta\big(e_i(sb)+\iota_{sb}(\alpha_i(s,b))\big).
```

The two-step rule is

```math
               \alpha_i(hs,b)=\alpha_i(h,sb)+\lambda_h\alpha_i(s,b).
```

On $`E`$ the difference $`w_i/c_i-w_j/c_j`$ is independent of the lift, since lifts differ by elements of $`R_0`$. Transport along a common arrow followed by multiplication by $`s^{-\delta}`$ sends the difference to

```math
        \lambda_s(w_i/c_i-w_j/c_j)
                   +\alpha_i(s,b_i)/c_i-\alpha_j(s,b_j)/c_j.          \tag{14.1}
```

## 14.2. Preserving countable values under descent

Let $`D=D(B/X)`$. We claim there are $`V`$-valued transfers $`P_i`$ and cocycles $`r_i`$ depending only on $`D`$ with

```math
          \alpha_i(s,b)=P_i(sb)-\lambda_sP_i(b)+r_i(s,d).             \tag{14.2}
```

Fix $`i\ne j`$. The original two-end law is $`B\times_X B`$. The conditional probability of $`E`$ given $`b_i,b_j`$ is invariant, hence depends only on $`d_i,d_j`$ by weak mixing of $`B/D`$. On the set of $`D`$ pairs where this probability is positive, let $`k(b_i,b_j)`$ be the mode of the conditional distribution of the difference given $`b_i,b_j`$ and $`E`$. On a countable set a maximal mass is attained with only finitely many ties. Choose the least tied vector in lexicographic order for a fixed ordered basis. Translation and positive rational scaling preserve that order, so $`k`$ transforms by (14.1).

Normalize the original law restricted to this pair set. Its $`d_i`$ marginal remains the original ergodic law. Given $`d_i`$ sample independent $`b,b'`$ from $`B\mid d_i`$ and independently sample two copies of the opposite endpoint $`(d_j,y),(d'_j,y')`$, using the conditional law of the pair set at the base and $`B\mid d_j,B\mid d'_j`$ on the fibers. Put

```math
                  \Delta=k(b,y)-k(b',y)-k(b,y')+k(b',y').
```

Under $`s`$ it becomes $`\lambda_s\Delta`$. When $`\lambda_s=1`$, invariants depend only on the three $`D`$ points. Swapping $`b,b'`$ reverses the sign, forcing zero. When $`\lambda_s=s`$, the invariant $`\Delta/t`$ is independent of $`X`$ by ergodicity of $`X`$. For any fixed nonzero real vector $`w`$, nonatomicity of time gives probability zero to $`tw\in V`$. Again $`\Delta=0`$.

Thus $`k(b,y)-k(b',y)`$ depends only on $`b,b'`$. Call it $`K(b,b')`$. Using one common $`y`$ with three samples conditional on the same $`d_i`$ gives $`K(b,b')+K(b',b'')=K(b,b'')`$. Define $`P_i(b)/c_i`$ as the mode of $`K(b,b'')`$ given $`b`$, breaking ties as before. Translation equivariance gives $`K(b,b')=(P_i(b)-P_i(b'))/c_i`$. By (14.1), independent samples given $`d_i`$ now give the same $`\alpha_i(s,b)-P_i(sb)+\lambda_sP_i(b)`$, proving (14.2).

Change representatives to $`e_i+\iota(P_i)`$. The new errors are $`r_i`$. For $`\delta=1`$ apply descent to one representative $`e`$ only, so we retain $`e_i=c_i e,\ r_i=c_i r`$. For $`\delta=0`$ originally $`\sum_i\alpha_i=0`$. The difference of $`\sum_iP_i`$ on two samples given $`d`$ is therefore multiplied by $`s`$ under transport. Dividing by $`t`$ and using countability again shows it vanishes. Thus $`\sum_iP_i`$ depends only on $`D`$. Subtract this sum from one $`P_i`$ and adjust $`r_i`$ accordingly. The new representatives satisfy $`\sum_i e_i=0,\ \sum_i r_i=0`$.

## 14.3. Inverse transport coefficients and real cocycles

With the new representatives again fix $`w_i`$ on $`E`$ so that the match has positive limiting probability. Inverse transport gives

```math
      L_a^{-1}(e_i(ab)+\iota_{ab}(w))
        =a^{-\delta}e_i(b)+\iota_b\big((w-r_i(a,d))/a\big).           \tag{14.3}
```

Indeed, forward transport of the first term gives lower-layer contribution $`a^{-\delta}a^\delta r_i=r_i`$. To reach $`w`$ the remaining term before transport must be $`(w-r_i)/a`$. Our normalization gives $`\sum_i a_i^{-\delta}e_i(b)=0`$ on each genuine table, so the full match of positive limiting probability implies

```math
                        \sum_i w_i/t_i=\sum_i r_i(a_i,d)/t_i .        \tag{14.4}
```

This identity is the same for both values of $`\delta`$. Embed $`V`$ into the countable real product $`L=\mathbb R^J`$. Transfers found in $`L`$ may have infinite support.

For $`\delta=1`$ we have $`r_i=c_i r`$ with $`r`$ an ordinary additive cocycle. Any coordinate failing to be a real coboundary would exclude positive probability in (14.4) by (13.2). Solve coordinatewise to obtain $`r(s,d)=F(sd)-F(d)`$ with $`F`$ valued in $`L`$. On the same match

```math
                      \sum_i (w_i-c_i F(d_i))/t_i=0 .
```

since the genuine table equation cancels the root term. For $`\delta=0`$, $`b_i(s,d)=r_i(s,d)/(s t)`$ are ordinary additive cocycles summing to zero on every arrow. By (13.3), $`b_i(s,d)=F_i(sd)-F_i(d)`$ with $`\sum_i F_i=C`$ a constant vector. On the same match

```math
                     \sum_i\big(w_i/t_i-F_i(d_i)\big)+C=0.
```

This uses precisely the coefficients of (14.4), with no extra $`a_i`$ on the right.

## 14.4. Returning to the original group

Apply (12.1) to the **whole** $`L`$-valued identity, absorbing any constant into one endpoint. If any endpoint observable has no positive-measure affine piece, the limiting match probability must vanish. Thus in the first case $`F(d)=u+t v`$ on a positive-measure set, and in the second $`F_i(d)=u/t+v`$ on such a set.

Every such set has a positive-measure return for some fixed $`s\ne1`$. Otherwise almost every finite smooth column has at most one hit. Conditional uniformity and column lengths tending to infinity in probability then give measure zero by [Chapter 1](01-base.md). In the first case the return gives $`(s-1)t v\in V`$. Time is nonatomic and $`V`$ countable, so $`v=0`$. Throughout the saturation of the set, $`F-u\in V`$ since increments lie in $`V`$. In the second case the return gives $`(1-s)u\in V`$, hence $`u\in V`$. Set $`H=t(F_i-v)`$. On this piece $`H\in V`$ and $`H(sd)-sH(d)=r_i(s,d)`$, so $`H`$ remains in $`V`$ throughout the saturation. Ergodicity makes the saturation conull.

In either case, for some $`i`$ there is a $`V`$-valued $`H`$ with $`r_i(s,d)=H(sd)-\lambda_s H(d)`$, taking $`c_i(F-u)`$ in the first case. Adding $`\iota(H)`$ to the representative kills the error without changing its nonzero quotient projection. For $`\delta=0`$ this contradicts weak mixing of $`A`$. For $`\delta=1`$ it contradicts the definition of $`T`$. This proves Proposition 31. ∎

---

[Previous · 13](13-probes.md) · [Contents](README.md) · [Next · 15](15-rank.md)
