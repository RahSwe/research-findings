"""Offline Glimmer target-only sizing. No model access or runtime changes."""
import argparse

def slot_kib(context):
    return 13*context + 39*4096

def peak_kib(n,context):
    return (2*n-1)*slot_kib(context)

def snapshot_bytes(tokens,assistant_layers=0):
    window=min(tokens,2048)
    chunks=2*(13*((tokens+255)//256)+39*((window+255)//256))
    return (1024*(13*tokens+39*window)+9*chunks+8+202048*4
            +assistant_layers*4096*window)

def frontier(budget,n):
    return min(1048576,max(0,(budget//(2*n-1)-39*4096)//13))

def check():
    assert peak_kib(4,32768)==4004*1024
    assert frontier(4004*1024,5)==22755
    assert frontier(4096*1024,4)==33803
    assert peak_kib(5,20480)==3744*1024
    for b in (1,512,1024,2048,4004,4096,8192,32768):
        for n in range(1,9):
            c=frontier(b*1024,n)
            assert not c or peak_kib(n,c)<=b*1024
            assert c==1048576 or peak_kib(n,c+1)>b*1024
    assert 8*snapshot_bytes(34122)<=2**32<8*snapshot_bytes(34123)
    assert 9*snapshot_bytes(28672,1)<=2**32<9*snapshot_bytes(28672,2)

if __name__=='__main__':
    check()
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--context',type=int,default=32768)
    p.add_argument('--kv-budget-mib',type=int,default=4004)
    p.add_argument('--cache-mib',type=int,default=4096)
    p.add_argument('--assistant-layers',type=int,default=0,help='snapshot only, 8 KV heads of width 128')
    a=p.parse_args()
    if not 1<=a.context<=1048576 or min(a.kv_budget_mib,a.cache_mib,a.assistant_layers)<0:
        p.error('Check context and nonnegative budgets or layer count')
    budget=a.kv_budget_mib*1024
    print('Target KV payload only. Excludes assistant live buffers, weights, scratch and cache.')
    print('slots   steady_MiB    ramp_MiB   fits_ramp   max_context   max_context_10pct_margin')
    for n in range(1,9):
        peak=peak_kib(n,a.context)
        print(f'{n:5} {n*slot_kib(a.context)/1024:12.3f} {peak/1024:11.3f} {str(peak<=budget):>11} {frontier(budget,n):13} {frontier(10*budget//11,n):24}')
    s=snapshot_bytes(a.context,a.assistant_layers)
    print('Raw snapshot bound in bytes',s,'equal reservations within separate cache',a.cache_mib*2**20//s)
