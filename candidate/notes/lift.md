# Lifting finite fitting through the distal tower

This supplement proves the ascent used in [Chapter 31](../book/31-ascent.md). We use four positions throughout, with rows and compatible laws from [Chapter 2](../book/02-density.md), separable conditional Hilbert spaces from [Chapter 3](../book/03-systems.md), finite fitting from [Chapter 4](../book/04-tables.md), Proposition S from [Chapter 5](../book/05-reduction.md) and the freezing conventions of [Chapter 17](../book/17-freezing.md).

## 1. Statement and experiment

Let $`W/X`$ be ergodic and $`V=X\times\Sigma\subset M\subset W`$, where $`\Sigma`$ is the compact dual of an at most countable-dimensional discrete rational vector space, Haar given $`X`$, with pure division transport. Fix a four-slot row $`c`$. The factors read at the different slots may differ but must contain $`V`$. Given $`(x_i)`$ the target first draws phases from Haar law $`m_c`$ on $`\sum c_i\eta_i=0`$, then completes the endpoints independently by their respective kernels given $`(x_i,\eta_i)`$. Fitting means finite fitting for these product moments and, **in the same experiment**, two-point inner products weighted by base rectangles and the errors (5.1), for every height threshold and compatible law. We prove

```math
 \begin{gathered}
      M\text{ fitted},\quad K(W/X)\subset M
       \ \Longrightarrow\ M\vee K(W/V)\text{ admits fitting},\\
      M'\text{ fitted},\quad K(W/V)\subset M'
       \ \Longrightarrow\ K(W/M')\text{ admits fitting}.
 \end{gathered}                                                    \tag{A}
```

If also $`W/M`$ is distal, the first implication followed by iterations of the second and increasing limits gives $`W`$. Either the two-point tests or (5.1) may be omitted. They enter only in the separation step of this section.

### 1.1. Replacing the parameter law

Write $`J=K(W/V),\ J_M=K(M/V)`$. For the first implication of (A), induct on the set of positions allowed to read $`M\vee J`$, with the others reading $`M`$. Take the newly admitted row as anchor 0. For the second implication pass from $`M'`$ at all positions to $`K(W/M')`$ at all positions. If a step fails, Lemma 8 gives a genuine table inequality

```math
                   H_0+B+\sum_\ell\alpha_\ell e_\ell\ge0
```

with target $`H_0^{\rm tar}<-\delta`$ on a set of positive measure under a compatible law. Here $`B`$ is a sum of two-point terms, $`\alpha_\ell\ge0`$ and $`H_0`$ includes the constant. Partition the finite collections of conditional means given $`x_i,\eta_i`$ into small cells in $`L^1(d\eta_i)`$. Since the individual phase marginals are Haar, replacing factors one at a time shows that every choice of four points in some tuple of cells still gives target $`<-\delta/2`$. Old fitting holds for **every** compatible law, so we can replace the original joint law by the experiment below hitting those cells with positive probability.

Choose compatible density points. At $`p\le P`$ use equal-radius additive balls in $`c_i/z_{ip}`$ and at the real place equal-radius interior boxes in $`c_i/t_i`$. First increase finite-place precision and the common cutoff while conditioning on the entire real variable, then apply real differentiation. Marginal absolute continuity allows this order simultaneously at all positions. For instance take a common small-prime ball exponent at least $`P+\max_{i,p} v_p(c_i)`$ to get refining partitions fixing all small-prime valuations. When $`p\nmid c_i`$, $`v_p(c_i/z_{ip})\le0`$ so exponent 1 suffices. At the small primes and real place choose the first three offsets independently and the fourth as minus their sum. At small primes each offset has ball Haar law. At the real place take the first three uniform within one quarter of the radius, giving a bounded density ratio for the fourth. After inversion the finite Jacobian is constant on each ball and the real Jacobian bounded above and below on a small interior band. Thus the small-prime and real marginal laws at each endpoint are dominated by a fixed multiple of normalized box measure.

Write $`q_i=\prod_{p\le P}p^{v_p(z_{ip})}`$, a **positive integer**. Take the active root $`x=(v,d)`$ with $`d\in H=\mathbb R_{>0}\times\widehat{\mathbb Z}^{\times}`$, initially with small-prime valuations zero. Choose its real coordinate and small-prime units independently with densities and solve for $`h_i\in H`$ so that

```math
       x_0=q_0 x/h_0,\qquad x_i=q_i j_I x/h_i\quad (i>0),\qquad
       j_I(v,d)=(v+1_I,d).                                      \tag{B}
```

At the small primes and real place $`j_I`$ acts trivially. For fixed root the first three $`h_i`$ are the three free reciprocals times nonzero constants, and the fourth is determined by their weighted sum. Thus given all four $`h_i`$ the root still has a density, and $`h_0,h_1`$ have a joint density.

Choose $`p>P`$ outside all coefficient supports. In the first implication of (A) select $`I`$ independently prime by prime with probabilities $`w_p=\theta_p/p,\ \theta_p=1/\log\log p`$. For the second take $`I=\varnothing`$. Use geometric active valuations and independent Haar root units. Write $`a_i=c_i/q_i`$. Given $`I`$ sample independently at each large prime from the normalized unit section

