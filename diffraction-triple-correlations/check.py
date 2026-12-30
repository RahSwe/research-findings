"""Recompute all labeled triple correlations and local window counts."""
from collections import Counter
from itertools import product
def layer(t):
    return {i for i in range(72) if (i%2==0 and i//2%4 in (0,1))
            or (i%2==1 and (i//2+t)%18 in (0,1,7,8))}
def corr(x,*ds):
    return sum(all((a+d)%72 in x for d in ds) for a in x)
def windows(x,k):
    return Counter(''.join('1' if (j+i)%72 in x else '0' for i in range(k)) for j in range(72))
x,y=layer(0),layer(1)
assert all(corr(x,i,j)==corr(y,i,j) for i,j in product(range(72),repeat=2))
assert all({(j+e*i)%72 for i in x}!=y for j in range(72) for e in [1,-1])
assert all(len({frozenset((i+j)%72 for i in z) for j in range(72)})==72 for z in [x,y])
assert windows(x,12)==windows(y,12)
assert windows(x,13)!=windows(y,13)
print('X,Y',sorted(x),sorted(y))
print('13-site word excesses',windows(x,13)-windows(y,13),windows(y,13)-windows(x,13))
print('Four-point counts at offsets 0,1,3,12:',corr(x,1,3,12),corr(y,1,3,12))
assert (corr(x,1,3,12),corr(y,1,3,12))==(1,0)
for m in range(7,40,2):
    n=8*m
    D=2*(m-3)
    def create(t):
        return {i for i in range(n) if (i%2==0 and i//2%4 in (0,1))
                or (i%2==1 and (i//2+t)%(2*m) in (0,1,m-2,m-1))}
    def words(z,k):
        return Counter(tuple((j+i)%n in z for i in range(k)) for j in range(n))
    def probe(z):
        return sum(all((a+t)%n in z for t in (1,3,D)) for a in z)
    u,v=create(0),create(1)
    assert words(u,D)==words(v,D) and probe(u)-probe(v)==1
print('Family window and four-point tests passed for odd m from 7 to 39.')
