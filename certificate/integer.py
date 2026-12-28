"""Check the Erdos 301 upper bound by integer arithmetic.

Reconstruct labels by counting gcd classes modulo 27720. Represent time
by integer ticks and clear all denominators before accumulating prices.
"""
import hashlib
import json
from collections import Counter
from fractions import Fraction
from itertools import product
from math import gcd, lcm, prod
from pathlib import Path

if not __debug__:
    raise RuntimeError("Assertions required. Run without -O or -OO.")


def unique(pairs):
    d = dict(pairs)
    assert len(d) == len(pairs)
    return d


def quotient(a, b):
    n, rem = divmod(a, b)
    assert rem == 0 and b > 0
    return n


def replay(path):
    data = path.read_bytes()
    digest = hashlib.sha256(data).hexdigest()
    assert digest == "c9965c87274a4858af23ac0524e27676d9fb9d98ff7c63500dfe18f1acdd3edc"
    print(path.name, digest)
    obj = json.loads(data, object_pairs_hook=unique)
    assert set(obj) == {"config", "den", "weights"}
    caps, D, r, U, V, mode, qs, closure = obj["config"]
    assert (caps, D, r, U, V) == ([3, 2, 1, 1, 1], 8, 3, 6, 4)
    assert qs == [2, 3, 4, 5, 7, 9, 12, 18]
    assert mode == 3 and closure == 2
    den = obj["den"]
    assert den == 100_000_000_000_000
    assert all(type(z) is int and z > 0 for z in (D, r, U, V, den, *caps, *qs))
    raw = obj["weights"]
    assert all(str(int(k)) == k and int(k) >= 0 and type(z) is int and z > 0
               for k, z in raw.items())
    prices = {int(k): z for k, z in raw.items()}
    assert len(prices) == 497_947
    print(obj["config"], "nonzero", len(prices))
    primes = (2, 3, 5, 7, 11, 13, 17, 19)[:len(caps)]
    assert 0 < len(caps) == len(primes)
    M = prod(p**e for p, e in zip(primes, caps))

    # Every label is the actual gcd(n,M). Lexicographic exponent order is
    # maintained by appending one prime at a time; no p-adic density formulas.
    divisors = [1]
    for p, end in zip(primes, caps):
        divisors = [x * p**j for x in divisors for j in range(end + 1)]
    assert M == 27_720 and len(divisors) == 96
    freq = Counter(gcd(n, M) for n in range(M))
    assert set(freq) == set(divisors) and sum(freq.values()) == M
    order = {a: i for i, a in enumerate(divisors)}
    Jset = []
    for u in range(1, U + 1):
        for v in range(u + 1, V*u + 1):
            J = u*v, u*(u+v), v*(u+v)
            if gcd(u, v) == 1 and M % lcm(*J) == 0:
                a, b, c = J
                assert a < b < c and b*c == a*(b+c)
                Jset.append(J)

    # Time is in ticks of 1/L. Insert all endpoints directly by scaling
    # each interval through powers of 3 in both directions.
    L = 3**D * r * lcm(2, *qs, *(q+2 for q in qs), *(j[2] for j in Jset))
    low = quotient(L, 3**D)
    points = set()

    def insert(t):
        assert 0 < t <= L
        while t <= L//3:
            t *= 3
        while t >= low:
            points.add(t)
            if t < 3*low:
                break
            t = quotient(t, 3)

    insert(L)
    insert(L//2)
    for i in range(r, 3*r+1):
        t = i*quotient(L, 3*r)
        for J in Jset:
            for j in J:
                insert(quotient(t*j, J[-1]))
        for q in qs:
            insert(quotient(t, q))
            insert(quotient(t, q+2))
    grid = sorted(points)
    assert grid[0] == low and grid[-1] == L
    pos = {t: k for k, t in enumerate(grid)}
    widths = dict(zip(grid, (b-a for a, b in zip(grid, grid[1:]))))
    upper = [t for t in widths if t >= 3*low]
    for t in upper:
        assert widths[quotient(t, 3)] * 3 == widths[t]
    assert len(widths) == 552 and len(Jset) == 17
    assert L//2 in widths and len(upper) == 483
    print("valuation modulus", M, "intervals", len(widths), "templates", len(Jset))

    # Dictionary keys: (b/d/minimum, left time tick, gcd label or 0).
    # Start at -cost. The positive part at the end is the rounding penalty.
    unit = 3*L*M*prod(p-1 for p in primes)
    scale = unit * den
    residual = Counter()
    price_unit = quotient(scale, L*M)
    for t, length in widths.items():
        for a, count in freq.items():
            residual["b", t, a] = residual["d", t, a] = -price_unit*length*count
    families = Counter()
    row = rhs = 0

    def add(family, constant=1):
        nonlocal row, rhs
        value = prices.pop(row, 0)*unit
        row += 1
        rhs += value*constant
        families[family] += 1
        return value

    for t in widths:
        for a in divisors:
            if 2*t >= L:
                residual["d", t, a] -= add("d=0", 0)
            else:
                w = add("b+d<=1", -1)
                residual["d", t, a] -= w
                residual["b", t, a] -= w

    # Verify the unit conditions using the coefficients after clearing
    # their denominators. This covers all choices of the minimizer.
    def admissible(labels):
        c = [lcm(*labels)//x for x in labels]
        assert gcd(*c) == 1
        for p in primes:
            count = sum(x % p != 0 for x in c)
            assert count >= 2 and (p > 2 or count % 2 == 0)

    for a, b in product(divisors, repeat=2):
        admissible((a, a, b, b))
    for t in upper:
        for a in divisors:
            w = add("min", 0)
            residual["b", t, a] += w
            residual["m", t, 0] -= w
            w = add("third")
            residual["d", t//3, a] += w
            residual["b", t, a] += w
            residual["m", t, 0] += 2*w

    # Enumerate pairwise coprime three-factor decompositions by division.
    for a in divisors:
        for b in divisors:
            if b == a or a % b:
                continue
            for c in divisors[order[b]:]:
                if a % (b*c):
                    continue
                e = a//(b*c)
                if order[e] < order[c] or e == a:
                    continue
                if gcd(b,c)*gcd(c,e)*gcd(e,b) != 1:
                    continue
                admissible((a,b,c,e))
                for t in upper:
                    w = add("split")
                    residual["d", t//3, a] += w
                    for tail in (b,c,e):
                        residual["b", t, tail] += w

    def intervals(first, last):
        for depth in range(1, D+1):
            length = quotient(L, r*3**depth)
            for i in range(r, 3*r):
                if i*length*first >= low*last:
                    yield i, length

    def avg(i, length, indicators=None):
        start, end = i*length, (i+1)*length
        ticks = grid[pos[start]:pos[end]]
        assert ticks and sum(widths[t] for t in ticks) == length
        if indicators is None:
            return [(t, quotient(unit*widths[t], length)) for t in ticks]
        total = length * sum(freq[a] for a in indicators)
        coeff = [(t, a, quotient(unit*widths[t]*freq[a], total))
                 for t in ticks for a in indicators]
        assert sum(x for _, _, x in coeff) == unit
        return coeff

    for q in qs:
        for i, length in intervals(1, q+2):
            assert i*length >= 3*low
            cols = [avg(i, quotient(length, d)) for d in (q+2, q, 1)]
            for a in divisors:
                w = add("q")//unit
                for col, var, label, k in zip(cols, "dbm", (a,a,0), (1,1,2)):
                    for t, coeff in col:
                        residual[var, t, label] += k*w*coeff

    for J in Jset:
        # A multiplier class gcd(g,K)=z maps EXACTLY to
        # gcd(n,jK)=jz. Count accepted g in one full period.
        K = M//lcm(*J)
        groups = []
        for z in divisors:
            if K % z:
                continue
            accepted = sum(gcd(g,K) == z for g in range(K))
            group = []
            for j in J:
                labels = [a for a in divisors if gcd(a,j*K) == j*z]
                assert j*K*sum(freq[a] for a in labels) == M*accepted
                group.append(labels)
            groups.append(group)
        for i, length in intervals(J[0], J[2]):
            sizes = [quotient(length*j, J[2]) for j in J]
            for group in groups:
                cols = [avg(i, z, labels) for z, labels in zip(sizes, group)]
                # 1 means the smaller tail must be selected. When the
                # larger one can never have d>0 and the ratio is 2,
                # the second condition alone is stored in the price list.
                options = [1]
                if J[2] == 2*J[1]:
                    options = [1,2] if 2*i*length < L else [2]
                for chosen in options:
                    w = add("selected"+str(chosen))//unit
                    for k, col in enumerate(cols):
                        for t, a, coeff in col:
                            residual["d" if k == 0 else "b", t, a] += w*coeff
                            if k == chosen and 2*t < L:
                                residual["d", t, a] += w*coeff
    assert not prices and row == 524_683
    assert families == {
        "b+d<=1": 48_864, "d=0": 4_128, "min": 46_368, "third": 46_368,
        "split": 337_617, "q": 28_320, "selected1": 11_002, "selected2": 2_016,
    }
    correction = sum(x for x in residual.values() if x > 0)
    bound = Fraction(scale-quotient(low*scale,3*L)-rhs+correction,scale)
    assert Fraction(rhs, scale) == Fraction(1752163443271, 5000000000000)
    assert Fraction(correction, scale) == Fraction(
        36145778664279043, 252073095120000000000000000
    )
    assert bound == Fraction(163725636055858277276775043, 252073095120000000000000000)
    assert 1_000_000 * bound.numerator < 649_517 * bound.denominator
    print("rows", row, dict(families))
    print("rhs", Fraction(rhs, scale), "correction", Fraction(correction, scale))
    print("upper", bound, "< 649517/1000000")
    return bound


if __name__ == "__main__":
    replay(Path(__file__).with_name("final5.json"))