```math
          p^{1_I(p)} a_0h_{0p}+\sum_{i=1}^3 a_i h_{ip}=0 .
```

by choosing three units freely, solving for the last and conditioning on its being a unit. Each unit marginal is uniform and the active root independent of these large-prime parameters. In the marked experiment the large-prime valuation density at every nonanchor endpoint relative to the original law has second moment $`\prod_{p>P}(1+(p-1)w_p^2)\to1`$ since forcing an increment of 1 at a prime has density $`p1_{v_p\ge1}`$. We use $`\sum\theta_p^2/p<\infty,\ \sum w_p=\infty`$. Thus each endpoint's high tail approaches the original one in total variation. Adding the small-prime and real errors in a union bound over four endpoints leaves positive probability of hitting the cells. All reciprocal constraints hold.

An elementary alternative valid here and in §3 is $`\theta_p=(1+\sum_{q\le p,\ q\ {\rm prime}}1/q)^{-1}`$, accumulating from 2 and using marks only at $`p>P`$. Write $`s_p`$ for the parenthesis. Then $`s_p\to\infty`$ since otherwise $`\prod_p(1-1/p)^{-1}`$ would be finite although its finite expansions dominate arbitrary initial harmonic sums. Integral comparison for $`\sum\Delta s_p/s_p`$ and $`\sum\Delta s_p/s_p^2`$ gives divergence and convergence respectively. Within a real logarithmic bin of width less than 1, variation of $`s_p`$ is bounded by the sum of reciprocals of integers there. Weight ratios within a bin are therefore absolutely bounded as well.

**The density for the anchor and second row.** Fix $`h_0,h_1`$ modulo $`p`$. The remaining two units have a prescribed weighted sum, giving $`p-1`$ choices when the prescribed value is zero and $`p-2`$ otherwise. Without a mark, under independent units the first case has probability $`1/(p-1)`$, so the normalized density is

```math
  \frac{p-2+1_{\{a_0h_0+a_1h_1=0\bmod p\}}}{p-2+1/(p-1)} .
```

Its total variation distance from the independent law is $`O(p^{-2})`$. With a mark the prescribed value is nonzero and this **pair** consists of independent units. Solving for the fourth unit after fixing the first two introduces no extra bias in lifting to higher precision. Replacing the tail by an independent product costs vanishing total variation. Thus given $`I`$ the joint law of $`(h_0,h_1)`$ is absolutely continuous relative to two copies of Haar measure. No four-way independence is assumed.

### 1.2. The kernel supplied by earlier fitting

Use Lemmas 9 and 10 to fit only the old combination while reading every $`W_i`$. For each common move $`s`$ include old projections, generating rectangles, single-slot observations, transports and conditional means. The original inequality still holds at $`sa`$ since height uses only ratios. Multiply by all four domain indicators and an arbitrary nonnegative base rectangle. Replace two-point sections by the moved sections transported back along $`s`$, still admissible tests. In (5.1) replace the root sample $`w`$ by $`R_s w`$. The whole vector relation transports back by invertible $`M_s^{-1}`$ and the equivariant finite part persists, so this error is unchanged. Nonnegative errors with bounded weights still vanish. Thus given all endpoint bases we have the old combination target and nonnegative conditional mean of $`H_0`$ under every admissible common move. No upper-level functions multiply the eliminated signed terms.

Pull the kernel back along (B). Given the parameters, average the transported kernels within finite columns on the positive-density support of the active sample and extend to the full positive time base. Ergodicity of the active base and positive section measure give full saturation. **After extension** use the parameter marginal times an independent active reference probability. The negative-cell test is needed only on the original sample support. Transport preserves countably many endpoint marginals and the old projections. The inequality still holds on the actual sample support at fixed parameters. The stationary kernel cannot already have the new target, by the contradiction on hitting the negative cells.

Return all systems to the band as in [§1.2](../book/01-base.md). Take the first admissible return multiplier $`r(x)`$, using 1 on the original band, and send the pure phase to $`\eta/r(x)`$. Use the same return point for bases, factors and projections. Transport by $`s`$ corresponds to in-band transport by $`r(sx)s/r(x)`$. Thus finite rank and centering pass both ways. Returned single-endpoint marginals are absolutely continuous relative to the original law. Indeed first change the external variable nonsingularly for fixed parameters. Once the common active reference law is restored, apply the averaged absolute continuity for marks above. Integer and return multipliers require only countably many pieces.

The kernel each time is conditional on $`(I,h,x)`$. On conditioning further on all $`\boldsymbol\eta`$ we can directly use only the old combination's product law. In particular in the first implication of (A), given the parameters, active root and all phases, **all $`M_i`$** have conditional product law. At positions still restricted, correct single-endpoint marginals alone do not give the desired $`J_i`$ kernel conditional on all phases.

## 2. First partial trace and compact projections

### 2.1. Fixing the projection at one endpoint

For any finite-rank basis list $`e`$ over $`V`$ in the original system, $`\mathbb E[e\mid M]`$ transforms by the same matrices and hence spans a finite-rank family over $`V`$. Its Gram matrix transforms by unitary conjugation, with measurable rank and support projection. Density of the bounded finite-rank algebra gives

```math
  J_M\subset J,\qquad
  \mathbb E[f\mid M]=\mathbb E[f\mid J_M]\quad(f\in L^\infty(J)).
                                                                    \tag{C}
```

