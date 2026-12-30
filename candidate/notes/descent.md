# Finite factors and descent of the original row sum

[Supplements](README.md) · [Chapter 31](../book/31-ascent.md)

We work with the four rows of [§31.1](../book/31-ascent.md). All directions refer to the fixed distal system $`D`$ of [Chapter 28](../book/28-system.md). Classes are taken modulo twisted coboundaries and compact errors as in [§24.2](../book/24-compact.md).

## 1. Conditioning before passing to components

Given the four base points, the old projection has product law on the lower systems $`D_{*,i}`$. Indeed the lower law at one endpoint given $`x_i,\eta_i`$ reads only $`x_i`$, since the pure phase is Haar given the lower system. Thus

```math
    \int \prod_i \mathbb E(f_i\mid x_i,\eta_i)\,dm_c(\eta)
             =\prod_i\mathbb E(f_i\mid x_i),\qquad f_i\in L^\infty(D_*).
```

This uses the full old moment assertion. Restore parameters conditional on the four base points. At fixed parameters, each simultaneous transport preserves this conditional product, as do convex averaging and the kernel limit of [Lemma 10](../book/04-tables.md). We thus have the product given the active root, also after projection to finite factors $`Z_i`$. We use this **before** ergodic decomposition.

If enlargement fails, [Lemma 56](../book/28-system.md) supplies one fixed $`\xi\in U'\setminus U`$, possibly with an old component. A change $`\theta_i'=\theta_i-T_i`$ replaces the twist by $`\beta_i-\partial T_i`$ and translates the combination by $`-\sum_i c_iT_i`$. If the transfers read the lower layer this preserves conditional Haar status. Return to the same original direction in every row. For a decomposition on $`D`$

```math
 \beta_\xi=b_i^{Z_i}+\partial F_i+e_i,
```

the ball error at $`q_i(u+I_i,d/h_i)`$ has active profile $`k_{i,p}-I_{ip}-v_p(q_i)`$ since $`h_{ip}`$ is a unit. Intersect the four single-row conull events. After multiplication by $`c_i`$ take the coordinatewise minimum of profiles. The original combination is thus in the same class as the pulled-back sum of the finite representatives.

Apply [Proposition 49](../book/24-compact.md) first to the original combination over the complete lower rows on ergodic components. A non-Haar law on a positive-measure set gives zero class on a positive-measure family of components. Replace by the equivalent finite row sum there and descend by Lemma 50. The complete lower layer over the finite-row product is distal by pulling back the row generating families at successive stages. Typical components project to typical components of the finite product. Thus some finite product component has zero row-sum class. Directly averaging the non-Haar kernel onto the smaller system could erase all its nonzero moments.

## 2. A finite representative common to a label

Fix a twist $`\beta`$ on $`D`$. On the ergodic components of $`D\times_X D`$ mark those where the difference class vanishes. The mark is measurable by Proposition 49. On the threefold product, pulling to a component and descending by Lemma 50 gives transitivity almost everywhere. In the unmarked experiment, independently duplicating the anchor conditional on the root and other rows gives two successes with probability the mean square of the conditional success probability. Subtract the row sums and descend to the two anchors to get positive probability of a mark. Ergodicity makes the conditional mass of a marked neighborhood a constant $`a>0`$. Two neighborhoods agree almost everywhere or are disjoint modulo null sets by transitivity and symmetry. Their indicators thus give at most $`1/a`$ labels per fiber with uniform law. Encode the indicators by a countable determining family and transport them by the arrows. Denote this finite factor by $`Z`$.

Here are the details of passing from componentwise equality to a representative over $`Z`$. Use independent samples $`d_i`$ given the label point and write $`F_{ij}`$ for measurable pair transfers with

```math
 \beta_i-\beta_j=\partial F_{ij}+e_{ij}.
```

