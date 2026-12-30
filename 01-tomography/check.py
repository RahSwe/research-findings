"""Line sums, exposed perimeter and a horizontal crossing of a binary sample."""
from collections import Counter
directions=[(1,0),(0,1),(1,1),(-1,1),(1,2),(-1,2),(2,1),(-2,1)]
c=Counter({(0,0):1})
for (x,y),r in zip(directions,[3,1,1,1,1,1,2,2]):
    for (a,b),v in list(c.items()):
        c[a+r*x,b+r*y]-=v
assert max(map(abs,c.values()))==1
def shape(sign):
    cap={(x,2) for x in range(18) if x not in [7,10]}|{(9,1),(9,0),(10,0),(11,0),(11,1)}
    return cap|{(7+x,2+2*y) for (x,y),v in c.items() if v==sign}
def neigh(x,y):return [(x+1,y),(x-1,y),(x,y+1),(x,y-1)]
def perimeter(s):return sum(t not in s for xy in s for t in neigh(*xy))
def cross(s):
    v={p for p in s if p[0]==0}
    for _ in range(len(s)): v |= {q for p in v for q in neigh(*p) if q in s}
    return any(x==17 for x,y in v)
a,b=shape(1),shape(-1)
for x,y in directions:
    def view(s):return Counter(2*y*i-x*j for i,j in s)
    assert view(a)==view(b)
assert perimeter(a)==perimeter(b) and cross(a) and not cross(b)
print('Directions, using actual pixel coordinates:',[(x,2*y) for x,y in directions])
for s in (a,b):
    print(len(s),perimeter(s),cross(s))
    for j in range(25):print(''.join('#' if (i,j) in s else '.' for i in range(18)))