This is conditional independence of $`J`$ and $`M`$ over $`J_M`$ at a single endpoint. On $`L^2(M\mid v_i)`$ let $`P_i`$ project to $`L^2(J_M\mid v_i)`$, where $`v_i=(x_i,\eta_i)`$. Countably many dense conditional sections and endpoint conditional expectations give its matrix entries, defining a measurable projection field covariant along endpoint arrows. We show that these original projections apply simultaneously within the four-endpoint joint kernel.

### 2.2. Tracing only separable matrix indices

At the four endpoints choose finite-rank basis lists $`e_i`$ in $`J`$ orthonormal over $`V`$, allowing constants, with $`e_i(sy)=R_i(s,v_i)e_i(y)`$. Write $`d_i`$ for their dimensions. Ergodicity of $`W`$ gives $`\|e_i\|^2=d_i`$. Given the parameters, active root and all $`M_i`$ take

```math
  F=\mathbb E[\otimes_i e_i\mid I,h,x,(M_i)_i].
```

At fixed parameters, root and all phases, the old $`M`$ product law puts this tensor in $`\bigotimes_i(L^2(M_i\mid v_i)\otimes\mathbb C^{d_i})`$ with squared norm at most $`\prod_i d_i`$. Transport is the tensor product of the $`L^2`$ pullbacks and the $`R_i`$.

Define $`S_i`$ by tracing $`|F\rangle\langle F|`$ over the other three legs and the current matrix index and integrating over $`m_c(d\boldsymbol\eta\mid\eta_i)`$. Explicitly, for $`f\in L^2(M_i\mid v_i)`$,

```math
 \langle S_i f,f\rangle =
 \sum_{\boldsymbol\alpha}\int
 \left|\int \overline{f(m_i)}F_{\boldsymbol\alpha}(\mathbf m)\,d\nu_i(m_i)\right|^2
       \prod_{j\ne i}d\nu_j(m_j)\,dm_c(\boldsymbol\eta\mid\eta_i),       \tag{D}
```

where $`\nu_j=M_j\mid v_j`$. Countable bases and polarization give measurability. Summing on a basis gives trace $`\int\|F\|^2dm_c(\boldsymbol\eta\mid\eta_i)`$. Common division preserves plane Haar and transports the kernels conditional on one phase correspondingly. The current $`R_i`$ reads only $`v_i`$ and the remaining $`R_j`$ do not read $`m_i`$. All can therefore be taken outside the inner integral and cancelled by unitarity. Thus $`S_i`$ is covariant under the original scalar fiber transport. This step generally fails if $`R_i`$ reads $`m_i`$.

### 2.3. Recovering the original projection after freezing

The full positive time base $`X^+`$ still requires $`v_p\ge0`$. For instance the image of $`x\mapsto2x`$ misses the cylinder $`v_2=0`$. The integer multipliers of (B) are therefore invertible only onto their images in $`X^+`$. In each row use the actual $`1/q_i`$ arrow to transport the operator to $`x/h_0`$ or $`j_I x/h_i`$, sending $`\eta_i`$ to $`q_i\eta_i`$, still Haar. Make this change only **after taking the single-leg operator** in (D). No preservation of the original plane by separate changes of the four phases is needed. Next change the external variable by the measure-class automorphism $`d\mapsto d/h_i`$. For the anchor this already gives an operator covariant over the original base. Positive spectral thresholds give finite-rank families, so in the original parameter representation $`(1-P_0)S_0=0`$.

For nonanchor rows put

```math
 \mathcal E_x=\int^\oplus_{\eta\in\Sigma}
       {\rm HS}\big(L^2(M\mid x,\eta)\big)\,dm(\eta),\qquad
  (\Pi^\perp_x L)(\eta)=(1-P_{x,\eta})L(\eta).
```

Transport acts by division on $`\eta`$ and unitary conjugation on operators. The projection $`\Pi^\perp`$ is measurable and equivariant. Every original-base equivariant section $`L`$ satisfies $`\Pi^\perp L=0`$. Indeed for almost every $`(x,\eta)`$ the positive rational threshold spectral projections of $`LL^*`$ give finite-rank families over $`V`$, hence lie in $`J_M`$. Their closed span contains the range. We make no compactness assertion about the operator on the direct integral.

Change active valuations to the equivalent Poisson law of intensity 1. First use marks $`I_p\sim{\rm Pois}(\theta_p/p)`$ with $`\theta_p=0`$ at small primes. The total $`v+I`$ has intensity $`1+\theta_p`$ and law equivalent to the original one. The two finite-prefix density second moments are
$`\exp(\sum\theta_p^2/p),\ \exp(\sum\theta_p^2/((1+\theta_p)p))`$
respectively. Uniform boundedness gives absolute continuity in both directions. The actual Bernoulli marks are absolutely continuous relative to the Poisson marks since finite prefixes have densities and the tail total variation is bounded by $`O(\sum_{p>P'}w_p^2)`$, tending to zero as $`P'\to\infty`$. Sample additional parameters from their conditional law given the marks using an independent seed. On the Poisson mark space read the operators only where $`d\Pr_{\rm Bern}/d\Pr_{\rm Pois}>0`$, setting them to zero elsewhere. All parameters given the marks are independent of the active point. Fix almost any seed. For each marking change $`d\mapsto d/h_i`$ and remove $`q_i`$ as above to obtain a jointly measurable frozen section of $`\mathcal E`$ with norm controlled by the trace bound in (D). Apply [Lemma 37](../book/17-freezing.md) with frozen fraction $`\theta_p/(1+\theta_p)`$. The pullback of $`\Pi^\perp`$ annihilates every such section since it belongs pointwise to the closed span of the original equivariant sections. Returning to (B) gives

