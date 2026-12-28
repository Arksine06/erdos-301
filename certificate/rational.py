"""Verify the Erdos 301 upper bound with rational interval and cell masses.

All calculations use fractions.Fraction or integers. The certificate contains
row prices only. Reconstruct all inequalities and their column coefficients.
"""
import hashlib
import json
from collections import Counter
from fractions import Fraction as F
from itertools import product
from math import gcd, prod
from pathlib import Path

if not __debug__:
    raise RuntimeError("Assertions required. Run without -O or -OO.")


def unique(pairs):
    obj = dict(pairs)
    assert len(obj) == len(pairs)
    return obj


def read_certificate():
    data = Path(__file__).with_name("final5.json").read_bytes()
    digest = hashlib.sha256(data).hexdigest()
    assert digest == "c9965c87274a4858af23ac0524e27676d9fb9d98ff7c63500dfe18f1acdd3edc"
    print("final5.json", digest)
    obj = json.loads(data, object_pairs_hook=unique)
    assert set(obj) == {"config", "den", "weights"}
    assert obj["config"] == [[3, 2, 1, 1, 1], 8, 3, 6, 4, 3, [2, 3, 4, 5, 7, 9, 12, 18], 2]
    den = obj["den"]
    assert type(den) is int and den == 10**14
    weights = {}
    for key, value in obj["weights"].items():
        assert key == str(int(key)) and int(key) >= 0
        assert type(value) is int and value > 0
        weights[int(key)] = F(value, den)
    assert len(weights) == 497_947
    print(obj["config"], "nonzero", len(weights))
    return obj["config"], weights


def ordp(n, p):
    e = 0
    while n % p == 0:
        n //= p
        e += 1
    return e


def labels(caps):
    return list(product(*(range(e + 1) for e in caps)))


