# 26. Additive lifts and splittings modulo compact subgroups

We prove M of [§13.1](13-probes.md), allowing groups with varying valuation parameters. We use [Proposition 49 and Lemma 50](24-compact.md) and [Lemma 51](25-cochains.md). Let $`B/X`$ be an ergodic base satisfying (24.3). Additivity throughout refers to the **external parameter**, independently of the base arrows.

For any integer sequence $`v=(v_p)`$ define
```math
   D_v=\mathbb R\times\prod\nolimits'_p(\mathbb Q_p,p^{-v_p}\mathbb Z_p).
```
Normalizing the finite places by multiplication by $`p^{v_p}`$ gives the usual additive adele group $`\mathbb A=D_0`$. Use this topology even if $`v_p`$ is nonzero at infinitely many places. Nonzero rational dilations are automorphisms.

**Proposition 52 (M).**

1. If an additive map $`P:D_v\to H_c`$ has a measurable $`Z`$-valued representative, it has a continuous additive lift $`\Gamma:D_v\to Z`$ representing $`P`$ at every point.
2. If a measurable additive map $`C:D_v\to Z`$ has zero class at every point, there exist continuous additive maps $`F:D_v\to M,\ G:D_v\to Z`$ with $`C=\partial F+G`$ and $`G(h)\in Z_c`$ for every parameter.

Both statements apply to the additive real group by first precomposing with the real projection of $`\mathbb A`$ and then restricting to the real line. This supplies M as needed in [Lemma 29](13-probes.md). All choices can be made jointly in standard probability parameters.

## 26.1. Reduction to a compact parameter

Identify $`D_v`$ with $`\mathbb A`$. Under the **plus sign** convention of [Chapter 21](21-homogeneous.md) use the kernel embedding
```math
                 i(q)=(-q,(q)_p),\qquad \mathbb A/i(\mathbb Q)=T.
```
This convention concerns the section of the parameter group. When extracting translation coefficients one must retain the minus sign from the other convention. Choose a Borel section $`\sigma`$, for example by translating the finite part into the integral subgroup and the real part into $`[0,1)`$. Write
```math
   \sigma(h)+\sigma(k)-\sigma(h+k)=i(\gamma(h,k)).
```
Then $`\gamma`$ is a rational-valued 2-cocycle. Haar probability on the section times counting measure on $`i(\mathbb Q)`$ gives Haar measure on $`\mathbb A`$ by translation invariance, since $`\gamma`$ only translates the countable index.

**Proof of part 1.** Choose separately $`b_0\in Z`$ representing $`P(i(1))`$ and let $`b(h)`$ represent $`P(\sigma(h))`$. We do not define $`b_0`$ by $`b(0)`$. Both groups are rational vector spaces, so additivity implies rational linearity. Proposition 49 gives a measurable decomposition
```math
             \delta b-\gamma b_0=\partial A+B^c,\qquad B^c\in Z_c
```
with 2-cochains on the right and membership understood pointwise. Since $`\partial\delta A=-\delta B^c`$, the cochain $`\delta A`$ takes values in $`I_\infty\oplus M_c`$. By Lemma 51 take a 2-cochain $`J`$ in this subgroup with $`\delta J=\delta A`$. Then $`A-J,B^c+\partial J`$ are 2-cocycles with values in $`M,Z_c`$ respectively. Apply the same lemma to write them as $`\delta a,\delta b^c`$. Set $`b'=b-\partial a-b^c`$. This retains the original class for almost every parameter and satisfies $`\delta b'=\gamma b_0`$. Hence
```math
                    \Gamma(\sigma(h)+i(q))=b'(h)+q b_0
```
is additive for almost every pair. Correct it to a continuous homomorphism by §25.1. Express **every** point as the difference of two good points to obtain the required class, avoiding restriction of an almost everywhere identity to a Haar-null set. ∎

**Proof of part 2.** Decompose $`C(i(1))=\partial F_0+G_0`$ separately and choose a measurable decomposition $`C(\sigma(h))=\partial A(h)+B^c(h)`$ on the section. Since
```math
      \partial(\delta A-\gamma F_0)=-(\delta B^c-\gamma G_0)
```
the first parenthesized expression is a 2-cocycle with values in $`I_\infty\oplus M_c`$. Choose a 1-cochain $`J`$ in this subgroup with $`\delta J=\delta A-\gamma F_0`$. At $`\sigma(h)+i(q)`$ take the pair
```math
         (A(h)-J(h)+qF_0,\ B^c(h)+\partial J(h)+qG_0).
```
Correct both maps as above. Before correction the required splitting and membership hold almost everywhere. Afterwards they hold at every point by taking differences of good points. ∎

The splitting uses vanishing in degree two. The lift also uses degree three.

## 26.2. Extracting additive coefficients

**Lemma 53.** Let $`P_0`$ be a standard probability space. Each continuous additive map $`U:D_v\to L^0(P_0,T)`$ has a representation
```math
    U(y)=[r y_\infty,(w_p y_p)_p],\qquad
       (p^{-v_p}w_p)_p\in\mathbb A_f.                                 \tag{26.1}
```
with unique measurable coefficients $`r,w_p`$ on $`P_0`$. The identity holds for each $`y`$ in $`L^0`$. If $`U:D_v\to M`$ or a map into $`Z`$ takes all its values in $`M_c`$ or $`Z_c`$ respectively, then under normalization by $`j_x`$ at the base point $`x`$ or $`j_{x'}`$ at the target $`x'`$ of an arrow, it has the form
```math
                        j_x((w'_p y_p)_p),
      \qquad \big(p^{-v_p}w'_p\big)_p\in K(k)                         \tag{26.2}
```
with one admissible $`k`$ for all points and arrows. Interpret $`x`$ in the formula according to the position.

**Proof.** Evaluate at the rational number one, take a joint version, and apply §25.1 samplewise to correct almost everywhere additivity to a continuous character. This character is trivial on some open subgroup of $`\prod p^{-v_p}\mathbb Z_p`$, since a sufficiently short arc of the circle contains no nontrivial subgroup. On each $`\mathbb Q_p`$, compatible finite characters on the sequence of balls $`p^{-j}\mathbb Z_p`$ give a unique coefficient. At the real place use the usual real frequency. Finite-support inputs are dense, giving (26.1) at one. Recover the coefficients by Borel inversion of the injective map to character values on a countable dense set. For each fixed $`y`$ use a difference of two good points. For a rational direction $`q`$ evaluate at $`qy`$, since $`T`$ is uniquely divisible.

For compact-valued maps, take sparse representatives and multiply by $`z_p`$ at the appropriate point. The resulting additive maps into $`L^0(\mathbb Q_p)`$ at individual places are measurable and hence continuous. The translation-difference argument above gives continuous homomorphisms samplewise. The image of the real line is connected and therefore zero. For a different prime $`l`$, multiplying an input there by $`l^n`$ sends it to zero while preserving the $`p`$-adic absolute value of its image, so that image is zero. At the same prime, rational linearity and density give multiplication by a coefficient $`w'_p`$. The single input $`y_\infty=0,\ y_p=p^{-v_p}`$ supplies the uniform profile in (26.2). For any given $`y`$ only finitely many places leave the specified balls, so the formula still applies. To compare with (26.1), take a common countable dense set of inputs and compare continuous characters pointwise. This removes any ambiguity from the rational diagonal. ∎

---

[25](25-cochains.md) ← [Contents](README.md) → [27](27-frozen-classes.md)
