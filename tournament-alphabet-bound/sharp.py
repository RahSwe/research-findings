"""Sharp alphabet construction for rational skew margins via symplectic elimination."""
from fractions import Fraction as F
from math import comb, gcd
def lcm(*xs):
    a=1
    for x in xs: a=a*x//gcd(a,x)
    return a
from itertools import combinations
from check import score

def decompose(M):
    # Extract ab^T-ba^T from the first nonzero pivot until the remainder vanishes.
    n=len(M)
    M=[list(map(F,row)) for row in M]
    while True:
        pivot=next(((i,j) for i,j in combinations(range(n),2) if M[i][j]),None)
        if pivot is None:return
        i,j=pivot
        a=[row[j]/M[i][j] for row in M]
        b=M[i]
        yield a,b
        M=[[M[k][l]-a[k]*b[l]+b[k]*a[l] for l in range(n)] for k in range(n)]

def construct(M,r):
    n=len(M)
    d=2*(n//2)
    m=r+d
    assert n>=2 and r>=2 and all(M[i][j]==-M[j][i] for i in range(n) for j in range(n))
    basis=[[F((-1)**(x-i)*comb(r,x-i)) if i<=x<=i+r else F(0) for x in range(m)] for i in range(d)]
    def split():
        while basis:
            u=basis.pop(0)
            j=next(j for j,v in enumerate(basis) if score(u,v))
            c=score(u,basis[j])
            v=[x/c for x in basis.pop(j)]
            for j,w in enumerate(basis):
                a,b=score(w,v),score(u,w)
                basis[j]=[z-a*x-b*y for x,y,z in zip(u,v,w)]
            yield u,v
    P=[[F(0)]*m for _ in range(n)]
    pairs=split()
    for a,b in decompose(M):
        u,v=next(pairs)
        for i in range(n):
            P[i]=[z+a[i]*x+b[i]*y for x,y,z in zip(u,v,P[i])]
    L=lcm(*(x.denominator for row in P for x in row))
    h=1-min(int(x*L) for row in P for x in row)
    W=[[h+int(x*L) for x in row] for row in P]
    assert all(sum(x*j**k for j,x in enumerate(row))==h*sum(j**k for j in range(m)) for row in W for k in range(r))
    assert all(score(W[i],W[j])==L*L*M[i][j] for i in range(n) for j in range(n))
    return W,L,h

if __name__=='__main__':
    M=[[0 if i==j else 1 if (j-i)%5 in (1,2) else -1 for j in range(5)] for i in range(5)]
    W,L,h=construct(M,8)
    print('Uniform weight and score scale',h,L*L)
    for row in W: print(*row)
    for mask in range(64):
        A=[[0]*4 for _ in range(4)]
        for t,(i,j) in enumerate(combinations(range(4),2)):
            A[i][j]=1 if mask>>t&1 else -1
            A[j][i]=-A[i][j]
        construct(A,3)
    print('All 64 labeled four-option tournaments verified.')
