"""Small exact checks of the column formulas in rounding sections 4-7, not the limit."""
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations, product
from math import gcd, lcm, prod


@lru_cache(None)
def optimum(xs, full):
    # Branch on a forbidden edge, removing at least one vertex.
    q = lcm(*xs)
    for a in xs:
        rest = [b for b in xs if b > a]
        for k in range(2, len(rest)+1 if full else 3):
            for tail in combinations(rest,k):
                if sum(q//b for b in tail)==q//a:
                    return max(optimum(tuple(b for b in xs if b!=d), full) for d in (a,*tail))
    return len(xs)


def rough(n, primes):
    for p in primes:
        while n % p == 0:
            n //= p
    return n


def upper():
    primes = (2, 3, 5)
    ds = [n for n in range(1,17) if rough(n, primes)==1]
    gs = [optimum(tuple(ds[:j]), True) for j in range(len(ds)+1)]
    missing = [a for j,a in enumerate(ds) if gs[j+1] == gs[j]]
    d = prod(F(p-1,p) for p in primes)
    bound = 1-d*sum(F(1,a) for a in missing)
    assert F(1,2) < bound < 1
    for n in (*range(1,17), 20, 257, 3000):
        counts = [sum(rough(b, primes)==b for b in range(1,n//a+1)) for a in missing]
        by_cols = sum(j-gs[j] for b in range(1,n+1) if rough(b, primes)==b
                      for j in (sum(a*b<=n for a in ds),))
        assert sum(counts)==by_cols
        assert abs(n-by_cols-n*bound) <= 2**len(primes)*len(ds)
        if n<=16:
            assert optimum(tuple(range(1,n+1)), True) <= n-by_cols
    print("smooth upper", bound, "excluded increments", missing)


def lower(modulus, intervals, K):
    # V=4, Y=8, a<=15. These examples use the real bound or a common unit class.
    primes = (2,3,5,7)
    ds = [a for a in range(1,16) if rough(a, primes)==1]
    roots = [c for c in range(modulus) if gcd(c,modulus)==1]
    for lo, hi in intervals.values():
        assert 1 < lo <= hi < K
    for k in range(3,K):
        for residues in product(intervals, repeat=k+1):
            (l0,u0), *tails = [intervals[r] for r in residues]
            if sum(l for l,u in tails)>u0 or sum(u for l,u in tails)<l0:
                continue
            inv = [pow(r,-1,modulus) for r in residues]
            assert (sum(inv[1:])-inv[0]) % modulus

    def allowed(y, r):
        return r in intervals and intervals[r][0]<=y<=intervals[r][1]

    def value(x, c):
        return optimum(tuple(a for a in ds if allowed(1/(x*a), (c*a)%modulus)), False)

    cuts = {F(0),F(1)}
    for a in ds:
        for interval in intervals.values():
            cuts.update(1/(a*y) for y in interval)
    cuts = sorted(cuts)
    integral = sum((h-l)*value((h+l)/2,c) for c in roots for l,h in zip(cuts,cuts[1:]))
    predicted = prod(F(p-1,p) for p in primes) * integral/len(roots)
    assert 0<predicted<=1
    period = lcm(prod(primes),modulus)
    for n in (14, 17, 18, 27, 267, 1530, 37317):
        cols = {}
        for a in range(1,n+1):
            b = rough(a,primes)
            if a//b<=15 and allowed(F(n,a), a%modulus):
                cols.setdefault(b,[]).append(a)
        direct = sum(optimum(tuple(xs),False) for xs in cols.values())
        assert direct == sum(value(F(b,n),b%modulus)
                             for b in range(1,n+1) if gcd(b,period)==1)
        assert abs(direct-n*predicted)<=2*period*(2*len(cuts)-1)*15
        if modulus==8 and n==17:
            assert {6,10,15}<=set(cols[1]) and direct<sum(map(len,cols.values()))
    print("column density before deletion", modulus, predicted)


if __name__=="__main__":
    if not __debug__:
        raise ValueError("enable assertions")
    upper()
    lower(8, {r:(F(11,10),F(29,10)) for r in range(8) if r%4}, 4)
    lower(5, {1:(F(101,100),F(47,10))}, 5)
    print("rounding arithmetic passed")
