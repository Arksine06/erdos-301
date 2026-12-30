# 8. From genuine matches over the rationals and prime fields to general abelian groups

We give a criterion for [condition $`C_k`$](07-saturation.md). A countable abelian group need not split as the direct sum of its torsion subgroup and a torsion-free subgroup. We distinguish consistency within one match from consistency across different matches.

## 8.1. Rational directions and frames

Fix a diagonal net and $`k=3,4`$ with a fixed set $`I`$ of that many slots. Assume $`P_{k-1}`$ for weakly mixing extensions of all ergodic bases. Let $`B/X`$ be ergodic and $`\Lambda/B`$ a weakly mixing countable label bundle. Write $`L_s`$ for **forward** transport along multiplier $`s`$. Let $`R`$ be the genuine relation retained in [§4.4](04-tables.md), with $`K_i=\pi_iR`$ its image at slot $`i`$. By $`P_{k-1}`$ each projection is injective. Given $`b_i=b`$ call a label participating at this slot if its conditional probability of belonging to $`K_i`$ is positive. Take the union over $`i`$. Stationarity makes this set equivariant and measurable. When we enlarge only the base to $`H/B`$ and use the net again, the old participating set pulls back exactly. Indeed given the old environment each new endpoint separately has law $`H\mid b_i`$ by §4.4.

For a rational vector bundle $`\Lambda`$ let $`T`$ be the union of all finite equivariant families for the alternative transport $`s^{-1}L_s`$, including zero. It is a rational subspace since linear combinations of two finite families remain finite families. Use the countable construction of [Lemma 7](03-systems.md) for the essential union. After any base extension all such families lie in the pullback of $`T`$. Indeed conditionally average their uniform probabilities to the old base and threshold the positive atoms. Adjoin uniform orderings to countably many finite families, transport the orderings along arrows, take the conditional product and pass to a typical ergodic component. Each now has fixed indexing equivariant under $`s^{-1}L_s`$. Rational linear relations among these indices are constant on the ergodic base, yielding a fixed rational space $`V`$ of at most countable dimension and a measurable frame

```math
           \iota_b:V\overset{\sim}{\longrightarrow} T_b,\qquad
              L_s\iota_b(v)=\iota_{sb}(s v).
```

The frame persists in further extensions. For four slots

```math
                R_0=\{(\iota_{b_i}(c_i v))_i:v\in V\}\ \subset R ,     \tag{8.1}
```

since $`\sum_i c_i/a_i=0`$ on every genuine table. The projection from $`R/R_0`$ to each coordinate of $`\Lambda/T`$ is injective too. If a coordinate belongs to $`T`$, subtract the appropriate tuple in (8.1) to make it zero and apply the original injectivity. Here $`R/R_0`$ need not be the entire genuine relation of the quotient bundle.

**Theorem 18.** Besides $`P_{k-1}`$ above, assume the following properties of the same net for every ergodic base and every weakly mixing countable vector bundle over it.

* Over $`\mathbb F_p`$ the genuine relation satisfies $`R=0`$ almost surely.
* Over the rationals, $`R=0`$ for three slots and $`R=R_0`$ after choosing a frame for four slots, almost surely.

Then $`C_k`$ holds for weakly mixing affine Haar layers with general countable abelian label groups.

## 8.2. Injectivity into rational directions at each slot of a relation

For a general label bundle $`\Lambda`$ first rationalize and then, starting at zero, adjoin finite equivariant families in successive quotients until the quotient is weakly mixing. Put

```math
       N=0^*\ \text{in }\mathbb Q\otimes\Lambda,\qquad
       \rho:\Lambda\longrightarrow U=(\mathbb Q\otimes\Lambda)/N,\qquad
       P=\ker\rho.
```

Encode rationalization by pairs of group elements and denominators. By [§3.4](03-systems.md) $`N`$ is a rational subspace. For four slots choose a frame for $`U`$ over an ergodic base extension, carrying the original affine layer by its old conditional law. Still denote the base by $`B`$ and use the net anew on it. Preservation of the old system's conditional law keeps this extension within the scope of $`C_k`$.