```math
                        (1-P_i)S_i=0 .
```

This holds jointly almost everywhere in parameters and active point. Fixing an infinite $`I`$ first generally does not make $`j_I`$ nonsingular.

### 2.4. Detecting failure after projection

Sum (D) over an orthonormal basis for the range of $`1-P_i`$ to obtain

```math
 0=\operatorname{tr}((1-P_i)S_i)
   =\int\|((1-P_i)\otimes 1)F\|^2\,dm_c(\boldsymbol\eta\mid\eta_i).
```

The identity acts on all unprojected factors including the current matrix index. Since the $`P_i`$ act on different legs, the four conclusions give $`F=(\otimes_i P_i)F`$ with matrix indices retained. Hence in the joint kernel given parameters, root and all phases, for bounded $`g_i(M_i)`$,

```math
         \mathbb E\prod_i e_{i,\alpha_i}g_i
             =\mathbb E\prod_i [e_{i,\alpha_i}\cdot(P_i g_i)].                \tag{E}
```

On the right each basis function multiplies its projected test. The product law of $`M_i`$ makes projection of a product test factor endpoint by endpoint. The target kernel also satisfies (E) by (C).

Use countable generating algebras and the required finite-rank lists at each endpoint. Close under products and conjugation and take a common conull set. Add countably many uniformly bounded approximations to prescribed tests if necessary. Control the successive $`L^1`$ errors by the correct single-slot marginals **given the root before conditioning on all phases**, then disintegrate over the phases. This extends (E) to all required $`J_i`$ tests without asserting additional single-endpoint laws given all phases. Equivalently the joint kernel of the $`J_i`$ given all $`M_i`$ reads only the $`J_{M,i}`$, common parameters and root. Conversely one can complete the joint $`J_i`$ law independently at each endpoint by $`M_i\mid J_{M,i}`$.

Thus failure remains visible when reading only $`J_i`$ on admitted rows and $`J_{M,i}`$ on restricted ones. Reading only $`J_{M,0}`$ also at the anchor would fall within the old combination with its correct target. Approximate in the indicated algebra and subtract from the anchor finite-rank test its projection onto $`J_M`$. Its target moment is then zero. The difference remains in a finite-rank family with a basis over $`V`$ orthogonal to $`J_M`$. Use corresponding finite-rank bases at the other endpoints. Countable product tests detect the failure. Coefficients over $`V`$ factor out given the phases, so some fixed basis lists yield a nonzero tensor on a positive-measure parameter set,

```math
   T=\mathbb E[\otimes_i e_i\mid I,h,x,\boldsymbol\eta].
                                                                    \tag{F}
```

Decompose the anchor list over the original $`V`$ into irreducible sublists. Split successively by a proper invariant subbundle and its orthogonal complement. Ranks are finite and constant and orthogonalization measurable. This procedure does not need arbitrary irreducible subbundles to be mutually orthogonal. Some fixed irreducible anchor list still witnesses (F) on a positive-measure set. If a $`V`$-measurable unitary change of frame made its matrix transport depend only on $`X`$, the new list would generate a finite-rank family over $`X`$ inside $`K(W/X)\subset M`$. Changing back keeps it in $`M`$ and it belongs to $`J`$, hence by (C) to $`J_M`$, a contradiction.

## 3. Multiple insertions before block decomposition

We show that (F) forces the forbidden change of frame, proving the first implication of (A). Use the zero-sum coordinates $`u_i=c_i\eta_i`$ and matrices

```math
 N_i(s,x,u_i)=R_i(s,x_i,u_i/c_i).
```

At fixed parameters (F) transforms by $`\otimes_i N_i`$. The plane is parametrized by three independent Haar phases. The root base is ergodic and the pure phase extension relatively weakly mixing, so $`\|T\|`$ is almost surely constant. We use Lemma 7 only over the original intensity and its extensions, returning to the original band first if necessary and then propagating along orbits. On a possibly nonergodic conditional square of finite label extensions, invariant functions similarly read only the square base, without necessarily being constant.

The anchor $`N_0`$ has the original anchor's irreducibility and change-of-frame criterion. Indeed go from $`(x/h_0,q_0u/c_0)`$ along $`q_0`$ to $`(q_0 x/h_0,u/c_0)`$. Changing frame by the unitary of this arrow identifies the two transports by $`sq_0=q_0s`$. The first system uses the invertible base map $`x\mapsto x/h_0`$ and invertible phase map $`u\mapsto q_0u/c_0`$ independent of the base. This avoids taking an inverse outside $`q_0 X^+`$.

### 3.1. An event involving only fixed lists

