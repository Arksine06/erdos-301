# 30. From complete additivity to all original-base directions

Use the notation of [Chapter 28](28-system.md). Choose a complement $`N`$ of $`\mathcal L_0`$ in $`\mathcal L_X`$ and representatives over $`X`$ for a basis. Every nonzero combination has nonzero class over $`X`$, since otherwise it would also vanish after pullback to $`D`$. Put $`K_*=K(D_*/X)`$. We first establish finite fitting for $`K_*`$ and all original-base representatives, then restore the pure directions and $`D_*`$. The two-point terms and (5.1) are retained throughout. The [technical supplements](../notes/README.md) supply the coefficient, freezing and ascent calculations used below.

## 30.1. Fixing $`N_+`$ and the tail cocycles

Let $`N_+\subset N`$ consist of the directions admitting the following additive representation. There exists an additive $`P:\mathbb A\to H_c`$ with a measurable twisted cocycle representative such that
```math
 P(\mathbf 1)=[\beta],\qquad \mathcal U_h P(y)=P(hy)
       \quad(h\in H=\mathbb R_{>0}\times\prod_p\mathbb Z_p^\times).
```
Here $`\mathcal U_h`$ is external coordinate translation with convention $`\mathcal U_h[b]=[b(s,x/h)]`$. On a basis use [Proposition 52, part 1, and Lemma 53](26-splitting.md) to lift and extract additive coefficients. At the real place solve for a transfer function by external translation, smoothing and the cocycle law. At the finite places choose a common profile by local modes, then fix a typical external reference point. Finally lift along the tree edges of the valuation tail equivalence classes. Write $`v,w`$ for the endpoint valuations of an arrow and $`B(v,w)`$ for the resulting ordinary tail cocycle. The [coefficient calculation](../notes/representatives.md) gives
```math
  \beta(s,x)=j_{sx}B(v,w)
          +\partial(T_0+j_xV)(s,x)+ e(s,x)+j_{sx}G(s,x).            \tag{30.1}
```
The term $`T_0`$ comes from the difference between the original twist and the lift evaluated at $`\mathbf1`$ and must be retained. Combine the two ball errors by taking the minimum profile. The other terms are legal after division by $`sz`$, hence $`B`$ is legal too. Write $`u`$ for the combined ball coordinate and relabel by subtracting $`T_0+j_xV+j_xu`$. This step reads only $`X`$ and its compact auxiliary layers.

Fix these cocycles $`B`$. Define $`U\subset N_+`$ by the existence of a decomposition
```math
 B(v,w)=a_0(s)+V(w)-V(v)+G_0(v,w),\qquad w=v+\mathbf v(s),
```
where $`a_0`$ is a homomorphism to the additive adeles with each prime input divisible at the output prime outside a sparse set of places, $`V`$ is legal, and $`G_0`$ takes values in one admissible product of balls. In the [freezing calculation](../notes/freezing.md) the finite-place character has a minus sign. Passing to [Chapter 21](21-homogeneous.md) negates all the finite coefficients together and preserves the balls. Relabel a basis of $`U`$ one vector at a time. If a nonzero direction satisfied the strong condition, the transfer function and compact ball in the arithmetic decomposition would make its original class zero. If auxiliary layers were used, descend by Lemma 50. This contradicts the definition of $`N`$. We can therefore apply [Proposition 57](29-arithmetic.md).

If the accompanying layer $`K_*`$ is specified only by finite-rank columns, place the transport matrices in a countable product of compact groups and take a cover on an ergodic component. Denote the column law given $`x`$ by $`\nu_x`$. For the group coordinate $`g`$ the law $`g^{-1}_*\nu_x`$ is fixed. Draw a column from this law and multiply back by $`g`$ to obtain the correct marginal. By ergodicity fixing a typical column still gives a projection to the original layer. Fit on the cover and then project.

## 30.2. First enlargement