The errors lie in balls with componentwise admissible profiles. We may use antisymmetric transfers by taking half the difference with the reversed transfer. The triangle $`F_{ij}+F_{jk}-F_{ik}`$ has compact derivative, hence by (24.3) has a unique sparse representative with real coordinate $`r/t`$ and finite coordinates in the image of a componentwise ball under $`j_x`$. In particular both the real numerator and the bounds on the scaled finite coordinates can be taken invariant. Take a common large bound $`L`$ on the absolute real numerator except with probability below $`10^{-4}`$. For each prime take common lower quantiles of the error and triangle profiles at level below $`10^{-4}`$, capping above at 1. This gives one admissible profile $`k`$ by the [quantile argument of Chapter 25](../book/25-cochains.md). Indeed truncate both the number of negative places and the reciprocal sum of places of depth below one at loss below half the quantile level. At each prime violating a bound the retained probability of violation is still at least half that level. Summing gives admissibility. Each exceptional event is invariant, so conditioning on any one of its points leaves the same failure probability by ergodicity of $`D`$.

To work in sparse coordinates, choose a measurable reference $`d_*`$ in each label fiber by fixing a typical common random seed. Subtract $`F_{i*}-F_{j*}`$ from $`F_{ij}`$ to get a sparse pair function $`A_{ij}`$. Its triangle is unchanged. The corrected row twist $`\gamma_i=\beta_i-\partial F_{i*}`$ satisfies $`\gamma_i-\gamma_j=\partial A_{ij}+e_{ij}`$. Use the coordinates of $`j_x`$ on sparse differences, so division transport leaves these coordinates unchanged. Take common conull versions for countably many arrows.

For fixed typical $`i,j`$ and independent further samples $`r,s`$ in that label fiber consider $`A_{ir}-A_{jr}`$ and $`A_{is}-A_{js}`$. Their difference is the difference of the two triangles on $`(i,r,s)`$ and $`(j,r,s)`$. At each prime the two values therefore agree modulo $`p^{k_p}`$ with probability at least $`1-2\cdot10^{-4}`$. The collision probability is bounded above by the maximum atom mass. Take the unique majority class as $`Q_{ij,p}`$. A common sample $`r`$ can hit these classes for three pairs simultaneously, proving exact additivity modulo the ball. For each arrow, a common sample can also hit both endpoint majorities while the errors at pairs $`(i,r),(j,r)`$ obey the profile. Transport the same sample along the arrow and subtract the two pair identities. This gives the increment $`\gamma_i-\gamma_j`$ in the quotient. The chosen finite coordinates reassemble by the same truncation argument, now on the random sparse values for each fixed pair.

At the real place the two values differ by at most $`2L`$ with the same high probability. A median $`Q_{ij}`$ therefore lies within $`2L`$ of a set of values of probability above $`0.99`$. Using a common reference for three pairs bounds its triangle defect by $`6L`$. Replace it by $`\mathbb E(Q_{ir}-Q_{jr}\mid d_i,d_j)`$. The integrand differs from $`Q_{ij}`$ by a bounded amount, and the replacement is exactly additive. Real errors vanish identically. Translation covariance of the median and transport of the reference law give the exact increment identity, also after this averaging.

Fix a typical reference in each label fiber once more to express the additive pair function as a difference of single-point functions modulo the common ball. After subtracting their coboundaries the row twist is constant on each label fiber modulo that ball. It descends to the label factor in the quotient. Choose representatives on tree edges as in [§3.1](../book/03-systems.md), use the twisted inverse on reverse edges and compose along paths to get an actual twisted cocycle. Its pullback has the original class. Conversely the same-label square of any finite representative is absolutely continuous relative to the original square and has zero difference class, so its labels refine these labels. Thus the resulting finite representative is minimal and every off-diagonal component of its conditional square has nonzero difference class.

## 3. The omitted-row law and its pair densities

Take $`0<a<1/4`$, independent active valuations of means $`(1-a)/p`$ with Poisson laws, and at each large prime independently choose no insertion or omit one specified row while inserting 1 in each other row. Each omission pattern has probability $`a/(3p)`$. All small-prime marks are zero. Write

```math
              x_i=q_i (u+I_i,d/h_i),\qquad h_i\in H .
```

