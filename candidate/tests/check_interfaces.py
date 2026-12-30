"""Finite regression tests for the two integer interfaces. Not an asymptotic proof."""
from fractions import Fraction
from itertools import combinations, product
from math import gcd, prod, lcm

def val(n,p):
    assert n > 0
    e=0
    while n%p==0:
        n//=p
        e+=1
    return e

def tests():
    tested = false_pos = 0
    for p,r in [(2,1),(2,2),(3,1),(3,2),(5,1)]:
        for k in [3,4]:
            K=k+1
            for ns in product(range(1,9),repeat=k+1):
                es=[val(n,p) for n in ns]
                m=max(es)
                units=[n//p**e for n,e in zip(ns,es)]
                raw=prod(ns[1:])-sum(prod(ns)//n for n in ns[1:])
                y=[p**(m-e)*pow(u,-1,p**r) for e,u in zip(es,units)]
                normalized = y[0]-sum(y[1:])
                assert raw%p**(sum(es)-m)==0
                assert (raw//p**(sum(es)-m)-prod(units)*normalized)%p**r==0
                if raw % p**(K*m+r) == 0:
                    assert normalized % p**r == 0
                if raw % p**(m+r) == 0 and normalized % p**r:
                    false_pos+=1
                tested+=1
    assert false_pos>0
    print("label tuples",tested,"old modulus false positives",false_pos)

def crt():
    count=0
    for M,MM in [(6,72),(12,432),(60,3600),(32,256),(75,5625)]:
        assert MM%M==0
        hist={c:0 for c in range(M) if gcd(c,M)==1}
        for c in range(MM):
            if gcd(c,MM)==1:
                hist[c%M]+=1
        assert len(set(hist.values()))==1
        for a in range(1,17):
            assert all(a*c%M==a*(c%M)%M for c in range(MM))
            count+=1
    print("CRT unit-fiber tests",count)

def blocks():
    nmax=14
    d=lcm(*range(1,nmax+1))
    vals = list(range(1,nmax+1))
    edges=[]
    for a in vals:
        for k in range(2,nmax-a+1):
            for T in combinations(vals[a:],k):
                if d//a==sum(d//b for b in T):
                    edges.append(sum(1<<(n-1) for n in (a,)+T))
    good=[m for m in range(1<<nmax) if all(m&e!=e for e in edges)]
    count=0
    for primes in [(2,),(2,3),(2,3,5)]:
        D=prod(primes)
        ds=prod(Fraction(p-1,p) for p in primes)
        smooth=[a for a in vals if prod(p**val(a,p) for p in primes)==a]
        for N in vals:
            opt=max(m.bit_count() for m in good if m<1<<N)
            for L in vals:
                blocked=0
                prev=sset=0
                upper=Fraction(1)
                for a in smooth:
                    if a>L:
                        break
                    sset+=1<<(a-1)
                    g=max((m&sset).bit_count() for m in good)
                    if g==prev:
                        blocked+=sum(gcd(b,D)==1 for b in range(1,N//a+1))
                        upper-=ds/a
                    else:
                        assert g==prev+1
                    prev=g
                assert opt<=N-blocked<=upper*N+2**len(primes)*sset.bit_count()
                count+=1
    print("finite blocks",count,"edges",len(edges))

if __name__=="__main__":
    if not __debug__:
        raise RuntimeError("assertions required")
    tests()
    crt()
    blocks()
    print("integer interfaces passed")
