# RahSwe | Apache-2.0
# Exhaustive finite search. Run without -O so both regression checks execute.
from itertools import combinations


def contests(n):
    pairs = list(combinations(range(n), 2))
    for mask in range(1 << len(pairs)):
        x = [0] * n
        for bit, (i, j) in enumerate(pairs):
            if mask >> bit & 1:
                i, j = (j, i)
            x[i] |= 1 << j
        if all((x[i].bit_count() <= x[i + 1].bit_count() for i in range(n - 1))):
            yield tuple(x)


def tour(x):
    n = len(x)
    v = range(n)

    def beats(i, j):
        return x[i] >> j & 1

    def cycle(i, j, k):
        return beats(i, j) == beats(j, k) == beats(k, i)

    triples = [s for s in combinations(v, 3) if cycle(*s)]

    def cycles(i):
        return sum((i in t for t in triples))

    def pair(i, j):
        return any((beats(i, k) and beats(k, j) for k in v))

    return dict(
        score=tuple(sorted((t.bit_count() for t in x))),
        local=tuple(sorted(map(cycles, v))),
        links=sum((pair(i, j) for i in v for j in v if beats(i, j))),
    )


domain, measure = (contests, tour)
keys = ["score", "local"]
target = "links"
oriented = False


def census(n):
    table = {}
    total = 0
    for x in domain(n):
        row = measure(x)
        key = tuple((row[k] for k in keys))
        table.setdefault(key, []).append((row[target], x))
        total += 1
    best = None
    ambiguous = 0
    for k, items in table.items():
        items.sort()
        if items[-1][0] == items[0][0]:
            continue
        hit = False
        for lo, a in items:
            for hi, b in reversed(items):
                if lo == hi or hi < lo:
                    break
                if oriented and any((b == a[::-1][i:] + a[::-1][:i] for i in range(n))):
                    continue
                hit = True
                if best is None or hi - lo > best[0]:
                    best = (hi - lo, a, b, lo, hi, k)
                break
        ambiguous += int(hit)
    return ((n, total, len(table), ambiguous, 0 if not best else best[0]), best)


def search(first, last):
    rows = []
    for n in range(first, last + 1):
        stats, example = census(n)
        rows.append(stats)
        if example:
            return (rows, example)
    raise ValueError("No witness in the search interval")


import itertools


def diagnostic(x):
    n = len(x)
    return sum(
        x[i].bit_count() == x[j].bit_count() == x[k].bit_count()
        and (x[i] >> j & 1) == (x[j] >> k & 1) == (x[k] >> i & 1)
        for i, j, k in itertools.combinations(range(n), 3)
    )


def test_extra(n):
    groups = {}
    for x in domain(n):
        row = measure(x)
        key = tuple(row[k] for k in keys)
        groups.setdefault(key, []).append((row[target], x))
    ambiguous = left = 0
    for items in groups.values():
        if len(set(v for v, x in items)) < 2:
            continue
        disagree = False
        unresolved = False
        for (u, a), (v, b) in combinations(items, 2):
            if u == v:
                continue
            if oriented and any(b == a[::-1][i:] + a[::-1][:i] for i in range(n)):
                continue
            disagree = True
            if diagnostic(a) == diagnostic(b):
                unresolved = True
        ambiguous += disagree
        left += unresolved
    return ambiguous, left


if __name__ == "__main__":
    rows, best = search(3, 6)
    assert rows == [
        (3, 3, 2, 0, 0),
        (4, 9, 4, 0, 0),
        (5, 61, 11, 0, 0),
        (6, 529, 41, 4, 3),
    ]
    assert best == (
        3,
        (10, 20, 33, 22, 37, 11),
        (36, 17, 10, 35, 13, 22),
        9,
        12,
        ((2, 2, 2, 3, 3, 3), (4, 4, 4, 4, 4, 4)),
    )
    print("Size, configurations, summary classes, ambiguous classes, largest gap")
    for row in rows:
        print(*row)
    print("Gap, A, B, outcomes A and B, common summary:", best)

    extra = (test_extra(rows[-1][0]), diagnostic(best[1]), diagnostic(best[2]))
    assert extra == ((4, 4), 2, 2)
    print("Original and remaining ambiguous groups, diagnostic for A and B:", extra)