Use actual arrows for the fixed integer multipliers $`q_i`$. The commuting square with any multiplier $`s`$ identifies the translated unitary bundle and changes the twist by a factor $`1/q_i`$ plus a coboundary. For each row the Bernoulli mark of mean $`b_p=a/p`$ has density second moment $`e^{b_p}(1-b_p+b_p^2)=1+O(b_p^2)`$ relative to the corresponding Poisson law. A finite prefix of zero marks costs only restriction to a positive cylinder. Thus the single-row freezing results apply. Two marks in distinct rows occur together with probability $`2b_p/3`$.

Conditional on the marks impose the normalized unit section with $`d_i=c_i/q_i`$,

```math
                \sum_i d_i\,p^{-I_{ip}}h_{ip}=0
```

Clear the maximal denominator. Modulo $`p`$ there are $`m=4`$ unit coefficients without activation and $`m=3`$ otherwise. Fix a pair of units with $`j`$ unit coefficients and weighted sum $`t`$ modulo $`p`$. There remain $`l=m-j\ge1`$ unit coefficients. The density relative to two independent units is

```math
 R_p=\frac{1+(-1/(p-1))^l(p1_{\{t=0\}}-1)}
                  {1+(-1)^m(p-1)^{1-m}} .
```

Indeed a nontrivial additive character has average $`-1/(p-1)`$ on units. Fourier inversion gives the numerator from the remaining variables and the denominator from all variables. A remaining unit coefficient solves uniquely for higher digits, with no additional density factor. For $`j=1`$ we have $`t\ne0`$ and $`R_p=1`$. For $`j=2`$, independent units give $`\Pr(t=0)=1/(p-1)`$ and

```math
  \mathbb E(R_p-1)^2
   = \frac{ p^2(p-2)}
      {(p-1)^{2l+2}\big(1+(-1)^m(p-1)^{1-m}\big)^2}.
```

This is $`O(p^{-3})`$ without activation and $`O(p^{-1})`$ with activation. The activated primes almost surely have finite reciprocal sum, so conditional product densities have bounded second moments. Averaging marks also gives local second moments $`1+O(p^{-2})`$. At the real and small places, projection of the three-free-coordinate plane density onto two rows has a density. Consequently for the **existence of a positive-probability event** involving a pair we may first undo any absolutely continuous restriction and replace the two external parameters by independent equivalent Haar probabilities independent of the marks. This does not give a product law for all four units.

## 4. Four alternating samples

Decompose each original finite permutation bundle into irreducible unitary blocks. By [Lemma 37](../book/17-freezing.md) on their Hom bundles the diagonal intertwiners remain scalar, inequivalent blocks remain inequivalent and existing multiplicities persist under single-row freezing. The dimensions exhaust the original fibers. Fixed external translations are invertible changes of variables. Detect equivalence by the intertwiner projection of Chapter 17, since a nonzero intertwiner of two irreducibles is a scalar multiple of a unitary.

Suppose that two original blocks $`P,Q`$ have equivalent pullbacks with probability $`\alpha>0`$ in the correlated marking law with independent external parameters. Approximate this event by a cylinder using both external parameters and a finite initial range of both markings, with error $`\varepsilon<\alpha/8`$. Take four samples of types $`P,Q,P,Q`$. On the initial range draw a pair with the original joint law and reuse it by type, also reusing each type's external parameter. At each tail prime draw an independent uniform number on the unit interval and activate sample $`j`$ exactly when it lies in

```math
 [jb_p/3,(1+j/3)b_p],\qquad 0\le j\le3.
```

For every adjacent pair the overlap length is $`2b_p/3`$, so in type order every edge has the original pair law, including the middle reversed edge. The common cylinder has probability at least $`\alpha-\varepsilon`$ and each edge disagrees with it at cost at most $`\varepsilon`$. All three equivalences therefore hold together with probability at least $`\alpha-4\varepsilon>0`$. Only the pair laws are needed here. There is no requirement of simultaneous unit-plane completion for three edges. If other rows are retained, disintegrate the original full row experiment over a pair and draw its remaining coordinates conditionally, separately for each edge. The intertwining event depends only on the shared pair data.

