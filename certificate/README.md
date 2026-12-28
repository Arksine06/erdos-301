# Exact certificate for the upper bound

Run both commands from the repository root with Python 3.12. They need only
the standard library. Leave assertions enabled.

```sh
python -B certificate/rational.py
python -B certificate/integer.py
```

The expected last line of each run is

```text
upper 163725636055858277276775043/252073095120000000000000000 < 649517/1000000
```

[rational.py](rational.py) uses prime valuations, geometric probabilities
and rational endpoints. [integer.py](integer.py) separately reconstructs
the cells by counting gcd classes over one full period. It uses integer
time ticks and clears denominators before adding prices. The implementations
share the certificate format and the mathematical specification. Neither
imports code from the other.

## What a successful run establishes

Both programs verify a nonnegative linear combination of the finite
inequalities in the paper. The analytic input includes the
[four-position case of the Davis project sampling lemma, §1](https://github.com/1337isnot1337/solved-conjectures/blob/43c68bf241d34a130975e3b04fb53048053a3d6a/results/erdos-301-density/transfer/sampling.md#1-sampling-lemma).
The programs do not establish that lemma, the limiting arguments or the
validity of using those inequalities for the original sets.

The project used [HiGHS](https://highs.dev/) 1.16.1 to search for row
prices. The rounded prices suffice for verification. Optimality of the
search plays no role. For prior use of rational prices and a correction
for excess column coefficients in this problem, see
[backlands420's divisor-block work](https://github.com/backlands420/erdos-301-three-summand-blocks/tree/1275b0a2379ee727a9cc3d6b4d83ad4567fcc256/).
The two checkers here were developed for this project with OpenAI Codex.

## Certificate data

[final5.json](final5.json) has 8,361,906 bytes, including its final CRLF.
Keep its bytes unchanged. Each checker verifies its SHA-256 digest
`c9965c87274a4858af23ac0524e27676d9fb9d98ff7c63500dfe18f1acdd3edc`.

```json
[[3,2,1,1,1],8,3,6,4,3,[2,3,4,5,7,9,12,18],2]
```

The eight entries of `config` specify the prime exponent caps, depth
$D$, resolution $r$, maximum $u$, maximum ratio $v/u$, exponent
assignment mode, ordered list of $q$ values, and substitution mode.
Mode 3 splits the positive exponents among three tails. Mode 2 in the
last field uses one selected tail and one representable tail.
The `weights` object maps zero-based row numbers to positive integer
numerators with common denominator `den` equal to $10^{14}$. An absent
row has price zero. There are 497,947 positive prices.

### Labels and intervals

Use primes $(2,3,5,7,11)$ in that order and truncate valuations at the
listed caps. Order the 96 exponent vectors lexicographically, with the
last coordinate changing fastest. Each label corresponds to the divisor
$\gcd(n,M)$ for $M=27720$. Denote its probability by $\rho_v$.

Enumerate coprime pairs $(u,v)$ lexicographically for $1\le u\le6$ and
$u<v\le4u$. Keep the 17 triples $J=(uv,u(u+v),v(u+v))$ whose three
entries divide $M$. Write the entries as $j_0,j_1,j_2$.

Start with the endpoints $1/3,1/2,1$. For every integer $i$ from $r$ to
$3r$ inclusive, multiply $i/(3r)$ by each of $j_k/j_2$ for all retained
triples and by $1/q,1/(q+2)$ for every listed $q$. Bring each result
below $1/3$ into $[1/3,1]$ by multiplying by 3 repeatedly. Add the
resulting endpoints and remove duplicates. Copy this partition at scales
$3^{-j}$ for $0\le j<D$. This gives 552 consecutive atoms of the form
$(a,b]$ above $\delta=3^{-8}$, sorted left to right.

For each atom $I$, write $b_{I,v}$ for the unrepresentable proportion,
$d_{I,v}$ for the proportion with a multi-term representation and
$m_I=\min_v b_{I,v}$. On unions of atoms, each variable denotes the
length-weighted average of its atom values. In particular $m(I)$ averages
the minima taken separately on each atom. For a union of labels, use
their normalized $\rho_v$ weights.

### Row order

The checks generate these groups in sequence, including zero-price rows.
All rows are written with a lower bound on the left-hand expression.

1. For each atom then each label, use $-d\ge0$ above $1/2$ and
   $-b-d\ge-1$ elsewhere. There are 4,128 and 48,864 rows respectively.
2. For every atom $I$ with left endpoint at least $3\delta$, then every
   label $v$, emit $b_{I,v}-m_I\ge0$ followed immediately by
   $d_{I/3,v}+b_{I,v}+2m_I\ge1$. Each family has 46,368 rows.
3. For each head label, assign each positive exponent in full to one
   of three tails, setting the other two exponents to zero. Sort each
   triple of tail labels, discard triples containing the head label,
   remove duplicates and sort the triples lexicographically. For each
   triple then each atom as in step 2, add the head $d$ on $I/3$ to the
   three tail $b$ terms on $I$ and require a sum at least 1. This gives
   337,617 rows.
4. For each $q$, then each interval $I$ described below, then each label
   $v$, use $d(I/(q+2),v)+b(I/q,v)+2m(I)\ge1$. There are 28,320 rows.
5. For each $J$, then each interval $I$, then each multiplier class,
   take the three images $(j_k/j_2)I$. Set $K=M/\operatorname{lcm}(J)$.
   Use $\gcd(g,K)=z$ in lexicographic exponent order on the divisors
   $z$ of $K$. Its image under $n=j_k g$ is $\gcd(n,j_kK)=j_kz$.
   Average over all matching labels. The base expression is
   $d_0+b_1+b_2$. Add $d_1$ when the smaller tail must be selected
   and $d_2$ when the larger tail must be selected. Require a sum at
   least 1 in either case. For $j_2\ne2j_1$ use only the first row.
   For $j_2=2j_1$ use both rows in order, except that when $I$ lies
   entirely above $1/2$ only the second row is stored. Omit all tail
   $d$ terms on atoms above $1/2$. This yields 11,002 first rows and
   2,016 second rows.

For steps 4 and 5, iterate $k=1,\ldots,D$, then
$i=r,\ldots,3r-1$, and take $I=(i,i+1]/(r3^k)$. Skip a row if its
head interval begins below $\delta$. This completes the 524,683 rows.

## Exact arithmetic

Let $Az\ge s$ be these rows and $w$ the certificate prices. For each
atom and label the costs of $b,d$ are both $|I|\rho_v$. The cost of $m$
is zero. Since every variable lies in $[0,1]$, the total cost is at least
$w^{\mathsf{T}}s-E$, where $E$ is the sum of the positive entries of
$w^{\mathsf{T}}A-c^{\mathsf{T}}$. Both programs check

$$
w^{\mathsf{T}}s=\frac{1752163443271}{5000000000000},
\qquad
E=\frac{36145778664279043}{252073095120000000000000000}.
$$

The paper gives a density contribution at most $2\delta/3$ on
$(0,\delta]$. Adding it to the bound for the gridded portion gives
$1-\delta/3-w^{\mathsf{T}}s+E$. Each checker asserts the exact fraction
and the strict comparison with $649517/1000000$.
