"""Independent integer cross-check. No input files or dependencies."""
from collections import defaultdict
from pathlib import Path
from ast import literal_eval

def moments(count,rank):
    origin = (0,)*rank
    walks = {origin: 1}
    for _ in range(count):
        yield walks.get(origin,0)
        new = defaultdict(int)
        for pos, mult in walks.items():
            for i in range(rank):
                for step in (1,-1):
                    q = pos[:i]+(pos[i]+step,)+pos[i+1:]
                    if q[-1]>=0 and all(x>=y for x,y in zip(q,q[1:])):
                        new[q] += mult
        walks = new

if __name__ == '__main__':
    source = Path(__file__).with_name('Corrected.lean').read_text()
    table = literal_eval(source.split('def corrected : List ℕ := ')[1].split('set_option')[0].strip())
    assert len(table) == 36 and table == list(moments(36,3))
    print("All 36 rank-three chamber counts agree with the table.")
    print("Rank two, n = 0 to 22:", list(moments(23,2)))