The end marks are mutually exclusive on the tail. The four probabilities differ from independent Bernoulli probabilities by $`\pm b_p^2`$, giving density second moment $`1+b_p^2/(1-b_p)^2`$. The product is bounded, and each feasible initial atom has positive probability under the independent law. The end external parameters are independent. All intertwiners act over the same active base, so transitivity gives positive probability of equivalence under independent endpoint samples. Only now pass to independent Poisson markings using the single-row density bound.

By Fubini fix one typical target $`Q^{J,h'}`$ equivalent to $`P^{I,h}`$ on a positive-measure parameter set. Lemmas 38 and 39 give rank one for both blocks. With unit sections the equality is ordinary circle cohomology. Fix the opposite endpoint in turn and use the circle case of [Proposition 40](../book/18-moving.md) and [Chapter 19](../book/19-increments.md). Both original lines have completely multiplicative scalar representatives.

## 5. Passing back to the original finite factor

Each original finite conditional square component stays ergodic under a single-row pullback by Lemma 37. The off-diagonal difference classes remain nonzero by [Proposition 54](../book/27-frozen-classes.md), external translation and the actual multiplier identity. Exclude all single-row exceptional events and all null equivalence events for the finitely many pairs of blocks before choosing successful parameters.

In the left translation extension by $`G_0=\prod_i{\rm Sym}(n_i)`$ of the permutation cocycles choose a positive invariant subset $`C`$ of minimum fiber size. The size is constant by active ergodicity and minimality gives ergodicity of $`C`$. Right translates coincide or are disjoint and cover the group. The stabilizer $`G`$ under right translation thus acts freely and transitively on every typical fiber of $`C`$. For fixed labels $`\alpha_i`$, the map $`g\mapsto(g_i\alpha_i)_i`$ is equivariant. Averaging over all labels gives the conditional product since at fixed $`g`$ this is just a permutation. Every component is therefore such an image. Choose labels mapping to a successful component. Each row retains its original uniform marginal by ergodicity and absolute continuity.

Let $`B_i`$ denote the pulled-back twist class on $`C`$. Its stabilizer is exactly $`H_i={\rm Stab}_G(\alpha_i)`$. An additional stabilizing element would give an off-diagonal ergodic image whose difference vanishes on the finite cover, contradicting Lemma 50. Complexify the finite rational orbit spans. The map $`e_{gH_i}\mapsto R_g^*B_i`$, with $`R_g^*f(c)=f(cg)`$, surjects equivariantly onto the orbit span $`W_i`$. The row-sum equation has all coefficients nonzero, so $`W_i\subset\sum_{j\ne i}W_j`$. By unitarization every irreducible type in it appears in another row. On $`C`$, the group coordinates identify all fibers with fixed label sets. Covariant matrices become invariant and therefore constant. Compatibility with right relabeling is exactly group intertwining and conversely such matrices descend. Thus the cross-row types correspond to actual block equivalences, covered by §4.

All types in $`W_i`$ are one-dimensional. Hence $`[G,G]\subset H_i`$, and the abelian quotient $`G/H_i`$ acts faithfully on $`W_i`$. Its occurring characters separate points and generate the full dual. The row permutation representation is regular on this quotient, each character occurring once. Preservation of irreducibility and multiplicity gives the same one-dimensional, multiplicity-free decomposition on the original row. Constructing a minimal permutation cover there, the faithful transitive permutation image is abelian and hence acts freely. This makes the original factor a finite abelian torsor. The generating character lines from $`W_i`$ already have completely multiplicative representatives by §4, of modulus one by ergodicity after normalization. Their products and conjugates still have this property and after pullback exhaust the regular representation. No original line can be omitted since its pullback would be orthogonal to all these products. This places the entire original finite factor in the multiplicative class.

## 6. Removing the finite multiplicative kernel

Let $`Z/X`$ be an ergodic finite abelian torsor with group $`K`$ and all its character lines multiplicative. In the external coordinates $`d=(t,d_f)\in H`$ one can realize the cover by replacing $`H`$ with

