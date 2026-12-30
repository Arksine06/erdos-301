"""Exact finite checks of the signs, denominators and weights in §§22–23.

Use python -B kernel-audit-check.py. No external modules or data.
These identities alone say nothing about the limiting estimates.
"""

from fractions import Fraction as Q
from itertools import product
from math import gcd


def reference():
    count = 0
    signs = set()
    q = 101
    for P, D, W, rn, b in product((17, 29), range(1, 17), range(-9, 12), range(7), (1, 4, 7)):
        r = Q(rn, 7)
        rd = (P * (r + W) / D) % 1
        h = P * r - D * rd
        assert h.denominator == 1
        signs.add((h > 0) - (h < 0))
        wp = Q(P * W + h, D)
        assert wp.denominator == 1
        a = (b * W) % q
        assert (b * D * wp - (P * a + b * h)) % q == 0
        count += 1
    assert signs == {-1, 0, 1}
    return count


def column():
    count = 0
    for n, W, A, D in product(range(1, 32), range(-7, 8), range(-9, 10), range(1, 10)):
        if gcd(A, D) != 1:
            continue
        root = Q(3, 7)
        residue = W % n
        rn = (root + residue) / n
        rational = (Q(A, D) - residue) / n
        G = A - D * W
        g = gcd(n, G)
        M = D * n // g
        assert 0 <= rn < 1
        assert rational.denominator == M and gcd(G // g, M) == 1
        assert (rn - (root + Q(A, D)) / n + Q(G // g, M)) % 1 == 0
        count += 1
    return count


def pair():
    count = 0
    saw_trivial_modulus = False
    for m, D, W, h in product(range(1, 12), range(1, 10), range(-4, 3), range(-12, 13)):
        p, q = 13, 17
        G = h * p * q
        A = G + D * W
        if gcd(A, D) != 1:
            continue
        n = m * p * q
        gm, gn = gcd(m, G), gcd(n, G)
        M = D * m // gm
        assert M == D * n // gn
        saw_trivial_modulus |= M == 1
        assert (G // gn - (G // gm) * pow(p, -1, M) * pow(q, -1, M)) % M == 0
        count += 1
    assert saw_trivial_modulus
    return count


def weights():
    # λ at 2,3,5 is respectively 1/2, 4/3, 2. Split t by a rational test interval.
    count = 0
    for v in product(range(4), repeat=3):
        n, w, base, inv_M = 1, Q(1), Q(1), Q(1)
        for p, lam, j in zip((2, 3, 5), (Q(1, 2), Q(4, 3), Q(2)), v):
            n *= p ** j
            w *= lam ** j
            base *= (1 - lam / p) * (lam / p) ** j
            inv_M *= 1 - lam / p
        a, b = Q(2, 7), Q(5, 6)
        assert base * (b - a) == inv_M * w * (b / n - a / n)
        count += 1
    return count


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Assertions must be enabled")
    for test in (reference, column, pair, weights):
        print(test.__name__, test())
