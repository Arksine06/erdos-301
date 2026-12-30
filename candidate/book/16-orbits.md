# 16. Orbits of abelian transport

We reduce [§9.1(3)](09-membership.md) to a cocycle assertion about two random translations. We must obtain both translations before the base points approach the diagonal.

## 16.1. A two-end assertion for ordinary cocycles

Use the coordinates $`(v,d)`$ on all positive times, external group $`H`$ and rational action $`\Delta`$ of [§1.2](01-base.md). Fix $`0<a<1`$. Take three independent valuation vectors $`I_1,I_2,u`$ of intensities $`a,a,1-a`$ respectively, with Poisson counts of mean intensity divided by $`p`$ at each prime. Take independent external coordinates $`h_1,h_2,d`$, each with a probability equivalent to Haar. Call $`(I_j,h_j)`$ the respective parameters and $`(u,d)`$ the active base. Set

```math
                      x_j=(I_j+u,h_jd),\qquad j=1,2.                 \tag{16.1}
```

Active arrows change only $`u,d`$, via $`(u,d)\mapsto(u+\mathbf v(s),\Delta(s)d)`$, so $`x_j\mapsto sx_j`$. Outside the time band extend systems and cocycles using representatives returning to the band as in §1.2. Evaluate the extended cocycle between the two returning representatives, keeping original values within the band. Changing representatives amounts to measurable relabeling.

**Proposition D (ordinary cocycles).** Let $`B/X`$ be ergodic, $`C`$ a countable discrete abelian group and $`\beta`$ an ordinary additive $`C`$-valued cocycle on $`B`$. Given the two parameters and active base draw $`b_j\sim B\mid x_j`$ independently. Suppose there is a jointly measurable subprobability kernel on $`C`$ of positive integrated mass, equivariant under common active arrows, meaning that simultaneous transport of $`b_1,b_2`$ translates the kernel by

```math
                             \beta(s,b_2)-\beta(s,b_1).               \tag{16.2}
```

Then there are a second countable locally compact abelian group $`D`$, a homomorphism $`q:C\to D`$ with finite kernel and closed discrete cocompact image, a homomorphism $`\xi:G\to D`$ and measurable $`P:B\to D`$ such that

```math
                    q\beta(s,b)=\xi(s)+P(sb)-P(b).                  \tag{16.3}
```

The kernel may be given on just a positive-measure set of parameters and extended by zero. If the parameter sampling law is absolutely continuous relative to the stated product law, restrict first to where its density is positive and use the reference law. Call a cocycle satisfying (16.3) *reducible*. The proof of D below is independent of this chapter's net construction.

Consider a weakly mixing countable vector bundle over an ergodic base, with transport $`\gamma(s,b)`$ on a fixed vector space $`A`$ belonging to a fixed countable abelian linear group $`\Gamma`$, over $`\mathbb Q`$ or $`\mathbb F_p`$. For each fixed nonzero orbit $`\Gamma v`$ put

```math
            N=\operatorname{Stab}_\Gamma(v),\qquad C=\Gamma/N,\qquad
            \beta(s,b)=\gamma(s,b)\bmod N .
```

Call the orbit *bad* if this cocycle is not reducible. Use additive notation for abelian groups. There are countably many orbits, so classification involves no measurable selection in a quotient of cohomology classes.

## 16.2. Adding bad-orbit errors to the fitting of arbitrary compatible laws

**Lemma 33.** Assume D and take $`k=3,4`$. Suppose all compatible laws admit the fitting of Proposition S and, for $`k=4`$, also fitting of $`P_3`$ square errors over all ergodic bases. The following nonnegative errors with target zero may be added simultaneously. For any $`k`$ positions $`J`$, any abelian transport above, a bad orbit $`O`$ at $`i\in J`$ and measurable single-end sections, use

```math
          \Pr_{b\mid x}
               \left\{\sum_{j\in J}L_{a_j}^{-1}v_j(b_j)=0,\
                                v_i(b_i)\in O\right\}.               \tag{16.4}
```

All targets concern one finite list and any prescribed tolerance. For three slots $`P_2`$ follows from the two-point inner products in S.

**Proof.** Suppose the addition fails. By [Lemma 8](04-tables.md) on genuine tables and admissible roots we have

