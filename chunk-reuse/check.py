# Integer arithmetic. x measures changed suffix tokens. Costs in tokens.
def charge(x):
    return 256*((x+255)//256)
limit=8192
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
assert largest(100)==8192
print('x,charge,limit,slack')
for x in [1,8192,8193]:
    print(x,charge(x),limit,limit-charge(x),sep=',')
print('percent surcharge,largest admissible x')
for pct in [0,1,2,5,10,15,20,25]:
    print(pct,largest(100+pct),sep=',')
