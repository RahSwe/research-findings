from itertools import combinations
def signature(v):
 g=[y-x for x,y in zip(v,v[1:])]
 return (sorted(y-x for x,y in combinations(v,2)), sorted(g),sorted(min(abs(y-x) for y in v if x!=y) for x in v))
def spans(v):return [max(x-v[0],v[-1]-y) for x,y in zip(v,v[1:])]
def search(n):
 d={}
 for mask in range(1<<(n-1)):
  v=[0]+[k for k in range(1,n) if mask>>(k-1)&1]+[n]
  key=tuple(tuple(s) for s in signature(v))
  width=min(spans(v))
  if key in d and d[key][0]!=width:return d[key],(width,v)
  d[key]=width,v
for n in range(1,13):
 print(n,search(n))
a=[0,1,2,3,5,7,8,11,12]
b=[0,1,2,4,5,6,9,11,12]
assert signature(a)==signature(b) and (min(spans(a)),min(spans(b)))==(5,6)
assert all(search(n) is None for n in range(1,12))
print(signature(a),spans(a),spans(b))
