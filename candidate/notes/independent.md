# The independent-action test

[Supplements](README.md) · [Equation (5.1)](../book/05-reduction.md) · [Arithmetic experiment](experiment.md)

We show how the same law addresses a nonnegative error in (5.1). No table is selected separately for a point of the independent action.

## 1. Extracting finite rank with positive weight

On $`X\times W'`$ take the essential span of all equivariant subbundles of bounded rank. Take essential unions of the membership events for each numbered vector, then finite sums to obtain a countable increasing family. Moving only $`W'`$ by $`R_r`$ and transporting by $`M_r`$ preserves the class by commutativity. Composing with simultaneous transport shows that the span is invariant under moving only $`X`$. By ergodicity of $`X`$ it is $`V_f(w)`$. The individual subbundles need not read only $`w`$, and $`W'`$ need not be ergodic.

Bound the bad event by the sum over four designated bad positions. Fix one. Write $`w=R_{sD'}w_0`$, preserving $`\rho`$, and transport the equality to this point, incorporating $`d_i`$ into the individual sections. We obtain

```math
 \sum_i M_{Y_i}(R_{1/Y_i}w)v_i(R_{1/Y_i}w)=0
 \qquad\text{in }V_w.
```

The designated section is still required to lie outside $`V_f`$. Choose a measurable basis greedily by vector number. Integrating characters of the additive group against product dual Haar detects equality. Each factor reads $`w`$, the character and its own $`Y_i`$. We may now use [the independent private law and the one-position estimate](graphs.md).

If the unnormalized mass stays positive along a sequence, for some $`K,U_i`$ a positive proportion of $`w`$ have a large character integral of the circular-frequency supremum at the designated position. Put $`w'=R_{1/U_i}w`$, $`n=A_i m`$, $`z=R_{1/n}w'`$. Removing $`M_{U_i}(w')`$ preserves dual Haar and gives label $`M_n(z)v_i(z)`$. Apply the energy argument of [§§4–5](graphs.md) to the nonnegative graph weight restricted to the designated bad event. A lift of the generator of the integer projection and boundedly many vertical labels span the good labels even over a field of positive characteristic. On the countable list of subspaces of dimension at most $`d`$, choose the first $`P(w')`$ attaining a slightly reduced threshold, using zero if none exists. We obtain

```math
 \int\mathbb E_A\sum_m w_{i,U_iA}(m)
       1_{\{v_i(z)\in J\setminus V_f(z)\}}\,d\rho(w')\gg1,\qquad
 J=M_n(z)^{-1}P(w'). \tag{1}
```

$`P`$ can change with the scale.

## 2. The limiting kernel

Remove the event restriction and replace the position weights by $`H/m`$ on **all** $`T`$-rough integers $`m`$. Retain the original law of $`w'`$ and the independent marginal of $`A`$. Record $`z,J`$, $`t=n/B`$ and the private binary valuation vector $`u`$ with unused coordinates filled independently. The original weights are dominated by a constant times these weights, so (1) still has positive mass on a fixed compact band. For $`0<a<b`$, the single sieve gives

```math
 \sum_{P^-(m)>T,\ aB/A<m<bB/A}H/m
 \ll (b-a)/a+O(T^6A/(aB)).
```

There are $`O(T^4)`$ nonzero frequencies with geometric sums $`O(T^2)`$ each and $`B/A\gg T^{20}`$. Conditional on the integer data $`z`$ has law $`\rho`$. Apply this bound to cylinders and subdivided intervals. In a local weak limit the marginal of $`(u,t,z)`$ is dominated by a constant times the Bernoulli product $`\nu(du)`$ times $`dt/t`$ times $`\rho(dz)`$.

Encode generating coordinates, vector numbers, operations, transports, $`V_f,v_i`$, their translates and membership in $`J`$. On each compact band the tails of fixed integer labels are uniformly controlled by the original law. **Record linear independence of every finite numbered tuple as a separate bit.** Over a countable field dependence is a countable union of equation events, so this bit is measurable and is recovered under the joint base law by absolute continuity. Even over the rationals, exclusion of $`d+1`$ independent members is now a finite-coordinate test. Closure under addition, the rank bound and the positive membership mass pass by countably many tests and truncation.

Fix $`s`$ moving only primes $`>P_0`$ with binary source and target. Eventually $`A\mapsto sA`$ leaves $`m,w'`$ and the witness fixed. The weight $`H/m`$ does not acquire a factor $`s`$ and $`dt/t`$ is invariant. Thus the kernel against the fixed reference product obeys

```math
 K_{u+v(s),st,R_{1/s}z}=(M_{1/s}(z))_*K_{u,t,z}.
```

Keep the marginal density in this kernel, taking zero where the density is zero.

## 3. Returning to the full base

Restrict to the countable invariant fibers $`\mathcal O_z=\{J:\dim J\le d,\ J\not\subset V_f(z)\}`$. The resulting kernel is nonzero by (1). Square roots of its atom masses define a nonzero field $`F(u+v(s),st)=U_s^{-1}F(u,t)`$ for the fixed unitary representation

```math
 {\cal H}=\int^\oplus\ell^2(\mathcal O_z)\,d\rho(z),\qquad
 (U_s f)(R_s z,M_s(z)J)=f(z,J).
```

Put zero counts at $`p\le P_0`$. This binary base is equivalent to the positive-measure slice of the product Poisson law of means $`1/(6p)`$ where the low counts vanish and the rest are squarefree. The conditioned activation probability $`1/(6p+1)`$ differs from the required $`1/(6(p+1))`$ by a summable error. Extend along finite changes with their simultaneous real dilations. Consistency follows from the relations on the slice, whose saturation is conull. Add unused unit coordinates. Split the original Poisson intensity into frozen $`5/6`$ and active $`1/6`$. [Lemma 37](../book/17-freezing.md) gives a nonzero inverse field on the original base.

On each cyclic subspace generated by $`v`$ set

```math
 C\left(\sum_s a_s U_s v\right)=\sum_s\overline{a_s}U_{s^{-1}}v.
```

Commutativity conjugates the Gram matrix under inversion. Hence $`C`$ is a well-defined antilinear isometry with $`CU_s^{-1}=U_s C`$. Combine countably many orthogonal cyclic summands. The resulting forward field selects, at each $`(x,z)`$, the members of nonzero maximum absolute value. They form an equivariant finite family, nonempty on a set of positive measure. Restrict to a positive-measure invariant part with bounded family size and put zero elsewhere. Taking the sum of the member subspaces gives an equivariant bounded-rank subbundle outside $`V_f`$ on a positive-measure set. This is impossible by its definition. The initial restriction to $`\mathcal O_z`$ is essential here.
