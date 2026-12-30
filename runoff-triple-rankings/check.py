from itertools import combinations
from collections import Counter
def trade(s):
 return [a+s+b for a,b in [('D','CE'),('CE','D')]]+[a+s[::-1]+b for a,b in [('E','CD'),('CD','E')]]
def profile(s):
 return trade(s)+['DABCE']+['ABCDE']*3+['BACDE']*4+['CABDE']*4+['EABCD']*7
a,b=map(profile,['AB','BA'])
for i in 'ABCDE':assert Counter(p.index(i) for p in a)==Counter(p.index(i) for p in b)
for t in combinations('ABCDE',3):
 def sub(p):return Counter(''.join(i for i in v if i in t) for v in p)
 assert sub(a)==sub(b)
for p in (a,b):
 s=set('ABCDE')
 while len(s)>1:
  c=Counter(next(i for i in v if i in s) for v in p);print(c);s.remove(min(s,key=c.get))
def winner(p):
    assert all(sorted(v)==list('ABCDE') for v in p)
    s=set('ABCDE')
    while len(s)>1:
        c={i:sum(next(x for x in v if x in s)==i for v in p) for i in s}
        assert len(set(c.values()))==len(s)
        s.remove(min(s,key=c.get))
    return s.pop()
assert (winner(a),winner(b))==('A','B')
# General construction, with each ballot stored once with its multiplicity.
def family(k,side):
    core=list(range(4,k+2))
    t=2**(k-1)
    gap=t+1
    L=2*(k+1)*gap
    votes=Counter()
    for mask in range(2**len(core)):
        pre=[c for j,c in enumerate(core) if mask>>j&1]
        post=[c for c in core if c not in pre]
        for z in [2,3]:
            pair=[0,1] if (len(pre)+z+side)%2==0 else [1,0]
            votes[tuple(pre+[z]+pair+post+[5-z])]+=1
    names=list(range(k+2))
    def fill(a,n):
        votes[tuple(a+[x for x in names if x not in a])]+=n
    fill([2,0,1],L//2)
    fill([2,1,0],L//2-1)
    fill([0,1],2*L)
    fill([1,0],2*L+1)
    for j,c in enumerate([3]+core,1):
        fill([c,0,1],3*L+j*gap-sum(n for v,n in votes.items() if v[0]==c))
    return votes
def marginals(p,k):
    ranks=Counter(); restricted=Counter()
    for v,n in p.items():
        for i,c in enumerate(v):ranks[i,c]+=n
        for s in combinations(range(k+2),k):
            restricted[s,tuple(c for c in v if c in s)]+=n
    return ranks,restricted
def result(p):
    s=set(next(iter(p)))
    while len(s)>1:
        counts=Counter()
        for v,n in p.items():counts[next(x for x in v if x in s)]+=n
        assert len(set(counts.values()))==len(s)
        s.remove(min(s,key=counts.get))
    return s.pop()
for k in range(2,10):
    x,y=family(k,0),family(k,1)
    assert marginals(x,k)==marginals(y,k)
    assert (result(x),result(y))==(0,1)
print('General trade passed for subset sizes 2 through 9.')