After removing the two-point projection restriction, restore the chosen $`B`$ on $`U`$. Suppose enlargement to $`N_+`$ fails and apply Lemma 56. Split the four slots into pairs, using the same frozen count within each pair and independent $`I,J`$ between pairs, each of intensity $`a\in(0,1/4)`$, with active intensity $`1-a`$. At large primes use the **full unit section** where the four terms sum to zero. Imposing separate cancellation on each pair would leave no freedom for resampling given the other two slots. For the same $`\xi\notin U`$, on the positive-probability event that the row sum has zero class, choose two slots across the groups and resample them twice independently given the remaining two. The integral of the squared conditional success probability is positive. Subtract to obtain
```math
            [j_{x'}(y(B^I-B^J))]=0 .
```
The difference $`y`$ has law absolutely continuous with respect to additive Haar measure. At each place at most two leading residues are excluded, the total variation error for the difference law is $`O(p^{-2})`$, and $`I_pJ_p>0`$ occurs only finitely often. Prove this first for the unrestricted difference law and then use domination for the successful sublaw. The kernel is a measurable rational subspace of positive measure. It is open because the difference set contains a neighborhood of zero. First extract the entire connected real axis. Then multiply only the finite part by an integer to enter the open ball. This proves the identity for every $`y`$.

By the [two-group freezing argument](../notes/freezing.md), Proposition 52, part 2, on the active base supplies a common transfer function. First use ergodicity to make the difference of the transfer functions constant modulo a ball, then resample the active counts. Choose witnesses according to the four total counts, independently of the coloring. In two successive stages pass from partial to full resampling at respective costs $`1/a,1/(1-a)`$. Apply [Lemma 42](19-increments.md) to the real place and the discrete direct sum. For the remaining joint error of entire rows modulo $`p`$ use the retention bound for the simultaneous test directly under the Poisson law, treating single-atom activations without replacing them by multiple atoms. Keep the finitely many exceptions $`v_p\ge2`$ individually. This gives $`\xi\in U`$, a contradiction.

## 30.3. Second enlargement and pure directions

Restore all three corrections in (30.1) to recover the original twists of $`N_+`$ over $`X`$. If enlargement to $`N`$ fails, apply Lemma 56 with a fixed anchor and simultaneous sparse insertions in the other three slots. Use a nonanchor partner for each two-row difference. On fixed small-prime classes the positive probability of zero row-sum class gives $`\Phi_i(y)=P_i(y)+C_i`$. The additive parts agree on restriction to $`\mathbb A`$ and the constants satisfy $`\sum_i(c_i/q_i) C_i=0`$. The [local difference, measurable mode and equivariance argument](../notes/anchor.md) requires a nonanchor partner at least as deep in the filtration. Each endpoint has at least one choice. To pass from an open subgroup to the full domain separate the real axis as in §30.2.

Within the same positive-measure event force activation at a prime $`p\equiv1\bmod m`$. The resulting density is the number of activations in that range divided by its mean. Take a distant range with mean between one and two. The second moment is bounded, allowing comparison before and after activation in the same positive event. The anchor stays fixed while the other constants are multiplied by $`1/p`$, giving $`C_0=0`$. Repeat for each unit residue class. The additive part thereby extends its small-prime equivariance to full external equivariance. Thus $`P_0(\mathbf1)=[\beta_\xi]`$, contradicting $`\xi\notin N_+`$.

Only now adjoin the pure directions. At each separation use the real-plane density in §28.2 to avoid finitely many extra resonance hyperplanes. Integrating the independent pure root, only fixed frequencies $`\xi_i=c_i\xi`$ can survive, and for these the moment is one, precisely as for Haar measure on the plane. Other frequencies vanish identically on base rectangles avoiding the closed resonance set. Use finite Fourier approximation and single-endpoint marginals to control the error. This gives the joint target for $`K_*`$, the original-base representatives and $`V=X\times\widehat{\mathcal L_0}`$.

Set $`Y'=D_*\vee\widehat{\mathcal L_X}`$, first in the coordinates with representatives over $`X`$. Then
```math
                       K(Y'/V)\subset K_*\vee V .
```
First use Lemma 48 to remove the nonpure phases above $`D_*\vee V`$. For any remaining finite-rank projection, integrate over the independent pure phases given $`x`$. The result is a covariant positive trace-class operator on $`L^2(D_*\mid X)`$. Its positive-threshold spectral projections lie in $`K_*`$. Taking the zero trace on the orthogonal complement gives the inclusion. The [successor step](../notes/lift.md) can therefore adjoin the distal tower of $`D_*`$ successively. **Only after this step** use transfer functions and compact auxiliary readings depending on $`D`$ to change the representatives of $`N`$ back to the original twists over $`D`$. Keep the initially fixed coordinates for the pure part. This completes finite fitting for $`Y'`$.

---

[29](29-arithmetic.md) ← [Contents](README.md) → [31](31-ascent.md)
