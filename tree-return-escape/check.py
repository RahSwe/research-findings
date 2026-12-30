from fractions import Fraction
edges=[(0,1),(1,2),(0,7),(0,11),(0,13),(2,3),(3,4),(3,5),(3,6),(7,8),(8,9),(9,10),(11,12)]
V=range(14)
G=[[j for j in V if (i,j) in edges or (j,i) in edges] for i in V]
def walk(root):
    p=[Fraction(int(i==root)) for i in V]
    returns=[]; leaves=[]
    for t in range(28):
        returns.append(p[root])
        leaves.append(sum(p[i] for i in V if len(G[i])==1))
        p=[sum(p[j]/len(G[j]) for j in G[i]) for i in V]
        assert sum(p)==1
    return returns,leaves[2]
a,b=walk(2),walk(7)
assert a[0]==b[0] and (a[1],b[1])==(Fraction(3,8),Fraction(1,8))
print('Return probabilities, times 0 through 13:',*[str(x) for x in a[0][:14]])
print('First leaf hit at time 2:',a[1],b[1])