Let $`d_0,d_1`$ be the dimensions of the chosen anchor sublist and the still undivided row 1 list. Require the integral of the squared norm in (F) to be positive and the transport and covariance identities for (F) to hold. This good parameter event is measurable by the joint kernel, countably many arrows and zero error integrals. **No parameter-dependent irreducible decomposition or labels have yet been chosen.** Restrict the parameter law to this event and project to $`(I,h_0,h_1)`$. By §1 this projection is absolutely continuous relative to the marking law times two Haar measures. On the positive-density set of this pushforward require the conditional laws to concentrate on good parameters in the corresponding fibers. Discard a null set and take a piece $`E`$ of positive reference measure with bounded real logarithms. Every selected triple thus has a completion of the remaining parameters giving a nonzero tensor. Different triples may use entirely different completions.

Take the countable union of original null sets for the composition laws, unitarity and other prescribed identities of the $`R_i`$, including all rational translates. Averaged absolute continuity from §1 gives a conull set of $`I`$ such that for each such $`I`$, almost every active point and phase avoids these null sets after $`j_I`$. Countably many real bands cover $`X^+`$. For fixed such $`I`$ any fixed external translation is allowed by first changing the active variable $`d`$. There are countably many finite flips and they preserve the large-prime marking measure class, so all may be required to qualify simultaneously. No later parameter-dependent blocks are needed in specifying these original null sets.

### 3.2. Simultaneous changes with bounded second moments

Put $`D=1+d_0d_1^2`$ and $`U_p=\Delta(p)\in H`$, equal to $`p`$ at the real and finite places other than $`p`$, and 1 at $`p`$. We claim that there exist a common $`I,h_0,h_1`$ and $`D`$ distinct distant primes outside $`I`$, the first denoted by $`p_*`$, satisfying

```math
             (I\cup\{p\},h_0,U_{p_*}h_1/U_p)\in E
                         \quad\text{for every selected }p.                    \tag{G}
```

Choose the two real logarithms uniformly in bounded intervals slightly wider than the band of $`E`$, the units independently Haar and the marks independently. On a band widened by another 1 approximate $`E`$ by a cylinder $`C`$ using finitely many marks, units modulo $`m`$ and finitely many real intervals. Take $`0<\tau<1`$. Choose a sufficiently distant prime segment with $`1\le\sum w_p\le2`$. Group by residue modulo $`m`$ and real logarithmic bins of width $`\tau`$. Discard groups of fewer than $`D`$ primes. The cost tends to zero since bin $`n`$ loses at most $`mD`$ primes of weight $`O(e^{-n\tau})`$ each. Choose a remaining group proportionally to total weight, then draw an ordered list of $`D`$ primes uniformly without replacement. Far enough out the within-group weight ratios are bounded independently of $`m,\tau`$. Thus each draw has marginal $`\pi_p\le C_0w_p`$ for an absolute $`C_0`$.

For draw $`k`$ the density of the marking after forced insertion is

```math
                  \sum_p \frac{\pi_p}{w_p}1_{\{p\in I\}}
                     \le C_0 N,\qquad N=\sum_{p\text{ in the segment}}1_{\{p\in I\}} .
```

We have $`\mathbb E N^2\le2+2^2`$. Given all drawn primes the extra translation still preserves Haar measure and the shifted real band has bounded density relative to the widened band. Thus the joint density of the marks and both external parameters is bounded by a constant times $`N`$. By Cauchy–Schwarz choose the cylinder error small enough that the sum of probabilities for the initial and all $`D`$ modified samples to lie in $`E\triangle C`$ is below one quarter of the initial probability of $`E`$. Next shrink $`\tau`$ and avoid $`\tau`$-neighborhoods of the finitely many real interval endpoints. Finally move the segment far enough that the probability any selected prime was marked initially, $`\le D\max w_p`$, is arbitrarily small and all finite coordinates used remain unchanged. The unit ratios equal 1 modulo $`m`$ and the real logarithmic shifts are less than $`\tau`$. Among initial hits of $`E`$ we can therefore obtain (G).

### 3.3. A common second row

Fix (G) and complete the parameters separately for each prime. The anchor matrix is common. Put $`x_* = q_1 j_I x/(U_{p_*}h_1)`$. At insertion $`p`$ the position of row 1 is precisely $`p x_*`$ since $`j_{\{p\}}`$ increases the valuation and $`U_p`$ changes the units and real coordinate, together giving the actual $`p`$ arrow. Put $`N_1^*(s,x,u)=R_1(s,x_*,u/c_1)`$ and write $`A_p(x,u)`$ for transport from $`(x_*,pu/c_1)`$ to $`(p x_*,u/c_1)`$. Then

```math
 N_1^{(p)}(s,x,u)
  =A_p(sx,u/s)\,N_1^*(s,x,pu)\,A_p(x,u)^* .
```

First change the tensor back by this identity. Decompose $`N_1^*`$ only once, into at most $`d_1`$ irreducible matrices. For each fix the algebra frame of §5 and for multiplicity-free algebras fix a tree lift of the labels. In every comparison pull these choices to $`pu`$. Multiplication of the phase by $`p`$ is an automorphism commuting with dilation, preserving irreducibility and the full finite-rank algebra. The anchor likewise uses a single frame and lift. For each $`p`$ project leg by leg onto irreducible blocks keeping a nonzero tensor, allowing separate decompositions of the other two legs for each $`p`$. The tensor is still sampled on the original zero-sum plane. Replacing just $`u_1`$ by $`pu_1`$ need not preserve the plane.