def system(config):
    caps, depth, res, umax, span, mode, qs, closure = config
    assert mode == 3 and closure == 2
    primes = (2, 3, 5, 7, 11)

    def lift(v):
        return prod(p**e for p, e in zip(primes, v))

    def mass(v):
        return prod(F(1, p**e) * (1 if e == cap else F(p-1, p))
                    for p, e, cap in zip(primes, v, caps))

    cells = labels(caps)
    rho = [mass(v) for v in cells]
    assert lift(caps) == 27_720 and len(cells) == 96 and sum(rho) == 1

    # Fold all required endpoints into a single layer, then copy that layer.
    endpoints = {F(1), F(1, 2), F(1, 3)}

    def insert(factor):
        for i in range(res, 3*res + 1):
            x = factor * F(i, 3*res)
            while x < F(1, 3):
                x *= 3
            endpoints.add(x)

    # A chosen cell of g gives, under n = j*g, a union of cells of n.
    # An exponent at its reduced cap allows every remaining exponent.
    def project(a, reduced, shifts):
        group = []
        for i, v in enumerate(cells):
            if all((e == f+w if f < cap else e >= f+w)
                   for f, cap, w, e in zip(a, reduced, shifts, v)):
                group.append(i)
        volume = sum(rho[i] for i in group)
        assert volume > 0
        return [(i, rho[i] / volume) for i in group], volume

    templates = []
    for u in range(1, umax + 1):
        for v in range(u + 1, span*u + 1):
            if gcd(u, v) != 1:
                continue
            J = (u*v, u*(u+v), v*(u+v))
            powers = [tuple(ordp(j, p) for p in primes) for j in J]
            if any(lift(w) != j for w, j in zip(powers, J)):
                continue
            reduced = [cap-max(es) for cap, es in zip(caps, zip(*powers))]
            if min(reduced) < 0:
                continue
            assert J[0] < J[1] < J[2] and F(1, J[0]) == F(1, J[1]) + F(1, J[2])
            events = []
            for a in labels(reduced):
                images = [project(a, reduced, w) for w in powers]
                assert len({j*volume for j, (_, volume) in zip(J, images)}) == 1
                events.append([group for group, _ in images])
            for j in J:
                insert(F(j, J[2]))
            templates.append((J, events))
    for q in qs:
        insert(F(1, q))
        insert(F(1, q+2))

    layer = sorted(endpoints)[:-1]
    grid = [x / 3**j for j in reversed(range(depth)) for x in layer] + [F(1)]
    pos = {x: i for i, x in enumerate(grid)}
    widths = [y-x for x, y in zip(grid, grid[1:])]
    delta = grid[0]
    assert len(layer) == 69 and len(widths) == 552 and len(templates) == 17
    assert min(widths) > 0 and delta == F(1, 6561) and F(1, 2) in pos
    print("valuation modulus", lift(caps), "intervals", len(widths), "templates", len(templates))
    upper = range(len(layer), len(widths))
    for t in upper:
        assert grid[t] == 3*grid[t-len(layer)] and widths[t] == 3*widths[t-len(layer)]

    # Columns for b and d carry equal costs. The cell minimum m is free.
    indices = range(len(cells))
    cost = {(var, t, i): width*rho[i] for var in ("b", "d")
            for t, width in enumerate(widths) for i in indices}
    for t in range(len(widths)):
        cost["m", t] = F(0)
    assert sum(cost.values()) == 2*(1-delta)

    def averages(factors):
        # Return the interval and label weights separately. Each marginal
        # uses its entire image interval, including all intervening atoms.
        for k in range(1, depth + 1):
            for a in range(res, 3*res):
                width = F(1, res*3**k)
                if a*width*min(factors) < delta:
                    continue
                blocks = []
                for z in factors:
                    size = width*z
                    start, stop = pos[a*size], pos[(a+1)*size]
                    block = [(t, widths[t]/size) for t in range(start, stop)]
                    assert sum(x for _, x in block) == 1
                    blocks.append(block)
                yield blocks

    def admissible(pattern):
        for p, exponents in zip(primes, zip(*(cells[i] for i in pattern))):
            count = exponents.count(max(exponents))
            assert count >= 2 and (p != 2 or count % 2 == 0)
        return True

    def rows():
        # Each row is (family, right-hand side, list of (column, coefficient)).
        for t in range(len(widths)):
            for i in indices:
                if grid[t] >= F(1, 2):
                    yield "d=0", 0, [(("d", t, i), -1)]
                else:
                    yield "b+d<=1", -1, [(("d", t, i), -1), (("b", t, i), -1)]

        assert all(admissible((i, i, j, j)) for i in indices for j in indices)
        for t in upper:
            for i in indices:
                yield "min", 0, [(("b", t, i), 1), (("m", t), -1)]
                yield "third", 1, [(("d", t-len(layer), i), 1),
                                   (("b", t, i), 1), (("m", t), 2)]

        # Place each nonzero prime exponent on exactly one of three tails.
        number = {v: i for i, v in enumerate(cells)}
        for i, v in enumerate(cells):
            support = [k for k, e in enumerate(v) if e]
            patterns = set()
            for choices in product(range(3), repeat=len(support)):
                tails = [[0]*len(v) for _ in range(3)]
                for k, j in zip(support, choices):
                    tails[j][k] = v[k]
                pat = tuple(sorted(number[tuple(w)] for w in tails))
                if i not in pat:
                    patterns.add(pat)
            for pat in sorted(patterns):
                assert admissible((i, *pat))
                for t in upper:
                    yield "split", 1, [(("d", t-len(layer), i), 1)] + [
                        (("b", t, j), 1) for j in pat]

        for q in qs:
            for last, first, head in averages((F(1), F(1, q), F(1, q+2))):
                assert all(t in upper for t, _ in last)
                for i in indices:
                    yield "q", 1, ([(("m", t), 2*x) for t, x in last]
                                   + [(("b", t, i), x) for t, x in first]
                                   + [(("d", t, i), x) for t, x in head])

        for J, events in templates:
            for blocks in averages([F(j, J[2]) for j in J]):
                for ev in events:
                    terms = [[(t, i, a*b) for t, a in block for i, b in group]
                             for block, group in zip(blocks, ev)]
                    assert all(sum(x for _, _, x in col) == 1 for col in terms)
                    row = [(("d" if j == 0 else "b", t, i), x)
                           for j, col in enumerate(terms) for t, i, x in col]
                    # Require one selected tail and one representable tail.
                    # In the ratio-two case either tail may play the first role.
                    small, large = [[(("d", t, i), x) for t, i, x in col if grid[t] < F(1, 2)]
                                    for col in terms[1:]]
                    if 2*J[1] != J[2] or large:
                        yield "selected1", 1, row + small
                    if 2*J[1] == J[2]:
                        yield "selected2", 1, row + large

    return cost, rows(), delta


def check():
    config, weights = read_certificate()
    cost, rows, delta = system(config)
    rhs = F(0)
    counts = Counter()
    for i, (family, s, terms) in enumerate(rows):
        counts[family] += 1
        if i in weights:
            price = weights.pop(i)
            rhs += price*s
            for col, coeff in terms:
                cost[col] -= price*coeff
    assert not weights and counts.total() == 524_683
    assert counts == {
        "b+d<=1": 48_864, "d=0": 4_128, "min": 46_368, "third": 46_368,
        "split": 337_617, "q": 28_320, "selected1": 11_002, "selected2": 2_016,
    }
    correction = sum(-c for c in cost.values() if c < 0)
    upper = 1-delta/3-rhs+correction
    assert rhs == F(1752163443271, 5000000000000)
    assert correction == F(36145778664279043, 252073095120000000000000000)
    assert upper == F(163725636055858277276775043, 252073095120000000000000000)
    assert upper < F(649517, 1000000)
    print("rows", counts.total(), dict(counts))
    print("rhs", rhs, "correction", correction)
    print("upper", upper, "< 649517/1000000")
    return upper


if __name__ == "__main__":
    check()
