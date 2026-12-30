# Integer arithmetic. x measures assistant layers. Costs in bytes.
def charge(x):
    return 9*(13312*28672+81788928+9*(26*112+624)+8+808192+x*2048*4096)
limit=4294967296
def largest(scale):
    low=1
    if scale*charge(low)>100*limit:return None
    high=low+1
    while scale*charge(high)<=100*limit:high*=2
    while high-low>1:
        mid=(low+high)//2
        if scale*charge(mid)<=100*limit:low=mid
        else:high=mid
    return low
assert largest(100)==1
print('x,charge,limit,slack')
for x in [1,1,2]:
    print(x,charge(x),limit,limit-charge(x),sep=',')
print('percent surcharge,largest admissible x')
for pct in [0,1,2,5,10,15,20,25]:
    print(pct,largest(100+pct),sep=',')
