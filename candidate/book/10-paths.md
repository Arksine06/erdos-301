# 10. Paths across rows and commuting actions

Assume the hypotheses on the original nets in [Chapter 9](09-membership.md) and use Lemma 21. Group the participating labels over a common $`X`$ using the two-end matches for all $`(c,I)`$. For background on connected components of measurable kernels see [Svante Janson, *Connectedness in graph limits*, Lemmas 5.2 and 5.5](https://arxiv.org/pdf/0802.3795#page=14). We also need to compare two labels at the same endpoint. An almost-everywhere identity for independent endpoints need not hold on the diagonal.

## 10.1. Classes defined by positive paths

For given $`x`$, put a finite measure $`\sigma_x`$ of mass at most one on

```math
        Z_x=\{(h,u):h\mapsto x,\quad u\in A_h\setminus\{0\}\}
```

by multiplying $`\rho_x=H\mid x`$ by strictly positive summable weights on the enumeration of labels. Under $`(h,u)\mapsto(s h,L_su)`$ we require only that the measure classes correspond. Let the symmetric kernel $`W_x((h,u),(h',v))`$ be the indicator of the condition

```math
   \exists (c,I),\ i\ne j\in I,\qquad
      \Pr_{\Omega_{c,I}}\{(u,v)\in\pi_{ij}R\mid h_i=h,\ h_j=h'\}>0 .     \tag{10.1}
```

Include all ordered pairs and take a pointwise symmetric measurable version. All conditional kernels use the same measure class $`\rho_x\otimes\rho_x`$. Under a common arrow the kernels $`W_x`$ correspond almost everywhere. Write $`W^{(n)}`$ for the path kernel obtained by integrating over $`n-1`$ intermediate points against $`\sigma_x`$, with $`W^{(1)}=W_x`$. For each point $`z`$ of positive degree record the class modulo null sets of

```math
                    D_z=\{z':\sum_{n\ge1}2^{-n}W^{(n)}(z,z')>0\}
```

Almost every edge has endpoints with the same record. Indeed, for fixed $`z`$, the integral of $`W^{(n+1)}(z,\cdot)`$ over $`D_z^c`$ vanishes. Nonnegativity gives $`D_{z'}\subset D_z`$ modulo null sets for almost every neighbor $`z'`$. Interchanging endpoints gives equality almost everywhere on edges. Induction on path length and Fubini show that for almost every $`z`$ of positive degree, almost every point of $`D_z`$ has the same record as $`z`$. Thus each typical record has positive mass and there are at most countably many.

The measures of the intersections of $`D_z`$ with a fixed countable generating algebra determine its class modulo null sets. On the positive-degree part the conditional distribution of these real sequences consists of the atoms just described. Enumerate them measurably in finite sets using mass thresholds $`1/n`$, or use the countable-section selection theorem cited in [§6.4](06-arrays.md). Write $`\mathcal C`$ for the resulting countable set bundle over $`X`$ and $`[h,u]`$ for the class index. Leave points of degree zero and null exceptions unindexed. Equivalent measures preserve positivity of path integrals. Thus common arrows induce bijections $`P_s`$ of the classes, determined by positive overlap between transported and target classes. The bijections and their composition law hold on a common conull set.

1. For each $`(c,I)`$, almost surely every nonzero tuple in $`R`$ has the same well-defined index at all positions. By injectivity at the endpoints, countable enumeration and conditioning, every realized edge satisfies (10.1) almost surely.
2. For almost every $`h`$ and every pair $`u,v`$ there with the same index, some path integral between them of length at least two is positive. The sets $`D_{(h,u)},D_{(h,v)}`$ overlap in positive measure. Hence some positive integers $`m,n`$ give positive overlap of the respective positive supports at lengths $`m,n`$. Use symmetry to concatenate the paths. This argument uses only the supports starting separately from the two points, so it applies at the same $`h`$.

## 10.2. Descent of partial graphs at one endpoint

A *partial isomorphism graph* $`F\subset A\oplus A`$ is a subspace on which both projections are injective. Write $`\operatorname{dom}F,\operatorname{ran}F`$ for its domain and range. Graphs are measurable and equivariant over the specified base.

**Lemma 22.** There is a sequence of saturated partial isomorphism graphs $`F_n`$ over $`H`$ with the following properties.

* At almost every $`h`$, every pair $`u,v`$ with the same index lies in some graph of the sequence.
* Applying the same $`F_n`$ in each coordinate preserves membership in every saturated subbundle of $`A^m`$ over $`H`$. In particular the domain and range have the same saturation $`S_n`$. Some $`U`$ as in Lemma 21 contains $`S_n`$, possibly depending on $`n`$.

**Proof.** Fix a length $`l\ge2`$, specifying a pair $`(c,I)`$ and two distinct positions for each step. Given $`x\sim\mu`$, sample $`h_0,\ldots,h_{l-1}`$ independently from $`\rho_x`$ and set $`h_l=h_0`$. Given these points, independently for each step sample its $`\Omega`$ conditionally on its adjacent endpoints. Each adjacent pair has the conditional product law, even for $`l=2`$. Thus each step has its full original marginal and the joint system is stationary. On a typical ergodic component each point still has marginal $`H`$ and each step projects to a typical ergodic component of its original $`\Omega`$, by [§3.1](03-systems.md).

On this component compose the actual two-end graphs in order to obtain a partial graph $`P`$ on $`A_{h_0}`$. Its saturation $`F=P^*`$ is still a partial isomorphism graph. Its intersections with the two coordinate axes vanish by [§9.2](09-membership.md), since each axis is weakly mixing. Take $`U`$ from the first step. Each starting element of $`P`$ belongs to $`U`$ and each subsequent edge preserves membership in this same $`U`$ over $`H`$ by Lemma 21(1). Thus $`P\subset U^2`$ and $`F\subset U^2`$. By Lemma 21(2), $`F`$ is pulled back from $`H`$ and is saturated there as well.

For any saturated subbundle $`S`$ of $`A^m`$ over $`H`$, membership is preserved along $`P^m`$ by applying Lemma 21 at each step. The preimages of $`S`$ under both projections of $`F^m`$ are saturated in $`F^m`$, since both quotients embed in $`A^m/S`$. They agree on the dense $`P^m`$, hence coincide. This proves the membership assertion for $`F`$. Applying it to the saturations of the domain and range in turn shows that these agree and lie in $`U`$.

Take a countable essential union of all graphs obtainable this way over $`H`$, using the law of $`H`$ times positive weights on both label indices. To do so, approximate the supremum of the measures of finite unions by a sequence of finite unions. Each obtainable graph is almost everywhere contained in this union. Almost every ergodic component of each path system projects to the same law of $`H`$, so the actual composite graph on that component also lies in the union almost surely. Integrating this event for the fixed countable union gives the assertion on the path system without choosing $`F`$ measurably in the component.

If equal-index pairs remained uncovered on a set of positive measure, use §10.1(2) to fix a path length of positive integral, then the row and position pair of each step and all intermediate label indices, retaining positivity. Since the length is at least two, each adjacent pair in the unconditioned path sampling has the full conditional product marginal. All step probabilities are positive on these paths, so their finite product has positive integral. The summable positive weights on intermediate labels can be dropped once positivity is established. Thus an actual composite in some path system would escape the union with positive probability, a contradiction. ∎

## 10.3. Completing countably many dense partial isomorphisms

Let $`Y`$ be a weakly mixing countable vector bundle over an ergodic base. The saturated partial isomorphism graphs in $`Y^2`$ with dense domain and range form a group under ordinary composition followed by saturation. Finite compositions preserve density at both ends by intersecting dense subbundles at intermediate points and pulling back along the graphs. Replacing one factor by a restriction dense at both ends gives a dense restriction of the composite, with the same saturation. Replacing a factor by its saturation reverses this step. This proves associativity. The diagonal is the identity and swapping coordinates gives inversion. We used only §9.2 and intersections for finite compositions.

**Lemma 23.** Given a homomorphism of a countable group $`\Gamma`$ into this group, write $`F_g`$ for the saturated graphs, with $`F_{gh}`$ acting first by $`h`$, then by $`g`$. There exist a weakly mixing countable vector bundle $`W`$ over the same base, an equivariant injection $`j:Y\to W`$ and a fiberwise linear $`\Gamma`$-action $`M_g`$ commuting with transport, such that

```math
                   M_g j(u)=j(v)\quad\Longleftrightarrow\quad
                                  (u,v)\in F_g.
```

**Proof.** Put $`D=\bigoplus_{g\in\Gamma}Y_g`$ with coordinate embeddings $`e_g`$. Set

```math
    N=\sum_{g\ne1}\{e_g(u)-e_1(v):(u,v)\in F_g\},\qquad W=D/N^* .
```

Before saturation $`N`$ meets each axis trivially. In a finite sum combine terms at the same nonidentity coordinate. If only one axis remains, all other nonidentity terms vanish by injectivity. The identity coordinate and any remaining nonidentity coordinate then vanish together by injectivity at both ends. The intersection formula preserves these injections after saturation. By definition $`W`$ is weakly mixing. Let $`j`$ be induced by the identity coordinate.

For $`g\ne h`$, the condition $`e_g(u)-e_h(v)\in N`$ describes exactly the composite $`F_h^{-1}\circ F_g`$ through the identity coordinate, using the identity graph there. Intersecting the saturation with these two axes, reversing the sign on the second and using the group law gives the graph $`F_{h^{-1}g}`$ for $`N^*`$. For $`g=h`$ the graph is the diagonal. Left translation $`e_g\mapsto e_{kg}`$ preserves all these two-coordinate relations, so it maps $`N`$ into $`N^*`$. Saturating and using inverse translation shows it preserves $`N^*`$. It induces the required action $`M_k`$ on $`W`$. ∎

## 10.4. Excluding residual relations in finite equivariant families

Write $`\mathcal C_f`$ for the essential union of all finite equivariant families of indices in $`\mathcal C`$. A countable union suffices by using the law of $`X`$ times positive enumeration weights. Put $`\mathcal C_\infty=\mathcal C\setminus\mathcal C_f`$.

**Proposition 24.** Under §9.1, for every $`(c,I)`$ in the original net limit over the $`H`$ of Lemma 20, almost surely all labels of each tuple in $`R\setminus R_0`$ lie outside $`T`$ and have one common index in $`\mathcal C_\infty`$.

**Proof.** By injectivity in [§8.1](08-fields.md) and §10.1, it suffices to exclude finite equivariant families. Fix a nonempty such family. Over $`H`$ adjoin an index $`\alpha`$ chosen uniformly in the family, transport it along arrows and take a typical ergodic component $`\widetilde H`$. Its $`H`$ marginal is unchanged. On it set

```math
 O_{\tilde h}=\{u:[h,u]=\alpha\},\qquad
 J_{\tilde h}=\operatorname{span}_{\mathbb F}O_{\tilde h},\qquad
 Y=J^*.
```

Consider only components where $`O`$ is nonempty, an arrow-invariant condition.

Retain those $`F_n`$ of Lemma 22 meeting $`O\times O`$ on a set of positive measure. They still cover $`O\times O`$ almost everywhere and there is at least one, since one can use the same label twice. Membership in each $`S_n`$ is constant within $`O`$ by coverage and preservation of this membership by every graph. For retained $`n`$, $`O`$ meets $`S_n`$ with positive probability, so ergodicity gives $`O\subset S_n`$ almost everywhere and hence $`Y\subset S_n`$. Choose a corresponding $`U\supset S_n`$. By Lemma 21(2) the saturated $`Y\le U`$ is pulled back from $`H`$, so all $`F_n`$ preserve membership in $`Y`$.

Restrict the retained graphs to $`Y^2`$. They remain saturated and have dense domains and ranges by $`Y\subset S_n`$ and §9.2. Any two such graphs $`F,F'`$ commute in the sense of §10.3. On the dense restriction where $`F`$ applies to both $`u,F'u`$, the original $`F`$ acting in both coordinates preserves membership in the original graph $`F'`$. Hence

```math
                               F'(Fu)=F(F'u).
```

Density follows by finite intersections and preimages. Taking saturations gives equality. The graphs therefore generate a countable abelian group $`\Gamma`$.

Use $`j,W,M`$ from Lemma 23 and choose $`e(\tilde h)\in O_{\tilde h}`$ measurably. Coverage and equivariance give

```math
 \begin{split}
          jO_{\tilde h}&\subset \Gamma\, j e(\tilde h),\\
          L_s^W j e(\tilde h)&= M_{\gamma(s,\tilde h)}j e(s\tilde h)
 \end{split}
```

Here $`\gamma`$ can be chosen by enumeration and need not satisfy the composition law at the level of group elements. The subbundle $`V'`$ of $`W`$ spanned by this orbit is equivariant and weakly mixing. The surjection from the group algebra $`\mathbb F[\Gamma]`$ to $`V'_{\tilde h}`$ given by $`a\mapsto M_a j e(\tilde h)`$ has arrow-invariant kernel, since $`\Gamma`$ is abelian and $`M_\gamma`$ invertible. By countability and ergodicity this kernel is a fixed ideal. Identify $`V'`$ with the resulting quotient. Transport is multiplication by group elements, with the composition law holding for their linear action on the quotient. This gives the fixed countable abelian transport required by §9.1(3), with $`jJ\subset V'`$.

Take limits anew along the original nets over $`\widetilde H`$ and write

```math
             R_J=R\cap\bigoplus_{i\in I}J_{\tilde h_i},\qquad
             R_Y=R\cap\bigoplus_{i\in I}Y_{\tilde h_i}.
```

Applying $`j`$ slotwise to $`R_J`$ gives genuine relations of $`V'`$. Indeed, on every genuine table $`j`$ is a transport-equivariant linear embedding and the discrete indices can be truncated using single-slot marginals. By condition (3), $`R_J=0`$ for three slots or over a prime field of positive characteristic. For four rational slots, if a frame for $`V'`$ is needed, resample tables over an ergodic extension of the base retaining the old relation marginal. Intersecting finite families for $`s^{-1}L_s^{V'}`$ with $`jJ`$ and pulling back gives finite families for the corresponding transport of the original bundle. Thus the endpoints of $`R_J`$ lie in $`T`$, so $`R_J\subset R_0`$. This also uses stability of $`T`$ under further base extensions in §8.1.

In the given relation environment $`J`$ is dense in each $`Y`$. Taking preimages along each projection of $`R_Y`$ and intersecting finitely shows that $`R_J`$ is dense in $`R_Y`$. Condition §9.1(2) makes $`R_0`$ saturated in $`R`$, hence $`R_Y\subset R_0`$. If one slot of a genuine relation lies in $`O`$, it lies in $`Y`$. Projecting to the weakly mixing quotient $`A/Y`$ and applying $`P_{k-1}`$ forces every slot to lie in $`Y`$, so the relation belongs to $`R_0`$.

Suppose back on $`H`$ a residual tuple had a slot indexed by the fixed finite family with positive probability. Fix a label number and position so that on a positive-measure set of endpoints the label is outside $`T`$, participates with positive conditional probability and has index in the family. The uniform choice of $`\alpha`$ selects this very index with positive probability. First decompose the enlarged **base** into ergodic components. Some typical component retains a positive integral. Single-slot participation probabilities for the resampled tables are pulled back from the original ones, giving the case just excluded on that component. This contradiction, followed by a countable intersection over the families and all $`(c,I)`$, proves the proposition. ∎

The argument for finite families used a common grouping for all rows and required no independence between actual relations on different base extensions. The remaining indices can still coincide within an original net. [Chapter 11](11-composition.md) introduces a second table to separate the two sampling steps.

---

[Previous · 9](09-membership.md) · [Contents](README.md) · [Next · 11](11-composition.md)
