# 20. Two-end kernels and locally compact abelian groups

We prove [Proposition D](16-orbits.md) for a countable discrete abelian group $`C`$, an ergodic $`B/X`$, an ordinary cocycle $`\beta`$ and the subprobability kernel of (16.2). It suffices to have a nonzero kernel with positive probability under independent translations. For duality and locally compact abelian group structure see [Chapter 18](18-moving.md). For background on passing from characterwise coboundary tests to the original group see [Jamneshan and Tao, *An uncountable Moore–Schmidt theorem*, §1](https://arxiv.org/pdf/1911.12033#page=2). Here we allow errors depending on the base and arrows preserving only the measure class, so we give the reconstruction explicitly.

## 20.1. Obtaining lines from a neighborhood of characters

Denote the kernel by $`K`$. For $`\chi\in\widehat C`$, writing the circle additively and $`e(t)=\exp(2\pi it)`$, consider

```math
                    M_\chi=\int e(\chi(y))\,dK(y).
```

Integrating over the parameters, active point and endpoint fibers, $`\int|M_\chi|^2`$ is continuous in $`\chi`$ and positive at the trivial character, hence positive on a neighborhood. Fix $`\chi`$ there. Over the original base take the unitary bundle

```math
                  E_x=L^2(B\mid x),\qquad (U_s f)(sb)
                                         =e(\chi(\beta(s,b)))f(b).
```

By (16.2), along arrows $`M_\chi`$ is multiplied by the second endpoint phase times the conjugate of the first. Given parameters and the active point the endpoints have conditional product law, so the integral kernel $`M_\chi(b_1,b_2)`$ gives a Hilbert–Schmidt intertwiner from the first endpoint to the second, nonzero for a positive-measure parameter set. Check the almost everywhere fiberwise transport identities on a common countable dense family.

Positive spectral cutoffs of the two squared moduli give equivariant finite-rank subbundles. By [§17.2](17-freezing.md) these lie in the respective pullbacks of the finite-rank part of the original bundle. For either endpoint use the other endpoint's parameter as an independent seed and change variables under external multiplication. Taking all positive rational cutoffs shows the operator maps this part of the source into the corresponding target part and vanishes on the orthogonal complement in the source. Decompose the original finite-rank part into countably many irreducible blocks. A fixed pair of blocks has a nonzero intertwiner on a positive-measure parameter set. They remain irreducible after freezing, so the intertwiner is a constant multiple of a surjective unitary equivalence. By [Lemmas 38 and 39](17-freezing.md) both original blocks are lines.

Take a unit section of an original line as a function on $`B`$. Its modulus is invariant along arrows of $`B`$ and hence one by ergodicity and unit fiber norm. Writing it as $`e(f)`$ gives

```math
               \chi(\beta(s,b))-\big(f(sb)-f(b)\big)
                                      \text{ depends only on }s,x.              \tag{20.1}
```

We need neither simultaneous phase choices compatible in $`\chi`$ nor complete multiplicativity of the line. Restricting from full positive time to the original time band gives the same identity.

## 20.2. The dual of the group of all solutions

Set

```math
      E_*=\{(\chi,[f])\in\widehat C\times
         (L^0(B,\mathbb T)/L^0(X,\mathbb T)):\ (20.1)\}.
```

This is a closed Polish abelian group. The subspace of base functions is closed. Arrow differences are continuous in probability on the respective domains, also modulo base functions. The projection image $`K_*`$ contains a neighborhood of the trivial character, hence is an open and closed subgroup and compact. Projection onto $`K_*`$ is open by [§18.2](18-moving.md).

The kernel $`\Lambda`$ is discrete. For $`f`$ representing a kernel element, the modulus of the conditional average of $`\varphi=e(f)`$ is invariant on $`X`$, thus constant. If nonzero, $`\varphi/\mathbb E(\varphi\mid X)`$ is invariant on $`B`$, hence constant, giving $`[f]=0`$. Otherwise the integrated squared distance from $`\varphi`$ to any base phase is two, precluding approximation of the zero class in the quotient topology. Being discrete and separable, $`\Lambda`$ is countable. On a small neighborhood whose difference set meets the kernel only at zero, projection is a homeomorphism onto an open set. Thus $`E_*`$ is locally compact and dualizing the strict exact sequence gives

```math
       0\longrightarrow\widehat{K_*}\longrightarrow
          D_*=\widehat{E_*}\longrightarrow\widehat\Lambda\longrightarrow0.
```

Here $`D_*`$ is second countable locally compact abelian, $`\widehat\Lambda`$ compact, and $`q_*:C\to\widehat{K_*}\hookrightarrow D_*`$ has finite kernel and closed discrete cocompact image. Finiteness of the kernel follows because $`K_*`$ is open in the compact $`\widehat C`$, so its quotient is finite.

On the conditional product $`B\times_X B`$ take

```math
               (\chi,[f])\longmapsto f(b)-f(b').
```

This continuous homomorphism $`E_*\to L^0(B\times_X B,\mathbb T)`$ is given by pointwise pairing with a measurable $`D_*`$-valued $`p(b,b')`$. Indeed the proof of [§13.1](13-probes.md) applies to any second countable locally compact abelian parameter group. Take a joint version and correct Haar almost everywhere additivity using translation differences. A continuous character is determined by evaluation on a countable dense subset and the evaluation inverse is Borel. Continuity follows by integrating the exponential of the constant translation difference over a set of finite positive measure. Differences of two good points recover the original $`L^0`$ class for each fixed parameter.

Using the same countable dense parameters, on conditionally independent triples and for each fixed arrow respectively we have

```math
 \begin{aligned}
        p(b,b')+p(b',b'')&=p(b,b''),\\
        p(sb,sb')-p(b,b')&=q_*(\beta(s,b)-\beta(s,b')) .
 \end{aligned}
```

Thus $`p(b,b')=P_*(b)-P_*(b')`$. Sample $`b''\mid x`$ using a common seed and fix a good seed by Fubini. The second identity makes the residual equal on independent points given $`x`$, yielding an ordinary $`D_*`$-valued cocycle $`\gamma`$ on the original base with

```math
              q_*\beta(s,b)=\gamma(s,x)+P_*(sb)-P_*(b).              \tag{20.2}
```

The time-band identity extends by the return rule because both endpoints over the same $`X`$ use the same return dilation.

## 20.3. Removing the remaining translations on the original base

By locally compact abelian group structure $`D_*`$ has an open subgroup $`\mathbb R^n\times K_0`$ with $`K_0`$ compact. After quotienting by $`K_0`$ we obtain $`\mathbb R^n\times C_0`$ with $`C_0`$ countable discrete abelian. Indeed the identity on the open vector subgroup extends by divisibility to a retraction continuous by continuity on the open subgroup. Projection modulo a compact subgroup is closed and has compact preimages of compact sets, so $`q_*`$ in this quotient still has finite kernel and closed discrete cocompact image. Explicitly, the original closed discrete image meets compact preimages in finite sets, so its projected image is locally finite. The remaining quotient is an image of the original compact quotient. Retain the notation of (20.2) for the projected objects.

Push the kernel of (16.2) forward by

```math
                         y\longmapsto q_*(y)-P_*(b_2)+P_*(b_1)
```

and integrate against the conditional product at the two endpoint positions. The resulting subprobability kernel depends only on parameters and the active base. Under active arrows it is translated by

```math
                           \gamma^{I_2,h_2}-\gamma^{I_1,h_1}.
```

Mass is invariant over the active base, so by Lemma 1 depends only on parameters. Normalize on a positive-measure parameter set. Coordinatewise left medians show that the vector part of this difference is a coboundary. For the discrete part take the nonempty finite set of largest atoms. It is translated by the discrete part of the difference. The shape modulo translation ranges over a countable set and is invariant, hence fixed for each good parameter. Choose a representative. Its translation stabilizer $`F\le C_0`$ is finite. A translation sending the representative to the current set is unique modulo $`F`$ and measurable by enumeration. Thus the difference in $`C_0/F`$ is also an ordinary coboundary.

Restrict further to a positive-measure parameter set with the same $`F`$. The two independent pullbacks in $`\mathbb R^n\times(C_0/F)`$ are cohomologous with positive probability. For each real coordinate and the discrete factor apply [Lemma 38](17-freezing.md) and [Proposition 40](18-moving.md), proved in [§19.5](19-increments.md). The resulting $`D=\mathbb R^n\times C_1`$ enlarges $`C_0/F`$ only by finite index. Thus $`\gamma(s,x)=\xi(s)+T(sx)-T(x)`$ for a homomorphism $`\xi:G\to D`$. After projection and inclusion $`q:C\to D`$ still has finite kernel and closed discrete cocompact image. Substitute into (20.2) and combine $`T`$ with the projected $`P_*`$ to obtain (16.3), proving Proposition D. ∎

This establishes the ordinary cocycle hypothesis of [Theorem 36](16-orbits.md). M concerns twisted cocycles with division by the dilation, and S still requires the arithmetic of genuine tables. Both require further arguments.

---

[Previous · 19](19-increments.md) · [Contents](README.md) · [Next · 21](21-homogeneous.md)
