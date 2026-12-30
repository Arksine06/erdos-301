# 6. Extracting an abelian affine layer from conditional correlation

We use ordered arrays and saturation from [OpenAI, *Rokhlin's multiple-mixing problem for one transformation*, 0364b3e, §3](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Rokhlins-multiple-mixing-problem-for-one-transformation-September-23-2026/build/sections/03-arrays.tex) and part 1 of [*Common exact lines*, §4, for deterministic squares](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Rokhlins-multiple-mixing-problem-for-one-transformation-September-23-2026/build/sections/04-operators.tex#L559-L629). We do not invoke its mixing conclusion for a single transformation. Each row and column here needs its own environment, and the original system acts by partial dilations.

**Theorem 15.** Given any [diagonal net](04-tables.md) of §4.3, fix $`k=3`$ or 4 positions $`I`$, an ergodic $`B/X`$ and a weakly mixing $`W/B`$. Assume $`P_{k-1}`$ only for this extension. In the single-axis environment for $`I`$ suppose at a fixed slot $`i`$ a function $`g\in L^2(W)`$ satisfies $`\mathbb E(g\mid B)=0`$ and there are fixed bounded tests $`f_j`$ in the other slots with

```math
          \mathbb E\left[g(w_i)\prod_{j\ne i}f_j(w_j)
                          \ \middle|\ \text{single-axis environment}\right]\ne0,     \tag{6.1}
```

Then a stationary joining exists with factors $`H\supset B`$, $`W`$ and a weakly mixing affine Haar layer $`G_1/H`$ over $`H`$ with countable abelian labels, such that

```math
                    W\mid H=W\mid B,\qquad
                         \mathbb E(g\mid G_1)\ne0 .                   \tag{6.2}
```

Both $`H`$ and the joining can be taken ergodic. We read (6.1) on the limiting probability space, avoiding any need to integrate unbounded functions under varying anchor densities.

## 6.1. Ordered iteration of an experiment

Retaining only $`I`$ and reanchoring within it preserves all three net properties by [§4.3](04-tables.md). Index vertices by $`I^n`$ with table $`a^j`$ on axis $`j`$. For bounded measurable $`F`$ use the average

```math
 \lim_{\alpha_1}\cdots\lim_{\alpha_n}
 \int_X \sum_{a^1,\ldots,a^n}
      F(x,a^1,\ldots,a^n)\prod_{j=1}^n w_{\alpha_j}(x,a^j)\,d\mu(x).    \tag{6.3}
```

These are repeated ultrafilter limits along the same net, innermost first. We may sample $`b`$ over $`x`$ from $`B\mid x`$, then $`w`$ over $`b`$ from $`W\mid b`$, integrating out their tests first. Vertex $`\mathbf i`$ has multiplier $`r_{\mathbf i}=\prod_j a^j_{i_j}`$.

We verify four facts about (6.3).

1. The mass is 1 and the absolute value $`\le\|F\|_\infty`$. At the last index the outer tables have fixed finite supports and the other density product is fixed and bounded. For the constant test 1 anchor marginal convergence removes one weight. Induction gives the claim and existence of the bounded ultrafilter limits. Each inner limit tested against arbitrary bounded $`h(x)`$ is bounded in modulus by $`\|F\|_\infty\int|h|\,d\mu`$, hence gives a bounded conditional function of $`x`$. This function can depend on the fixed outer tuple of multipliers, with countably many possibilities. We need no countable additivity of (6.3) on all measurable $`F`$.
2. All vertices are admissible with mass 1, and on every fixed measurable partition their $`X`$ readings asymptotically agree with the anchor. Indeed fix the old multiplier $`r`$. The last-axis endpoint agrees asymptotically with the origin on the domain indicator of $`r`$ and on every fixed admissible base reading $`\phi\circ T_r`$. Iterate over axes, using finite cells first for bounded complex functions. Thus the single-slot $`B,W`$ marginals have the original laws.
3. A common fixed move $`s`$ preserves (6.3) between the forward and inverse domains with all axis multipliers retained. For fixed bounded measurable tests of the multipliers, the single-axis case follows from total variation. In several axes fix the first multiplier tuple $`a`$ and form the conditional function $`H_a(x)`$ from the remaining axes. By induction changing $`x`$ to $`s x`$ in the inner test gives $`H_a(sx)`$, as seen by testing against all $`h(x)`$ on the domain and changing variables. This holds simultaneously for countably many $`a`$. Apply total variation on the first axis to the bounded family $`H_a`$. Domain discrepancies vanish by part 2. Conditional covariance handles $`b,w`$.
4. Fixing any one axis gives the lower-dimensional distribution for the face vertices and joint kernel. To fix the first axis at position $`j`$ first fix its multiplier tuple $`a`$. Face tests read only $`a_j x`$ and the remaining multipliers. Move the inner axes by the fixed $`a_j`$ using part 3 to obtain $`H(a_jx)`$ with $`H`$ independent of $`a`$. Apply endpoint marginal convergence outside. For any other axis treat the first multiplier tuple as an outer parameter and use the lower-dimensional statement inside. The argument includes $`B,W`$ and kernel tests since the single root given $`a_j b`$ retains its original conditional law after rerooting. Faces retain the order of remaining axes.

At each level encode $`(b_{\mathbf i})`$ and the joint kernel $`K`$ of all $`W`$ endpoints given $`b`$ and the multipliers as the environment $`E_n`$. Level zero is $`B`$. As in [§4.4](04-tables.md) take continuous test limits in compact encodings to obtain countably additive probabilities. Face kernels are the corresponding marginals. By part 4 the face maps preserve probability and the face identities persist. Resample all $`W`$ states from the kernel. Part 3 gives stationarity of all laws and projections. If the environment witnessing (6.1) has extra data, project first to the data recording the full kernel. It contains the conditional law of all $`W`$ endpoints given the old environment, so (6.1) persists.

Given $`E_n`$ the $`k-1`$ whole slices obtained by fixing the last axis at $`k-1`$ distinct values are independent with their respective face kernels. Indeed fix the first $`n-1`$ multiplier tuples. A product test on a slice is a bounded test at one endpoint of the last axis, extended by zero. By $`P_{k-1}(W/B)`$ the squared difference between the joint moment and the product of the $`k-1`$ individual slice moments tends to zero. Handle the finitely many fixed outer multipliers and bounded weights termwise. After taking outer limits the square is read from the actual joint kernel in the environment. Thus the limit kernel satisfies independence on a countable determining family. Fewer slices work too. This is the only use of $`P_{k-1}`$ in this chapter.

## 6.2. Enlarging the local state

Consider a larger class of objects. Environments $`E_n`$ retain probability-preserving face projections with the face identities and compatibility over $`X`$. The level-zero environments may differ among vertices, each containing its own $`B`$ coordinate. All levels retain stationary joint laws compatible with common dilation. The local state maps $`V\to U\to E_0`$ and $`V\to W`$ preserve their common $`B`$ coordinate. The law $`\eta_u`$ of $`V`$ given $`U`$ projects on $`W`$ to the original $`W\mid B`$. Level $`n`$ consists of a joint probability on $`e\in E_n`$ and $`(v_{\mathbf i})\in V^{I^n}`$, with level zero the original law of $`V`$. Write $`\mathscr P_n=(e,(u_{\mathbf i})_{\mathbf i})`$ for the full parameters.

Impose two conditions.

* Given $`e`$ each face has the lower-dimensional law conditional on its own face environment. Every proper subfamily of complete last-axis slices is independent.
* Given $`\mathscr P_n`$ each proper subfamily of complete last-axis slices is independent with each slice having the lower-dimensional law conditional on its own full parameters.

Initially use §6.1 with $`V=W,\ U=E_0=B`$, where the environment determines all $`u_{\mathbf i}`$. Extensions may enlarge all the data simultaneously, preserving projections of level laws, face maps and $`W`$ readings, commuting with arrows. We make no prior assumption that old conditional laws persist under enlarged environments. Countable inverse limits stay in this class. For bounded tests from any old stage, pass later conditional identities to the limit by martingale convergence using uniform bounds on conditional product factors. Countable determining families suffice throughout.

Saturate simultaneously for

```math
 \mathscr P_n,\qquad
 \mathscr G_{n,j}=\mathscr P_n\vee
                 \sigma(\text{all states outside slice }j\text{ of the last axis}).
```

This means that in any extension, the conditional expectation of each old joint test given either enlarged field equals its conditional expectation given the corresponding old field. Use the projection norm argument of [§5.3](05-reduction.md), revisiting countable dense tests from every stage and level and both types of fields. Fix a saturated object.

**Absorbing the first axis into local states.** Fix $`a\in I,\ R\subset I\setminus\{a\},\ |R|\le k-2`$. Use level $`n+1`$ as the new level $`n`$ and take

```math
 E'_n=E_{n+1},\quad V'=(e_1,(v_c)_{c\in I}),\quad
 U'=(e_1,(u_c)_{c\in I},(v_c)_{c\in R}).
```

Each new cell reads a whole former first-axis line. Here $`e_1`$ is **that cell's own line environment**, determined by the larger environment and allowed to vary across cells. Project to the old object by fixing the first axis at $`a`$, reading $`v_a`$ locally. Given $`U'`$ the law of $`v_a`$ is $`\eta_{u_a}`$ by level-one conditional independence on proper subfamilies. The face and last-axis requirements given the new environment follow from the old ones. To use this as an extension we must still prove the last-axis condition given the new full parameters.

Induct on $`|R|`$, with the empty case given. Let $`n\ge1`$ and fix the original $`\mathscr P_{n+1}`$. Omitting last-axis slice $`j_0`$ leaves independent complete slices $`X_j`$. Let $`A_j`$ denote the parts with first-axis indices in $`R`$ and $`A_*`$ the same part of the omitted slice. Given all $`X_j`$, reveal $`A_*`$ successively by first-axis values $`c\in R`$. Let $`R'`$ be the already revealed values. Use the construction with $`R'`$ as the known part and project to $`c`$. By induction this is an allowed extension. Its $`\mathscr G'_{n,j_0}`$ consists exactly of the original full parameters, all $`X_j`$ and the revealed part of the omitted slice. By saturation for $`\mathscr G_{n,j_0}`$ the current conditional law uses only the full parameters of the fixed $`c`$ face and its states outside the omitted slice. It does not read other rows, including the previously revealed portion.

Multiplying these kernels shows that the law of $`A_*`$ given the original full parameters and all $`X_j`$ reads only the original full parameters and $`(A_j)`$. Hence after specifying the individual $`A_j`$, conditioning further on $`A_*`$ leaves the independent product of the other slices separately conditioned on their own $`A_j`$. Each slice law reads only its new full parameters since its original law read only its original full parameters and $`A_j`$ is precisely its new information. This works for any omitted slice, completing induction.

## 6.3. From ordered arrays to a deterministic square

Condition at level two on the full parameters, indexing rows by the first axis and columns by the last. Fix a typical conditional square. Write $`\lambda_l`$ for the level-one state law given the line environment and full parameters $`l`$. The resulting joint law has these properties.

1. Every proper subfamily of whole columns is independent, each with its own $`\lambda_l`$ by the last-axis condition. The same holds for whole rows. Reveal them successively, taking the known rows as $`R`$ when reading row $`a`$, using the extension of §6.2 and saturation for $`\mathscr P_1`$. At most $`k-2`$ rows are already known.
2. Given at most $`k-2`$ whole rows, every proper subfamily of whole columns stays independent, each conditioned on its own known row entries. This follows from the last-axis condition in the constructed extension of §6.2. Given also all columns except $`j_0`$, the missing cell in any unknown row $`a`$ has that row's conditional law given its own other entries. Use saturation for $`\mathscr G_{1,j_0}`$ in the same extension.
3. Partition rows into three nonempty groups $`P,A,B'`$ and columns into three nonempty groups $`r,s,t`$. Treat each intersection rectangle as a grouped cell. In any grouped row or column the three cells are pairwise independent. Given the whole rows $`P`$, any two column groups are independent and conditioned on their respective $`P`$ parts, by 1 and 2. Given also the whole columns $`r,s`$, the conditional law of $`A\times t`$ is that of rows $`A`$ given their own $`r,s`$ parts. Indeed leave one column $`j_0`$ in $`t`$. First condition on all other columns and reveal $`A\times\{j_0\}`$ row by row. Part 2 gives the product of the row laws conditioned on their own remaining entries, since at most $`|P|+|A|-1\le k-2`$ known rows are needed. Return to the desired conditioning. Among the additional columns $`t\setminus\{j_0\}`$ the kernel reads only the $`A`$ parts. Given rows $`P`$ and columns $`r,s`$ these parts have independent cell marginals by 2 since $`P\cup A`$ is a proper subfamily. Integration thus gives exactly the stated conditional law of group $`A`$. All group orderings are allowed.

**External input for deterministic squares.** For a line law $`\lambda`$ define its active space at cell $`i`$ as the closed span in that cell's marginal $`L^2`$ of conditional expectations onto it of bounded functions of the other cells. An **exact tuple** consists of modulus-one functions, one per cell, whose product is almost surely constant under $`\lambda`$. Their complex spans are **exact lines**. When $`k\ge3`$ and every proper subfamily is independent, exact lines form a countable abelian group with identity the constants. Indeed if $`a_j`$ are the absolute means then $`a_j=\prod_{\ell\ne j}a_\ell`$, so either all equal 1 or all are zero. Applied to quotients of tuples this gives orthogonality of distinct exact lines and uniqueness of the partner lines determined by one slot. Separability gives countability. Every exact line belongs to the active space since it is recoverable from the other entries.

Part 3 supplies the three deterministic kernel conditions of [OpenAI §4, lines 82–102](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Rokhlins-multiple-mixing-problem-for-one-transformation-September-23-2026/build/sections/04-operators.tex#L82-L102). By part 1 of *Common exact lines* there, the row and column active projections at each cell commute and the intersection is spanned by their common exact lines. The deterministic consequence used here requires consistency of marginals and conditional probabilities at the shared cell. Different rows and columns may have different line laws.

We detail why different environments cause no change, following the [rectangle operator proof](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Rokhlins-multiple-mixing-problem-for-one-transformation-September-23-2026/build/sections/04-operators.tex#L104-L550).

* In a three-by-three grouping write $`z,c,d`$ for the first row and $`z,x,y`$ for the first column. Given $`z`$ the pairs $`(c,d),(x,y)`$ are independent with unchanged single-variable laws. Unconditionally the entries within each pair are independent. In the lower right two-by-two block denote the right-to-left Markov operators along rows two and three given $`x,y`$ by $`F,G`$ and the bottom-to-top operators along columns two and three given $`c,d`$ by $`K,N`$. Given the first row and column, conditional expectation between the joint $`L^2`$ spaces of the two remaining columns acts on single-cell functions by the respective row operators and in reverse by their adjoints, by part 3. Computing conditional expectations between diagonally opposite cells in two orders yields $`FN=KG,\ F^*K=NG^*`$.
* The essential closed span of the ranges of each operator family is the target cell's active space in that direction, by weighting the conditioning variable by arbitrary bounded functions and integrating. By the rectangle identities and independence across pairs each family and its adjoints send the transverse active spaces into the corresponding spaces, hence intertwine the transverse projections. Such a projection preserves the closed span of the ranges in the original direction, proving commutation. Restricted to intersections, both forward and reverse ranges still span their target spaces densely.
* Elimination gives $`KK^*F=FNN^*,\ K^*KG=GN^*N,\ F^*FN=NG^*G,\ FF^*K=KGG^*`$. Each identity involves three parameters with product law. Vary one with the other two fixed and use dense span of the forward and reverse ranges to see that the source and target positive squares of all four families are fixed injective operators. For instance vary $`c`$ in the first identity. The difference of two $`KK^*`$ vanishes on the ranges of almost all $`F(x)`$ and hence vanishes. A nontrivial kernel would also contradict dense span of adjoint ranges. The polar unitaries $`a(x),b(y),k(c),n(d)`$ satisfy $`a n=k b`$ by using $`|F|N=N|G|`$, cancelling on the dense range of $`|G|`$ and taking polar decompositions. No bounded inverse for a positive square is needed.
* Fix a typical $`z`$ and choose one point in each pair's conditional support of unitaries. Identify the four spaces using these four unitaries, consistently by $`a n=k b`$. The identity holds everywhere on the product of the two supports by strong operator continuity. All four chosen elements become identities. Fixing one pair at identity places the other on the diagonal. The marginal supports of the two pairs commute with one another. Each pair thus has identical marginals, denoted $`\rho,\tau`$ respectively. For general $`z`$ fix $`k,n`$. Conditional independence gives $`\rho=k\rho n^{-1}`$. Since $`k,n`$ are unconditionally independent, the identity holds throughout $`\operatorname{supp}(\tau)^2`$. Interchange roles for the converse. Both supports contain the identity, so left translation invariance gives mutual inclusion and the same closed abelian group. We obtain $`a b^{-1}=k n^{-1}=h(z)`$ because equal independent variables given $`z`$ must be constant there.
* Average the unitary conjugates of a positive injective trace-class operator against $`\rho`$. The resulting positive injective trace-class operator commutes with the group. Simultaneously diagonalize inside its finite-dimensional eigenspaces. The finite monomials in diagonal entries of $`h(z)`$ and their conjugates span $`L^2(\sigma(h(z)))`$ densely and are exact in both directions at the first cell by the two ratio identities. To see that these exhaust the intersection, consider a three-cell row. The map $`C_r(f,g)=\mathbb E(f(Y_s)g(Y_t)\mid Y_r)`$ satisfies

```math
       P_r C_r(f,g)=C_r(P_s f,g)=C_r(f,P_t g)=C_r(P_s f,P_t g),
```

where $`P`$ denotes the intersection projections. Integrate with one entry as conditioning variable and use intertwining. Pairwise independence gives $`\|C_r(f,g)\|_2\le\|f\|_2\|g\|_2`$. Hence contractions restricted to two intersection spaces span the third densely. Apply this to rows two and three. Since $`F,G`$ have fixed positive parts, the intersections at first-column cells $`x,y`$ read only $`a(x),b(y)`$ respectively. Apply it again to the first column. Given $`z`$ we have $`a=h(z)b`$ with a fixed law of $`b`$, so the intersection at $`z`$ reads only $`h(z)`$.
* Take the specified row and column as singleton groups and split each complement in two. The cell active spaces do not depend on the splits. Fix the row grouping and vary the column grouping. The common exact lines are subsets of the same orthogonal family of column exact lines spanning the same subspace, so the subsets agree. Repeat with column grouping fixed. Each exact function's partner product therefore factors for every bipartition of the remaining coordinates, in particular every singleton split. Those coordinates have product law and the projections onto the individual one-dimensional coordinate factors commute. Thus the partner product factors coordinate by coordinate, giving the assertion for the original square.

No symmetry under interchanging the axes or identity of row and column base readings is needed.

## 6.4. Repeated observations at one vertex

Fix slot $`i`$. At level $`n`$ observe all axial lines through $`(i,\ldots,i)`$, recording their environments and full parameters $`l`$ in axis order. Deleting any entries amounts to fixing the corresponding axes at $`i`$ and passing to a face. Hence ordered subsequences of the same length have the same law. In particular the two-line law has the form

```math
                           \int \sigma\otimes\sigma\,d\Pi(\sigma).
```

Indeed encode line data by a Borel embedding into a compact metric space and form the two empirical laws of the first and second halves of a sequence of length $`2m`$. For each continuous real test the difference of empirical means has second moment $`O(1/m)`$ since every product at distinct indices has the same expectation. In a joint weak limit the random measures agree almost surely. Each cross-half pair has the desired law, so continuous rectangles give the formula. The single marginal places almost every mixing measure on the original space. Since both lines have the same local parameter $`u`$ at the shared vertex, this parameter is fixed in almost every $`\sigma`$.

For typical $`\sigma`$ let $`P(l)`$ denote the active projection at cell $`i`$ of each line in the same $`L^2(\eta_u)`$, and put $`M=\int P(l)\,d\sigma(l)`$. Conditional expectation and orthogonalization give weak measurability. Almost every $`P(l)`$ has range orthogonal to $`\ker M`$ since $`\int\|P(l)v\|^2\,d\sigma=0`$ for a countable dense set of vectors $`v`$ in the kernel. Almost every pair $`l,l'`$ satisfies the commutation and intersection conclusions of §6.3. Indeed the pair law comes from one cell of a level-two square, and each projection and family of exact lines reads only its own line data.

Fix typical $`l`$. If $`w`$ is active there and orthogonal to every exact line there, then for almost every $`l'`$, commutation puts $`P(l')w`$ in the intersection. Thus $`\|P(l')w\|^2=\langle w,P(l')w\rangle=0`$. Hence $`w\in\ker M`$ and it must be zero. We have proved

```math
      \operatorname{Ran}P(l)
          =\overline{\operatorname{span}}\{\text{all exact lines at this cell}\}
                         \quad\text{almost everywhere}.                        \tag{6.4}
```

Treat the finitely many slots separately. This argument does not identify the law of a second line conditional on the first with the first line's own distribution.

For measurability use fiber orthonormal coordinates in $`\ell^2`$ and fix phases by making the first nonzero coordinate of each unit vector positive real. Modulus one and unit modulus of the integral of the product of representatives are Borel conditions, by computing on dense bounded functions and using truncation and $`L^2`$ approximation. Each fiber has at most countably many normalized tuples. The Borel injection and Lusin–Novikov theorems in [Anantharaman and Popa, *An introduction to II₁ factors*, Appendix B, Proposition B.3 and Theorem B.5](https://www.math.ucla.edu/~popa/Books/IIun.pdf#page=321) give measurable enumerations. Projections onto the spans of exact lines are thus measurable and projection identities are testable by countable determining families. The mixing and disintegration above use these conull conditions.

## 6.5. Constructing the affine Haar layer

Take the saturated level-one full parameters as $`H`$ and read the original $`W`$ at slot $`i`$. Its law given $`H`$ is still $`W\mid B`$ by the two conditions and local state definition of §6.2. The witness in (6.1) retains a nonzero conditional moment given the larger data because the old environment and joint law persist. For $`g`$ use approximation in the original $`L^2`$ with the other functions bounded and the original single-slot marginal. By (6.4), conditional on $`H`$, the function $`g`$ has nonzero correlation with some exact line on a positive-measure set. The constant line has zero correlation.

At slot $`i`$ take the exact lines as a measurable countable abelian group bundle $`\Lambda`$. Common arrows transport lines to lines preserving multiplication. Choose strictly multiplicative modulus-one representatives. Add generators in measurable enumeration order. If the order modulo the previous group is finite $`n`$, the representative's $`n`$-th power differs from the required one by a modulus-one scalar. Correct it using an $`n`$-th root with principal argument. For infinite order no correction is needed. Extend on cosets, using only countable identities and measurable inner products. For almost every state the representatives thus evaluate at one point $`\theta\in\widehat\Lambda`$. Nontrivial lines have mean zero, giving full Haar law conditional on $`H`$. Along arrows representatives differ only by scalars, themselves strictly multiplicative in the labels, giving affine transport. Nonzero correlation gives $`\mathbb E(g\mid H,\theta)\ne0`$.

Finally enlarge $`H`$ to the maximal distal factor of $`(H,\theta)`$ over $`H`$. By [Lemma 7](03-systems.md) the remainder is a weakly mixing affine Haar layer. By Lemmas 5 and 6 the law of $`W`$ given the new base remains $`W\mid B`$. Fix a bounded layer test with nonzero integral against $`g`$ and take a typical ergodic component of the joining retaining a nonzero integral. The two marginals are separately weakly mixing over the new base, so their conditional laws and weak mixing persist. The original $`W`$ is ergodic and retains its marginal. Denote the component's new base by $`H`$ and its layer by $`G_1`$. This gives (6.2). ∎

The ergodic decomposition is applied to the resulting joint law. No interchange of an experiment ultrafilter limit and integration over ergodic components is involved.

---

[Previous · 5](05-reduction.md) · [Contents](README.md) · [Next · 7](07-saturation.md)