```math
    H^*=\{(d,b):d\in H,\quad b_j^{m_j}=\eta_j(d_f),\quad
                      1\le j\le l\},                            \tag{1}
```

Here $`m_j`$ are the orders of cyclic generators of the dual, the $`\eta_j`$ are finite-image unit characters and the arrows multiply by $`\Delta^*(s)=(\Delta(s),\xi_j(s))`$ with finite-image $`\xi_j`$. Use conditional uniform measure over $`d`$.

Indeed take one multiplicative character coordinate $`b`$ with multiplier $`\xi`$ and order $`m`$. Then $`g=b^m`$ reads only the base. For fixed $`h`$ the ratio $`g(v,hd)/g(v,d)`$ is invariant, hence constant, and these constants form a continuous character by continuity of translation in local convergence in measure. Thus $`g=g_0(v)t^{i\tau}\eta(d_f)`$. The unit character has finite image by restricting to a sufficiently small open subgroup. Divide $`b`$ by $`t^{i\tau/m}`$, adjusting the scalar accordingly. Then

```math
               g_0(v+v(s))/g_0(v)=\alpha(s)
                        =\xi(s)^m/\eta(\Delta(s)_f).
```

Use equivalent Poisson valuations. Independently resampling a distant finite block gives a ratio tending to 1 in mean square uniformly in block length by cylinder approximation. Its expectation equals

```math
                \exp\left(-2\sum_{p\ {\rm in\ block}}
                                  (1-\Re\alpha(p))/p\right).
```

Hence the full sum converges. Take principal-argument roots $`\omega(p)=e^{i\theta_p}`$ of order $`m`$ of $`\alpha(p)`$. Then $`\sum\theta_p^2/p<\infty`$ and exponentiating the centered sum $`\sum\theta_p(v_p-1/p)`$ times $`i`$ gives a transfer $`g_1`$ with multiplier $`\omega`$. Adjust a constant by the tail zero-one law so that $`g_1^m=g_0`$. Divide $`b`$ by $`g_1`$. The resulting multiplier has finite image since its $`m`$-th power does. Using all generators gives a fiberwise bijection and the displayed group model without requiring continuous roots of unit characters.

Write $`\pi:H^*\to H`$. For a modulus divisible by all conductors let $`U_m`$ be the unit congruence kernel and set

```math
        W_m^*=\{(d,1):d\in\mathbb R_{>0}\times U_m\},\quad
        A_m=H^*/W_m^* .
```

The classes of $`\Delta^*(p)`$ occurring on prime sets of divergent reciprocal sum generate $`A_m`$. Otherwise a nontrivial character trivial on their span gives a nonconstant invariant

```math
              \chi(d^*)\prod_p\chi(\Delta^*(p))^{-v_p}
```

with almost surely finitely many nontrivial factors, contradicting ergodicity. Choose the simultaneous sparse weights of §31.1 for these classes in all required finite quotients. They satisfy

```math
           \sum_p\theta_p^2/p<\infty,\qquad
           \sum_{p\in L}\theta_p/p=\infty
                 \quad\text{for each required divergent class }L.                  \tag{2}
```

Use the insertion experiment omitting only the anchor. Write $`B=[b]`$ for the original twist class, $`B_I=[b\circ j_I]`$ for the marked class, $`a_i=c_i/q_i`$ and $`\mathcal U_{h^*}`$ for precomposition by external division by $`h^*`$. The averaged single-row second moment is bounded by

```math
                    \prod_{p>P_0}(1+(p-1)\theta_p^2/p^2).
```

so the chosen versions hold for almost every marking and its finite flips. The product of the row lifts has components indexed by lifts $`h_i^*`$ modulo common multiplication by $`K`$. Indeed for fixed lifts take one enlarged root, divide its external coordinate by each lift, insert marks at the nonanchor rows and apply the actual multipliers. The anchor recovers the root on the chosen section, so each image is ergodic. Varying relative lifts uniformly exhausts the product. A successful component gives

