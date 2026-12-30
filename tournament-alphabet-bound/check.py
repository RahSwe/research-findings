"""Any labeled tournament, with identical moments through degree r-1."""
from math import comb
from itertools import combinations
def stencil(r):
    a=[(-1)**i*comb(r,i) for i in range(r+1)]
    return [0]+a,a+[0]
def score(a,b):
    return sum(u*v*((i>j)-(j>i)) for i,u in enumerate(a) for j,v in enumerate(b))
def build(n,r,wins):
    a,b=stencil(r)
    m=max(map(abs,a))+1
    dice=[[] for _ in range(n)]
    for i,j in combinations(range(n),2):
        if not wins(i,j): i,j=j,i
        for k,d in enumerate(dice):
            d.extend(m+x for x in (a if k==i else b if k==j else [0]*len(a)))
    return dice
if __name__=='__main__':
    r=8
    for s in range(2,31):assert score(*stencil(s))==comb(2*s,s)//(s+1)
    wins=lambda i,j: (j-i)%5 in (1,2)
    dice=build(5,r,wins)
    for k in range(r):
        assert all(sum(x*i**k for i,x in enumerate(d))==71*sum(i**k for i in range(100)) for d in dice)
    matrix=[[score(a,b) for b in dice] for a in dice]
    assert all(matrix[i][j]==(1430 if wins(i,j) else -1430) for i,j in combinations(range(5),2))
    print('Score matrix:',matrix)
    print('Mass of each die:',sum(dice[0]))
