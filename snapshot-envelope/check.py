# Integer arithmetic. x measures prefix tokens. Costs in bytes.
def charge(x):
    return 8*(13312*x+81788928+9*(26*((x+255)//256)+624)+8+808192)
limit=4294967296
def largest(scale):
    low=2048
    if scale*charge(low)>100*limit:return None
    high=low+1
    while scale*charge(high)<=100*limit:high*=2
    while high-low>1:
        mid=(low+high)//2
        if scale*charge(mid)<=100*limit:low=mid
        else:high=mid
    return low
assert largest(100)==34122
print('x,charge,limit,slack')
for x in [2048,34122,34123]:
    print(x,charge(x),limit,limit-charge(x),sep=',')
print('percent surcharge,largest admissible x')
for pct in [0,1,2,5,10,15,20,25]:
    print(pct,largest(100+pct),sep=',')