## 4. Separation, additivity and descent of circle cocycles

Here $`B`$ denotes the common base or a finite label extension of it. Write $`[f]`$ for the class of a circle-valued cocycle on $`B\times\Sigma`$ modulo measurable coboundaries and base cocycles, with additive notation for classes. Use the same convention with several independent phases.

**Four-corner separation.** Suppose for independent $`u,v`$ we have

```math
                F(sb,u/s,v/s)=f(s,b,u)\overline{g(s,b,v)}F(b,u,v),
                   \qquad |F|=1 ,
```

Take independent $`u,u',v,v'`$. Set $`D(u,u';v)=F(b,u,v)\overline{F(b,u',v)}`$. The expression
$`D(u,u';v)\overline{D(u,u';v')}`$
is invariant along arrows, hence reads only the base, say $`C(b)`$. Take an independent $`v''`$. Cancellation among the three pairs $`(v,v'),(v',v''),(v,v'')`$ yields $`C^2=C`$ and hence $`C=1`$. We have made no restriction to a diagonal. By Fubini fix typical $`u',v'`$ and put $`e(b,u)=F(b,u,v')`$ and $`\overline{h(b,v)}=F(b,u',v)/F(b,u',v')`$. Then $`F=e(b,u)\overline{h(b,v)}`$ almost everywhere with both factors of modulus one. Substitution gives

```math
       \frac{e(sb,u/s)}{e(b,u)f(s,b,u)}
        =\frac{h(sb,v/s)}{h(b,v)g(s,b,v)} .
```

The two sides are functions of conditionally independent variables given the base, so their common value is a modulus-one function of $`s,b`$ alone. Composition makes it a cocycle. Thus $`f,g`$ are cohomologous to the same base cocycle. This proof also works with additional independent phases included in $`B`$. It avoids inferring operator rank from the dimension of the top singular space.

**Additivity.** If $`\prod_i b_i(s,b,u_i)`$ is cohomologous to a base cocycle on the zero-sum plane, add and subtract an independent Haar phase $`a`$ on any two legs $`i,j`$ and divide the identities. Use $`u_i,u_j`$ and one remaining phase as free independent coordinates. The transfer generates an ordinary finite-rank line in the remaining free phase and hence does not read it. Both differences use the same $`a`$ transported by $`a\mapsto a/s`$ on the enlarged base. Apply four-corner separation to the independent coordinates $`u=u_i,v=u_j-a`$ over $`(b,a)`$ to obtain

```math
 \frac{b_i(u+a)}{b_i(u)}\sim d(a)\sim\frac{b_j(v+a)}{b_j(v)}
```

where $`\sim`$ means agreement up to a coboundary. Interchange $`u,a`$ and divide again. The ratio of $`b_i(u)/d(u)`$ to $`b_i(a)/d(a)`$ is a coboundary. Another application of four-corner separation to each leg gives $`[b_i]=[d]=[b_j]`$ and $`[b_i(u+a)]=[b_i(u)]+[b_i(a)]`$. For $`n\ge2`$ expand $`b_i(nu+v)`$ using both independent coordinate pairs $`(nu,v)`$ and $`(u,(n-1)u+v)`$. Induct and cancel the independent $`v`$ to get $`[b_i(nu)]=n[b_i(u)]`$. Since multiplication by $`n`$ is invertible, classes satisfying additivity have no nonzero torsion.

**Descent.** Suppose a cocycle reading only a smaller base and an independent phase becomes a base class on a larger base. Take two conditionally independent copies of the larger base over the smaller one sharing the same phase. The ratio of their transfers transforms by a square-base scalar, hence is an ordinary finite-rank line in the phase and reads only the square base. Normalize each transfer by the argument of its first nonzero phase Fourier coefficient. The normalized transfers agree, so by conditional independence each reads only the smaller base and phase. Conditional expectation gives a version. Substitution leaves a multiplier readable both on the smaller base with phase and on the larger base alone, hence on the smaller base. This works also for several independent phases, equality of two classes and additivity. Ergodicity of the conditional square is unnecessary.

## 5. Finite matrices, label components and return to the anchor

### 5.1. Choosing frames one row at a time

For irreducible matrix transport $`N(s,x,u)`$ of dimension $`d`$ consider transport on $`L^2(\Sigma,{\rm End}(\mathbb C^d))`$ by $`u\mapsto u/s`$ and conjugation by $`N`$. For a finite-rank equivariant subbundle over $`x`$ choose an orthonormal basis $`a_1,\dots,a_k`$. Pointwise $`\sum_j\|a_j(x,u)\|_{\rm HS}^2`$ is invariant and thus equals $`k`$. The pairwise Hilbert–Schmidt inner products form a bounded ordinary finite-rank family on the phase, since their expansion coefficients transform by the bundle matrix and its conjugate. By weak mixing of pure phases they read only $`x`$. Integration over $`u`$ shows that the pointwise Gram matrix is the identity. Thus $`k\le d^2`$. Sums of two such bundles still have finite rank, so a bundle of maximal rank contains them all.

