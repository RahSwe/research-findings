"""Exact site reliability, stratified by survivors in the four rows."""
from collections import Counter
def neighbors(rook):
    steps={(0,1),(1,0),(0,3),(3,0),(1,1),(3,3)}
    def edge(i,j):
        if rook:return i!=j and (i//4==j//4 or i%4==j%4)
        return ((i//4-j//4)%4,(i-j)%4) in steps
    return [sum(1<<j for j in range(16) if edge(i,j)) for i in range(16)]
def connected(s,v):
    f=s&-s;t=0
    while f:
        a=f&-f
        t|=a
        f=(f|v[a.bit_length()-1])&s&~t
    return s==t
def tally(v):
    assert all(bin(a&b).count('1')==(6 if i==j else 2) for i,a in enumerate(v) for j,b in enumerate(v))
    return Counter(tuple(sorted(bin((s>>(4*i))&15).count('1') for i in range(4)))
                   for s in range(1,65536) if connected(s,v))
def by_size(d):return [sum(c for p,c in d.items() if sum(p)==k) for k in range(1,17)]
a,b=[tally(neighbors(r)) for r in [True,False]]
print('rook',by_size(a))
print('Shrikhande',by_size(b))
print('Two pairs:',a[0,0,2,2],b[0,0,2,2])
print('Spread:',a[1,1,1,1],b[1,1,1,1])
assert [y-x for x,y in zip(by_size(a),by_size(b))]==[0,0,0,48,192,304,96,12]+[0]*8
assert (a[0,0,2,2],b[0,0,2,2])==(180,96)
assert (a[1,1,1,1],b[1,1,1,1])==(4,104)
