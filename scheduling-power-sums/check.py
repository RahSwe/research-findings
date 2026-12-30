from itertools import product
A=[1,2,6,11,19,24,28,41]
B=[1,3,4,14,16,26,27,41]
def stats(x):
    return min(x),max(x),[sum(j**k for j in x) for k in range(6)]
def optimum(x):
    return min(max(t,sum(x)-t) for bits in product([0,1],repeat=len(x))
               for t in [sum(j*b for j,b in zip(x,bits))])
assert stats(A)==stats(B) and (optimum(A),optimum(B))==(66,67)
print(stats(A),optimum(A),optimum(B))
# Check the general anchor construction with a subset-sum bitset.
def perfect(x):
    bits=1
    for j in x:
        bits |= bits<<j
    return sum(x)%2==0 and bool((bits>>(sum(x)//2))&1)
for k in range(1,9):
    u,v=([2*(j+1) for j in range(2**(k+1)) if bin(j).count('1')%2==r] for r in (0,1))
    h=sum(u)+2
    tail=[1,h,h+sum(u)+1-4]
    assert perfect(u+tail) and not perfect(v+tail)
    assert all(sum(j**i for j in u)==sum(j**i for j in v) for i in range(k+1))
print('Anchor family passed for degrees 1 through 8.')