The identity, adjoints of basis elements and pairwise products all belong to this maximal bundle since their fiber spans still have finite rank. Pointwise this gives a unital star algebra whose multiplication, adjoint and trace coefficients read only $`x`$. Fix a typical $`u_*`$ by Fubini as reference for almost every $`x`$. Corresponding bases over the same base point define a trace-preserving star isomorphism implemented by unitary conjugation. Indeed decompose by minimal central projections and choose matrix units. Trace determines the first diagonal projection's rank. Choose a basis there and transport by off-diagonal matrix units. The equations for the unitary are continuous in the matrix. Minimization on countably many closed balls in the compact group and nested selection give a measurable change of frame. Only finitely many unitary types occur and the type is invariant along root arrows, hence fixed. A further change of frame reading only $`x`$ gives

```math
             A=\bigoplus_{\ell}{\rm Mat}_{a_\ell}(\mathbb C)\otimes 1_{b_\ell}.
```

To select type and frame it suffices to test a basis of a fixed model for membership in the target subspace and compare dimensions, again finite closed conditions on a compact group. In this frame all compact sections read only $`x`$ and conjugation by $`N`$ on $`A`$ reads only $`s,x`$.

### 5.2. Excluding multiplicities

Fix one nonzero irreducible component tensor from §3 and normalize it to a unit field $`T`$. In the new frames write $`A_i`$ for the algebras. Set $`P_{-j}=\operatorname{Tr}_j|T\rangle\langle T|`$. Omitting phase $`j`$ leaves three independent Haar variables determining the omitted one, so $`P_{-j}`$ is an equivariant tensor for the three conjugation transports. Flatten any one leg against the other two as a Hilbert–Schmidt operator. Positive spectral thresholds for its product with its adjoint give finite-rank families on that leg, which therefore lies in the maximal bundle of §5.1. Applying this three times gives $`P_{-j}\in\bigotimes_{i\ne j} A_i`$ with coefficients reading only $`x`$.

Write $`A_i'`$ for the commutant of $`A_i`$. Take a unitary $`U`$ in it and $`j\ne i`$. Since $`U_iP_{-j}U_i^*=P_{-j}`$, the two matrices from the conjugate space of leg $`j`$ to the other legs have equal left Gram matrices. Singular value decomposition supplies a compensating unitary $`V_j`$ on leg $`j`$ with $`U_iV_jT=T`$. Likewise compensate a unitary $`W\in A_i'`$ on another leg $`j'\ne i,j`$. The commutator of the compensated actions acts only on $`i`$, giving $`[U,W]_i T=T`$. This is pointwise matrix algebra and requires no cocycle choice for the compensators. The reduced density on leg $`i`$ comes by further tracing any such $`P_{-j}`$. It is thus determined given $`x,u_i`$ and transported by conjugation by $`N_i`$. Its support is a nonzero invariant subbundle, hence full by irreducibility. Consequently $`[U,W]=1`$. One may first take countably many dense unitaries and extend by continuity. Since the unitaries of $`A_i'`$ commute, every multiplicity satisfies $`b_\ell=1`$.

Thus any previously selected row 1 irreducible block whose algebra has multiplicity cannot participate in a nonzero tensor. Only the multiplicity-free blocks need the lifts below.

### 5.3. Counting label components

Each $`N_i`$ now permutes full matrix blocks. These permutations and the projective unitaries between blocks read only $`s,x`$. On the increasing finite-relation tree of [§3.1](../book/03-systems.md), choose a unitary representative at each new edge and label. Use inverses on reverse edges and multiply along the unique path. This gives genuine unitary transport $`R_i^\circ(s,x,\ell_i)`$ by acyclicity and freeness of the base arrows. The residual factor

```math
                    N_i|_{\ell_i}=b_i(s,x,\ell_i,u_i)R_i^\circ(s,x,\ell_i)
```

is a circle cocycle. The frame and lift use just one row. For row 1 in $`N_1^*(pu)`$ use the frame of $`N_1^*`$ evaluated at $`pu`$ and the original label tree lift. Retain this transport on every occurrence of the same row block in different comparisons.

Give each row's labels uniform conditional law, obtaining $`B_i/X`$. This is ergodic since a nontrivial invariant label subset would give a proper invariant subbundle of the original irreducible matrix. Give the label product fiberwise uniform law. Invariant sets have constant fiber cardinality by root ergodicity. Taking invariant sets of minimal positive cardinality and repeating on their complements gives finitely many ergodic components, each uniform on its fibers. Each component projects to the **original component law** of a component of the label pair $`(0,1)`$. Indeed this projection is ergodic and its density relative to the pair product is a constant times the number of preimages of each pair. This density is invariant along arrows and hence constant on that component. Single-label marginals also persist.

Take the block vector of $`T`$ at each label tuple. The sum of its squared norms over the label product is 1, so it is nonzero on some label product component $`B`$. Its outer product transforms by conjugation by $`\otimes_i R_i^\circ`$. The entries form an ordinary finite-rank family on three independent phases and thus read only $`B`$. Its norm is a positive constant over $`B`$. Choose a unit vector reading only $`B`$ to frame the line. Then $`\prod_i b_i`$ on the zero-sum plane is cohomologous to a base cocycle. Section 4 gives additivity and equality of classes. Descending along $`B\to B_{01}`$, for a fixed initial row 1 irreducible block $`\alpha`$ we obtain