```math
             H_1+\sum_m\alpha_m e_m+\sum_l\eta_l N_l\ge0,\quad
                           \alpha_m,\eta_l\ge0,                     \tag{16.5}
```

where $`e_m`$ are old errors and $`N_l`$ finitely many tests (16.4), while for some compatible law the old signed target $`h=H_1^{\rm tar}`$ is below $`-\epsilon`$ with positive probability. Using small endpoint cells as in §4.1 choose a tuple of cells on which $`h<-\epsilon/2`$. Choose compatible density points as centers by absolute continuity of the witnessing law's single-end marginals.

Change the compatible law. At the real place and a sufficiently large finite initial range take small reciprocal boxes and zero-sum slices as in [§2.2](02-density.md), fixing valuations $`n_{jp}`$ there and keeping the real box within the time band. Split the four positions into two pairs independently of $`l`$. At high primes give each pair its own independent valuation increment of intensity $`a`$, shared by its endpoints, and use a common active valuation $`u`$ of intensity $`1-a`$. At low primes put $`u_p=0`$ and freeze each endpoint at $`n_{jp}`$. For a pair $`j,j'`$ at a high prime take one uniform unit and set the other equal to $`-c_{j'}/c_j`$ times the first. No $`c_j`$ is divisible by such a prime. Take the pairs independently. Thus reciprocal terms cancel pairwise at high primes, and each endpoint has intensity-one Poisson counts and Haar units. The total variation distance to the geometric law tends to zero with increasing cutoff. The low and real marginals have uniform density bounds in their small boxes, so the chosen cells are hit simultaneously with positive probability.

Write the four endpoints as $`x_j=(I_j+u,h_jd)`$. At high primes apply the pair rule to $`h_j`$ and multiply by independent common units $`d`$. At low and real places sample the endpoints first, then an independent $`d`$ with law equivalent to Haar and divide the endpoints by it to define $`h_j`$. For any two positions in different pairs, their parameters are absolutely continuous relative to the independent parameter law of (16.1). At real and low places use the two coordinates and a third as free parameters of the zero-sum slice to see the pair has a density. The finitely many prescribed valuations are atoms. Given all four parameters the active base law is still absolutely continuous relative to its reference law. For the real and low unit parts multiply the three free reciprocal coordinates by the common $`d`$. At fixed $`d`$ these are nonsingular one-dimensional changes, and the fourth coordinate follows by the zero-sum equation with $`d`$ canceled. The high part was already independent.

Fit the old tests to this law. For the $`B`$ of each $`N_l`$ record endpoints $`b_j`$, linear operations and all membership indicators of genuine relations on the $`J`$ slots. By [Lemmas 9 and 10](04-tables.md), prelisting all commonly transported observables gives stationary kernels conditional on the four parameters and active base with the following properties.

* Within each $`B`$ any two endpoints are independent with their respective conditional laws by the signed two-point targets for ergodic $`B`$.
* The relation $`R_J`$ is a linear subspace projecting injectively to each endpoint, since weak mixing label tests on at most $`k-1`$ slots were among the old errors. It is stable under simultaneous $`\Gamma`$ action by commutation with genuine table transports. Countably many membership indicators and implications on finite sets of indices suffice.
* On the original sampling support one has

```math
                     h((x_j)_j)+\sum_l\eta_l\int n_l\,d\kappa_l\ge0 ,
```

Here $`n_l`$ is the event indicator in (16.4) and $`\kappa_l`$ its kernel. Indeed, after any common admissible transport multiply (16.5) by base rectangles. The old signed terms have their targets and unweighted nonnegative bounds eliminate the old errors. The new terms require only membership of fixed sections and a single-end condition. Transported tests (16.4) use relabeled sections, preserving the orbit condition by equivariance. The finite column averaging of Lemma 10 within the original sampling support preserves the inequality. No relation indicator multiplies the previously fitted signed moments.

Thus some $`N_l`$ has positive integral after stationarization. Take its bad slot $`i`$ and any $`j`$ in $`J`$ from the other pair, which always exists. Project $`R_J`$ to them to get a graph $`F`$ with both projections injective, stable under simultaneous $`\Gamma`$. Two nonzero endpoints in the graph have identical stabilizers since fixing either fixes the other by injectivity. Fix a second orbit such that the graph between it and $`O`$ is nonempty with positive probability. Choosing origins identifies both orbits with $`C=\Gamma/N`$. A nonempty graph is exactly the graph of a translation. Under an active arrow the translation increases by (16.2), since both endpoints use the same $`\beta`$. Take unit mass at this translation when present and zero otherwise.

