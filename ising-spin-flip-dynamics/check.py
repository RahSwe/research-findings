"""Count cut-size and transition histograms at zero and arbitrary field."""
from collections import Counter
A=[(0,4),(1,2),(1,3),(1,4),(2,5),(2,6),(5,6)]
B=[(0,1),(0,4),(1,2),(1,4),(2,3),(3,6),(4,5)]
def counts(edges):
    def cut(s):
        return sum(((s>>a)^(s>>b))&1 for a,b in edges)
    return (Counter((bin(s).count('1'),cut(s)) for s in range(128)),
            Counter(max(cut(s),cut(s^(1<<i))) for s in range(128) for i in range(7)))
(a,t),(b,u)=map(counts,[A,B])
assert a==b
assert [t[k]-u[k] for k in range(8)]==[0,-4,4,0,0,4,-4,0]
print('Joint histogram:',sorted(a.items()))
print('Metropolis numerators:', [t[k] for k in range(8)], [u[k] for k in range(8)])
