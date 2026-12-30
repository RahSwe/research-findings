from itertools import product
def moment(g,*ns):
    total=0
    for steps in product(range(2*g), repeat=len(ns)):
        x=list(range(1,g+1))
        for j,n in zip(steps,ns):
            x[j//2]+=(-1)**(j%2)*n
        a=list(map(abs,x))
        if sorted(a)==list(range(1,g+1)):
            total+=(-1)**(sum(t<0 for t in x)+sum(v>w for i,v in enumerate(a) for w in a[i+1:]))
    return total
for g in range(1,6):
    n=2*g+3
    c=[moment(g,n,n+1,n+h,n+h+1)-1 for h in range(2*g+2)]
    print(g,c,sum(-2*i*v for i,v in enumerate(c)),sum(-i*i*v for i,v in enumerate(c)))