If $`R`$ has nonzero torsion on a positive-measure set, taking a multiple of prime order gives a fixed $`p`$ with nonzero $`R[p]`$ on a positive-measure set. Fixed indices at the three or four slots witness this on a positive-measure subset, with each entry killed by $`p`$. Thus $`\Lambda[p]`$ has nonzero genuine relation, contrary to the prime-field assumption. The fixed-index tests can include single-endpoint order indicators, and $`\Lambda[p]`$ is a subbundle of the original weakly mixing bundle. Hence $`R`$ and each $`K_i`$ are torsion free, so the latter embed in $`\mathbb Q\otimes\Lambda`$.

Suppose the image of $`K_i`$ in the rationalization meets $`N`$ nontrivially with positive probability. Take the first stage of constructing $`N`$ with this property. It is a successor stage and the intersection embeds in the step quotient covered by finite equivariant families. Take a finite family meeting it nontrivially on a positive-measure set. Pullback to $`K_i`$ gives a nonzero finite equivariant label family over the environment, contradicting persistence of weak mixing of $`\Lambda`$ under base extension. Thus $`\rho`$ is injective on each $`K_i`$. Sending each tuple through $`\rho`$ yields a genuine relation in $`U`$ since all table equalities persist and finite indices can be recorded with their images.

For three slots we immediately have $`R=0`$, giving the conditional product for the original affine layer and hence $`C_3`$. For four slots every participating label maps by $`\rho`$ into $`T`$ and

```math
                 (\rho(r_i))_i=(\iota_{b_i}(c_i v))_i\quad (r\in R).  \tag{8.2}
```

In particular $`P`$ has no nonzero genuine relation, even after further base extension. Use participation probabilities from §8.1 or truncate new endpoint labels to finitely many original indices.

## 8.3. Consistency across samples

At each $`b`$ let all participating labels generate $`J_b`$. By (8.2), $`\rho J\subset T`$. We claim

```math
                                  J\cap P=0.                         \tag{8.3}
```

This is stronger than injectivity on any one $`K_i`$. Otherwise choose finitely many participating labels and associated slots whose sum is nonzero in $`P`$ on a positive-measure set. Use fixed indices, allowing repetitions and taking negatives directly at the corresponding slots. Given the same $`b`$ draw independent old relation environments for each label, conditioning its specified endpoint to be $`b`$. Each has positive conditional probability of hitting the corresponding $`K^l`$, so simultaneous success still has positive probability on that event. Further fix their $`\rho`$ coordinates to definite $`v_l\in V`$, retaining only nonzero ones, summing to zero. With these witnesses fixed choose a typical ergodic component $`H`$ retaining positive probability for the event. Its projection to $`B`$ is unchanged.

On $`H`$ define

```math
 \begin{split}
 M_h&=\{q\in\mathbb Q:\ \iota_b(q v_l)\in\rho K^l_h\ \forall l\},\\
 \Phi_h(q)&=\sum_l(\rho|_{K^l_h})^{-1}\iota_b(qv_l)\ \in P_b .
 \end{split}
```

These are measurable group homomorphisms with $`M_{s h}=s M_h,\ \Phi_{s h}(s q)=L_s\Phi_h(q)`$. On a positive-measure set $`1\in M_h,\ \Phi_h(1)\ne0`$ holds. Ergodicity gives a nonzero homomorphism almost surely. It must be injective. Otherwise the image is a subgroup of the rationals modulo a nonzero subgroup, hence torsion, with each $`n`$-torsion subgroup of size at most $`n`$ since every finite subset lies in the image of one cyclic group. Some fixed $`n`$ would thus give a nonzero finite equivariant family in $`P`$, a contradiction.

A nonzero additive subgroup $`M`$ of the rationals is determined by its valuation infima at all primes, allowing $`-\infty`$. Indeed for nonzero $`q`$ satisfying all lower bounds, choose $`q_0\in M\setminus0`$. At each of the finitely many places with $`v_p(q_0)>v_p(q)`$ adjoin an element with valuation at most $`v_p(q)`$. Clearing denominators and taking the gcd shows that these elements generate a group containing $`q`$. Since

```math
                   \inf_{q\in M_h\setminus0}v_p(q)-v_p(z_p)
```