Lemma 10 extends the kernels to a conull active base, so use the full parameter marginal times the active reference probability, retaining positive integral. Forget the other positions and parameters by averaging conditionally on the selected two parameters with no active-base weight. Given these parameters and the active point the two $`B`$ samples already have the prescribed conditional product. Condition further on them and take the conditional expectation of the point mass to obtain the subprobability kernel of (16.2). Equivariance follows from transport of the two endpoint conditional laws. The parameter law is absolutely continuous, so extend by zero where its density vanishes. Proposition D makes the bad orbit reducible, a contradiction. ∎

## 16.3. Finite kernels and independent actions

**Lemma 34.** Assume (16.3). Let $`C`$ act linearly on $`V`$ by $`L_c`$. On a stationary extension of $`B`$ one can relabel $`L_{\beta(s,b)}`$ as the transport of an independent probability-preserving action up to multiplication at each step by an element of $`L_F`$, where $`F=\ker q`$.

**Proof.** Put $`\bar C=q(C)`$, $`K=D/\bar C`$, denote projection by brackets and take a Borel section $`\sigma:K\to D`$. Use a local inverse on a small open neighborhood of the identity disjoint from its nontrivial lattice translates and partition by countably many translates. Adjoin an independent Haar point $`w_0`$ of $`K`$ fixed by arrows. Set

```math
     w=w_0-[P(b)],\qquad R_s w=w+[\xi(s)],\qquad
     \tau_s(w)=\xi(s)+\sigma(w)-\sigma(R_sw),\quad
     T(b,w_0)=P(b)+\sigma(w)-\sigma(w_0).
```

Then $`w`$ is independent of $`B`$ and moves by $`R_s`$. Both $`\tau,T`$ take values in $`\bar C`$, $`\tau`$ is a cocycle and

```math
                  q\beta(s,b)=\tau_s(w)+T(sb,w_0)-T(b,w_0).
```

Given $`w`$ draw independent uniform $`t_g\in q^{-1}(\tau_g(w))`$ for $`g\in G\setminus\{1\}`$ and put $`t_1=0`$. On points $`(w,t)`$ of $`W`$ set

```math
                S_s(w,t)=(R_s w,(t_{g s}-t_s)_{g\in G}).
```

This is a probability-preserving $`G`$-action. Indeed the $`q`$ projection and composition law hold, and the maps between conditional fibers are affine bijections of the compact group $`F^{G\setminus\{1\}}`$, with inverse given by $`s^{-1}`$, preserving Haar. Here $`t_s`$ is a $`C`$-valued cocycle. Adjoin $`t`$ with the same conditional law to $`B,w_0`$ and use the same transport to obtain a stationary extension projecting to both $`B`$ and $`X\times W`$. At $`h=(b,w_0,t)`$ choose any measurable lift $`\widetilde T`$ of $`T`$ and put $`j_h=L_{-\widetilde T}`$. Then

```math
                   j_{sh}L_{\beta(s,b)}
                        =L_{e(s,h)}L_{t_s}j_h,\quad e(s,h)\in F.
```

This gives the relabeling. The action on $`W`$ is defined on all $`G`$, while arrows of $`B`$ are used only on their original admissible domains. ∎

**Lemma 35.** In [Proposition S(3)](05-reduction.md), $`V_f`$ depends only on $`W'`$. Suppose the diagonal net retains (5.1). Under the relabeling of Lemma 34, whenever the endpoint labels used in a genuine table relation all lie in a fixed equivariant subspace $`V\subset A`$ with transport $`L_\beta`$, almost surely in the limit they all lie in a countable union of equivariant bounded-rank subbundles over the original $`B`$.

**Proof.** On $`X\times W'`$ measure membership sets using positive summable weights on countable fiber indices and take the essential union of all bounded-rank equivariant subbundles. A countable family realizes the union and successive sums make it increasing. Moving only $`W'`$ by $`R_g,M_g`$ commutes with simultaneous transport, so both directions preserve this union. Thus moving only $`X`$ also preserves it. Ergodicity of $`X`$ applied to each index gives $`V_f(w')`$. Individual stages may still depend on $`X`$.