```math
              [b_0(u)]=[b_{1,\alpha}^*(pu)]
                   \quad\text{on the label-pair component }B_{01}.
```

The right side also satisfies additivity. Divide both independent variables by $`p`$ to see that $`[b_{1,\alpha}^*(u)]`$ itself satisfies additivity. The right side thus equals $`p[b_{1,\alpha}^*(u)]`$.

Row 1 has at most $`d_1`$ irreducible blocks. For each, the fixed label-pair transport has at most $`d_0d_1`$ components. Thus among the $`D`$ primes of (G), distinct $`p,l`$ give on the same $`\alpha`$ and the same label-pair component

```math
                         [b_0]=p[b_{1,\alpha}^*]=l[b_{1,\alpha}^*].
```

Torsion freeness implies $`[b_0]=0`$. Descend to the anchor's single-label base $`B_0`$, whose marginal is exactly the original uniform label law. Changing frame by the scalar transfer on each label makes the whole anchor matrix read only $`X`$. By the change of variables in §3 this also holds for the original anchor, contradicting §2.4. This proves the first implication of (A).

## 6. Second partial trace and tower limits

Assume $`J\subset M'`$. Use unmarked sampling as in §1. Given parameters, root and all phases, the $`(m'_i)`$ have product conditional law. Bounded finite-rank tests over $`M'`$ are dense in $`K(W/M')`$. Split constants off each basis list, then center and orthonormalize. If the target fails, some nonempty set $`S`$ of legs and centered lists give a nonzero moment

```math
              F=\mathbb E[\otimes_{i\in S} e_i\mid h,x,(m'_i)_i].
```

Indeed terms involving only old coefficients are already correct, and every centered term has target zero. Choose $`i\in S`$. Trace $`|F\rangle\langle F|`$ over the other legs and integrate the remaining phases given $`\eta_i`$. This gives a positive trace-class field on $`L^2(M'\mid v_i;\mathbb C^{d_i})`$ with trace the phase conditional mean of $`\|F\|^2`$, nonzero on a positive-measure set. The transport is $`(L_s w)(s m')=R_i(s,m')w(m')`$, so **retain the current matrix index**. Using the unmarked change of variables of §2.3 take a positive-threshold spectral projection over the original $`V`$ to obtain a nonzero finite-rank family. The map

```math
                         w\longmapsto w(m')^* e_i(y)
```

is linear on the conjugate space, isometric by orthonormality over $`M'`$ and intertwines the displayed transport. Its image is orthogonal to $`L^2(M'\mid V)`$. Yet this finite-rank image lies in $`K(W/V)\subset M'`$, a contradiction proving the second implication.

Starting at $`M\vee J`$ iterate $`K(W/M')`$, taking generated factors at limits. At a limit approximate finite lists by bounded conditional expectations and include each single-slot conditional absolute error as an extra $`X`$ test. Uniform bounds and endpoint absolute continuity force vanishing errors while the two-point and (5.1) lists remain unchanged. By Lemma 6 if $`W/M`$ is distal then $`W/(M\vee J)`$ remains distal, so a countable stage reaches $`W`$.

## 7. Scope of the lifting argument

For the systems $`V,M,W`$ of [Chapter 28](../book/28-system.md), once $`W/M`$ is distal and simultaneous fitting of $`M`$ is available, (A) applies. A factor containing $`D(W/X)`$ automatically contains $`K(W/X)`$. Retain the old pure system and cover. For a finite list use one $`W`$ and project from the same genuine table root. To recover the old target the extra pure basis must project to linearly independent directions on the new coordinates. To obtain any individual additional target its direction must lie outside the entire pure subspace. The first condition keeps the added pure phases independently Haar given the old system. The second keeps that direction Haar given the distal base and all pure phases. In complementary basis coordinates the phase plane decomposes into a product of two plane Haar laws. Thus each projection has the required target, without imposing joint conditional independence among all extra systems.

When enlarging $`U\subset U'`$ one must test every $`\xi\in U'\setminus U`$, allowing $`\xi`$ to have an old component. Testing only a preselected complement may miss correlation. For example the two coordinates of $`(Z,-Z)`$ may each be Haar while their sum always vanishes.

A useful special case is $`Y'=D'\vee\widehat{L_X}`$ after a change of frame. Put $`M_0=K(D'/X)\vee\widehat{L_X}`$. Suppose the phases are conditionally Haar over $`D'`$ with twists already reading only $`K(D'/X)`$. Then $`Y'/D'`$ is weakly mixing. Any finite-rank family over $`X`$ pulled to $`D'`$ remains finite rank and must therefore read only $`D'`$. Thus $`K(Y'/X)\subset K(D'/X)`$. If the original extension $`D'/X`$ is distal, $`Y'/M_0`$ is distal by adjoining $`M_0`$ at each stage of its generating tower. Consequently simultaneous fitting of $`M_0`$ gives fitting of $`Y'`$ directly by (A).

This supplement establishes ascent conditional on the earlier fitting steps. [Chapter 2](../book/02-density.md) handles the passage from four slots to arbitrary tail length and the integer certificates separately.

---

[Technical supplements](README.md) · [Chapter 31](../book/31-ascent.md)
