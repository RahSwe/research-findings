# RahSwe | Apache-2.0
# Exhaustive finite search. Run without -O so both regression checks execute.
from itertools import permutations, combinations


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

    def win(i, j):
        return i if beats(i, j) else j

    def champ(p):
        a = p[0]
        for j in p[1:]:
            a = win(a, j)
        return a

    kings = [i for i in v if all((i == j or beats(i, j) or pair(i, j) for j in v))]
    return dict(
        score=tuple(sorted((t.bit_count() for t in x))),
        local=tuple(sorted(map(cycles, v))),
        kings=len(kings),
        agenda=max([sum((champ(p) == i for p in permutations(v))) for i in v]),
    )


domain, measure = (contests, tour)
keys = ["score", "local", "kings"]
target = "agenda"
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


def diagnostic(x):
    n = len(x)
    return sum(
        x[j].bit_count()
        for i in x
        for j in range(n)
        if i.bit_count() == max(v.bit_count() for v in x) and i >> j & 1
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
        (5, 61, 12, 0, 0),
        (6, 529, 48, 6, 48),
    ]
    assert best == (
        48,
        (2, 12, 17, 37, 11, 23),
        (16, 33, 3, 7, 14, 29),
        262,
        310,
        ((1, 2, 2, 3, 3, 4), (2, 2, 3, 3, 4, 4), 4),
    )
    print("Size, configurations, summary classes, ambiguous classes, largest gap")
    for row in rows:
        print(*row)
    print("Gap, A, B, outcomes A and B, common summary:", best)

    extra = (test_extra(rows[-1][0]), diagnostic(best[1]), diagnostic(best[2]))
    assert extra == ((6, 2), 8, 9)
    print("Original and remaining ambiguous groups, diagnostic for A and B:", extra)