Resample tables on the extension in Lemma 34, using $`W'=W,\ M_s=L_{t_s}`$. Each original match in $`V`$ becomes under $`j`$ a genuine match for this independent transport after choosing an element of the $`F`$ orbit at each endpoint. Each $`L_f,\ f\in F`$ commutes with transport and preserves $`V_f`$. Fix original label indices. The indices after applying $`j`$ can be truncated to finite ranges by single-end marginal convergence. If any endpoint lies outside $`V_f`$, a finite union over candidates excludes the match by (5.1). Indeed each candidate in the independent system's enumeration is a fixed $`W`$ section, with zero at the unused position for three slots. Enlarge to this finite union before reading only $`a,W`$. Given $`a,x`$ the common root has its original $`W`$ law. Independence is used before conditioning on the actual candidate choice.

Add all $`F`$ images to each stage covering $`V_f`$ and pull back by $`j`$. Each resulting equivariant subbundle $`D_n(h)`$ on the extended base has rank bounded uniformly in $`h`$. To descend to $`B`$, given $`b`$ sum all possible subspaces of conditional mass at least $`1/r`$, obtaining rank at most $`r\sup_h\dim D_n(h)`$. Finite-dimensional subspaces are countable in number, so varying $`n,r`$ covers almost every occurrence. Make this countable sequence increasing by finite sums. The original relation marginal is unchanged, so the conclusion holds on the original environment without applying the $`P_3`$ hypothesis to a possibly nonergodic new base. ∎

## 16.4. Conclusion over both fields

**Theorem 36.** Assuming D, S and the real parameter part of M, [Proposition R of §5.1](05-reduction.md) holds for every designated system and every row.

**Proof.** Start with $`k=3`$. Use S and Lemma 33 to add bad-orbit errors for all triples and take original nets by Proposition 27 and Lemma 11. Common transports of (16.4) remain admissible tests. Equivariance and probability preservation of independent actions also allow prelisting all pullbacks of (5.1). Retain all two-point inner products and designated projections. For four slots the starting point also includes $`P_3`$ over ergodic bases and we add the two cocycle tests by Proposition 30. Each addition precedes taking the net and uses finite lists.

In each case the original nets have §9.1(1), and Proposition 31 gives (2). For (3), genuine relations are stable under simultaneous $`\Gamma`$ action and project injectively to each endpoint. Thus all endpoints of a nonzero relation have the same stabilizer $`N`$, and (16.4) with countable enumeration excludes bad orbits. Fix the first endpoint's orbit. All endpoints lie in the fixed equivariant subspace

```math
                     V=A^N=\{v\in A:g v=v\text{ for all }g\in N\}.
```

Transport on $`V`$ factors through $`C=\Gamma/N`$ with $`\beta`$ satisfying (16.3). By Lemmas 34 and 35 each endpoint lies in a countable union of equivariant finite-rank subbundles. This persists upon projection to $`A^\dagger`$. Proposition 32 makes the projection of the relation to $`R^\dagger`$ zero. Taking the countable union over orbits gives $`R=0`$ for three slots or positive characteristic and $`R=R_0`$ for four rational slots, as required by §9.1(3).

First apply [Theorem 25](11-composition.md) for the three-slot conclusion over both fields. [Theorem 18](08-fields.md) and [Theorem 16](07-saturation.md) give $`P_3`$ over ergodic bases. [Corollary 26](11-composition.md) adds it to fitting arbitrary compatible laws, retaining signed two-point inner products and the finite additional list of S. This supplies the starting point for the second original nets. Applying the same three theorems with $`k=4`$ gives (5.2) and the designated diagonal target on one net. This proves R subject to D, M and S as stated. ∎

Two order constraints matter. First exclude bad orbits by a nondiagonal law and stationarization, then add exact equality tests in fitting. The diagonal limit alone cannot recover the two independent translations. Second, Proposition 32 and Lemma 35 can reuse the same net over all ergodic base extensions. Proposition 32 allows an entire system chosen from the limit. For a nonergodic extension Lemma 35 first descends by single-end conditional probabilities, without interchanging the net limit and ergodic decomposition.

---

[Previous · 15](15-rank.md) · [Contents](README.md) · [Next · 17](17-freezing.md)