is arrow invariant it is constant on $`H`$. Thus $`M_h`$ reads only $`x`$.

Now sample genuine tables anew over $`H`$ along the same net. The probability that all four slots satisfy $`1\in M_{h_i}`$ tends to $`\Pr(1\in M_h)>0`$ by base diagonality. On this event use the nonzero $`P`$ labels $`\Phi_{h_i}(c_i)`$, setting a slot's label to zero outside its domain. Their transported sum at the root is $`\Phi_h(\sum_i c_i/a_i)=0`$. Every argument $`c_i/a_i`$ belongs to $`M_h`$. This gives a positive limiting probability of genuine matching, contradicting §8.2 for $`P`$ and proving (8.3).

## 8.4. Completing rational multiples while retaining the original layer

By (8.3) view $`J_b`$ as a subgroup of $`V`$ with transport multiplication by $`s`$. Its rational span is invariant along arrows, hence a fixed subspace $`V_1`$ since $`B`$ is ergodic and $`V`$ countable. Countably many finite equivariant families cover $`V_1/J_b`$. For each fixed nonzero $`v\in V_1`$ the rational line it generates meets $`J_b`$ nontrivially. In the quotient image of that line the subgroup killed by each positive integer has size at most that integer and is equivariant along arrows.

Let $`G/B`$ be the original weakly mixing affine Haar layer and $`G_J`$ the restriction factor from labels $`J`$. Extend the translation of $`G_J`$ from $`J_{sb}`$ to $`V_1`$ by tree edges and successive roots as in [§§3.1 and 3.4](03-systems.md). Thus an affine reciprocal Haar layer $`Q`$ over $`B`$ covers $`G_J`$. The finite families covering the quotient labels give compactness of $`Q/G_J`$. The extension $`Q/B`$ is weakly mixing, including the trivial case $`J=0`$.

Take $`G'=G\times_{G_J}Q`$ and use $`B'=D(G'/B)`$ as new base, passing to a typical ergodic component. Both marginals $`G,Q`$ retain their original individual conditional laws over the new base and $`G'/B'`$ is weakly mixing. Now $`Q\vee B'`$ is an affine reciprocal Haar layer over the new base. The system $`G'`$ is generated by $`G,Q,B'`$. We no longer require a conditional product identity among them in the chosen component.

Write $`Z=G_{J^*},\ M=Z\vee Q\vee B'`$. By [Lemmas 6 and 7](03-systems.md), $`G/Z`$ is weakly mixing and $`Z/G_J`$ distal. Since $`Q/G_J`$ is compact and $`B'/B`$ distal, both $`M/Z`$ and $`M/(Q\vee B')`$ are distal. Thus $`G\mid M=G\mid Z`$ and $`G'/M`$ is a pullback of this weakly mixing layer, giving $`M=D(G'/(Q\vee B'))`$.

It remains to verify part 3 of $`C_4`$. In the original environment the $`G_i`$ already have conditional product law given the $`Z_i`$. Indeed any label tuple with a slot outside $`J^*`$ has almost surely vanishing product moment. At a genuine table the modulus of this moment is exactly the matching indicator. Pass membership indicators to the limit by countable slot enumerations. All participants lie in $`J`$. Thus independent Haar translation averages over the annihilators of $`J^*`$ at each endpoint preserve every Fourier coefficient and hence the law. This gives precisely the conditional product given $`Z_i`$.

Retain the old kernel coordinate in the single-axis environment of $`G'/B'`$. Its distribution and projections persist by the pullback rule of [§4.4](04-tables.md). Over the new environment together with all $`Z_i`$, the joint law of the $`G_i`$ is therefore a product of weakly mixing pullbacks, while the joint extension by the $`M_i`$ is distal over this base. Lemma 6 gives conditional independence of the two parts. Since $`G'_i`$ is generated by $`G_i,M_i`$ alone, given the new environment and all $`M_i`$ the $`G'_i`$ are independent with the original laws $`G'\mid M_i`$. This proves $`C_4`$ and Theorem 18. ∎

---

[Previous · 7](07-saturation.md) · [Contents](README.md) · [Next · 9](09-membership.md)
