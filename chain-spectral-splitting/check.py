from collections import Counter
def moments(w):
 d={(i,i,0,0):1 for i in range(8)}
 for k in range(1,9):
  h=Counter()
  for (i,j,a,b),c in d.items():
   for l in range(max(j-2,0),min(j+3,8)):
    if l!=j or w[j]=='1':h[i,l,a+(l==j),b+(abs(l-j)==2)]+=c
  d=h
  yield Counter({(a,b):sum(d[i,i,a,b] for i in range(8)) for a in range(k+1) for b in range(k+1)})
for a,b in zip(moments('01001101'),moments('01101001')):print(a-b,b-a)
def composition(w):
 return Counter((j-i,w[i:j].count('1')) for i in range(len(w)) for j in range(i+1,len(w)+1))
x,y='01001101','01101001'
assert composition(x)==composition(y)
for k,(a,b) in enumerate(zip(moments(x),moments(y)),1):
 assert all(a[t,0]==b[t,0] for t in range(k+1))
 if k<6:assert a==b
 if k==6:assert a-b==Counter() and b-a==Counter({(2,4):6})