```math
           a_0\mathcal U_{h_0^*} B+
                  \sum_{i>0}a_i\mathcal U_{h_i^*} B_I=0,           \tag{3}
```

Fix the finite lift coordinates and the required small residue classes on a positive event. Let $`\pi_I`$ equal $`p`$ at marked places and 1 elsewhere. Set $`y_0=h_0`$ and $`y_i=h_i/\pi_I`$ elsewhere. The nonanchor additive domain is

```math
  D_I=\bigcup_{n\ge1} n^{-1}\left(\mathbb R\times
                            \prod_p p^{-1_I(p)}\mathbb Z_p\right)
```

with the parenthesized subgroup open in its product topology. On the fixed branch put

```math
           \Phi_0(y_0)=\mathcal U_{h_0^*}B,\qquad
           \Phi_i(y_i)=\mathcal U_{h_i^*}B_I\quad(i>0)
```

The [anchor calculation, §§3–4](anchor.md) applies unchanged to this branch. Indeed the selected finite coordinates fix a single lift for each allowed unit parameter, the high unit sections are unchanged and the subgroup $`W_m^*`$ projects isomorphically onto the external subgroup preserving these classes. Its action satisfies $`\Phi_i(\pi(g^*)y)=\mathcal U_{g^*}\Phi_i(y)`$. The local majority argument uses only these sections and measurable class equality. For uniqueness the difference of two successful samples has an additive density, so the kernel contains an open neighborhood. It contains the connected real axis, and integer multiplication clears the remaining finite coordinates. Rational linearity gives the full domain. Thus on a common positive family of markings with fixed countable box and branch data,

```math
      \Phi_i(y)=P_i(y)+C_i,\qquad
      \mathcal U_{g^*}P_i(y)=P_i(\pi(g^*)y),\qquad
      \mathcal U_{g^*}C_i=C_i\qquad(g^*\in W_m^*).
```

with the anchor terms independent of the marking. Resampling a pair twice conditional on its sum as in §4.1 of that calculation gives

```math
                P_i|_{\mathbb A}=P_0,\qquad
                                    \sum_i a_i C_i=0 .          \tag{4}
```

In any prescribed divergent class one can force a distant insertion with both $`I,I'=I\cup\{p\}`$ successful. Choose a block of total marking probability between 1 and 2. Select a prime proportionally to that probability and force the mark. The new density is the block hit count divided by its mean, with second moment at most 2. A finite cylinder approximation and the vanishing probability of choosing an already marked prime give the claim. Put $`u_p^*=\Delta^*(p)`$ and let $`g_p`$ equal $`1/p`$ only at this prime and 1 elsewhere. Since

```math
              j_{I'}(v,d^*)=T_p j_I(v,d^*/u_p^*)
```

the actual arrow identity gives

```math
     B_{I'}=p^{-1}\mathcal U_{u_p^*}B_I,\qquad
     \Phi'_i(g_p y)=p^{-1}\mathcal U_{u_p^*}\Phi_i(y)\quad(i>0).
```

The same branch is used, so no unknown kernel factor intervenes. The additive domains agree after this finite change. Uniqueness and rational linearity yield

```math
 P'_i(y)=\mathcal U_{u_p^*}P_i(y/\Delta(p)),\qquad
 C'_i=p^{-1}\mathcal U_{u_p^*}C_i .
```

Comparing constants gives $`C_0=p^{-1}\mathcal U_{u_p^*}C_0`$. Finite order modulo $`W_m^*`$ forces $`C_0=0`$. Comparing additive parts gives equivariance of $`P_0`$ under each generating class and hence under all of $`H^*`$. At any selected anchor parameter,

```math
          \mathcal U_{h_0^*}B=P_0(h_0)=\mathcal U_{h_0^*}P_0(1).
```

Thus $`B=P_0(1)`$ is fixed by the kernel $`K`$, which acts trivially on the argument. The finite average $`|K|^{-1}\sum_{k\in K}b\circ k`$ is a representative of this class reading only $`X`$, as required.
