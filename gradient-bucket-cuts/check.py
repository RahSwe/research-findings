from itertools import combinations,permutations,product
def plans(kind):
    if kind=='two':return list(combinations(range(7),2))
    if kind=='three':return list(combinations(range(7),3))
    if kind=='cut':return list(combinations(range(1,7),2))
    if kind=='split':return [z for z in product(range(7),repeat=3) if sum(z)==6]
    if kind=='order':return list(permutations(range(4)))
    raise ValueError(kind)
def blocks(p,x):
    i,j=p
    return x[:i],x[i:j],x[j:]
def reduce(p,x):
    clock=done=0
    for b in blocks(p,x):
        clock+=sum(b)
        done=max(clock,done)+3+len(b)*2
    return done
from random import Random
import json
from pathlib import Path
from fractions import Fraction
def solve(f,kind,x,y):
    ps=plans(kind)
    raw=[(f(p,x),f(p,y)) for p in ps]
    a,b=map(min,zip(*raw))
    reg=[(i-a,j-b) for i,j in raw]
    m=min(map(max,reg))
    ids=[i for i,r in enumerate(reg) if max(r)==m]
    if len(ids)!=1 or not m:return
    i=ids[0];r,s=reg[i]
    if not min(r,s):return
    left=[j for j,(u,v) in enumerate(reg) if u<r and v>s]
    right=[j for j,(u,v) in enumerate(reg) if u>r and v<s]
    for j in left:
        u,v=reg[j]
        for k in right:
            w,z=reg[k]
            U=v-z; V=w-u
            C=U*u+V*v
            if C>=U*r+V*s:continue
            if any(U*l+V*h<C for l,h in reg):continue
            return dict(x=x,y=y,base=(a,b),ids=(i,j,k),m=m,reg=reg,raw=raw,weights=(U,V),value=C)
def cases(seed):
    rng=Random(seed)
    for _ in range(256):
        yield tuple(rng.randint(1,9) for _ in range(7)),tuple(rng.randint(1,9) for _ in range(7))
def trial(f,kind,seed):
    good=[]
    for h,(x,y) in enumerate(cases(seed)):
        r=solve(f,kind,x,y)
        if r:
            r['case']=h+1
            good.append(r)
    if not good:return 0,None
    def score(r):
        c=r['value'];u,v=r['weights'];m=r['m']
        i,j,k=r['ids']
        a,b=r['reg'][i]
        return (int(min(a,b)*(u+v)>c),Fraction(m*(u+v)-c,m*(u+v)),u*a+v*b-c)
    return len(good),max(good,key=score)

n,r=trial(reduce,'cut',501)
assert n==3 and r['case']==12
import csv
with open('menu.csv') as fp:
    rows=list(csv.reader(fp))[1:]
assert rows==[[str(p),*map(str,a+b)] for p,a,b in zip(plans('cut'),r['raw'],r['reg'])]
print('Screens with a supporting segment',n,'of 256')
print('Selected pair',r['case'],'state A',r['x'],'state B',r['y'])
print('Fixed, left and right plans',*[plans('cut')[i] for i in r['ids']])
print('Fixed worst regret',r['m'],'mixed worst expected regret',Fraction(r['value'],sum(r['weights'])))
