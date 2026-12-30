# RahSwe | Apache-2.0
# Exhaustive finite search. Run without -O so both regression checks execute.
from itertools import combinations


def panels(n):
    for ids in combinations(range(1, 16), n):
        if all((any((v >> j & 1 for v in ids)) for j in range(4))):
            yield ids


def redundant(n):
    for x in panels(n):
        if all((sum((v >> j & 1 for v in x)) >= 2 for j in range(4))):
            yield x


def design(x):
    col = tuple((sum(((v >> j & 1) << i for i, v in enumerate(x))) for j in range(4)))

    def size(z):
        return bin(z).count("1")

    def overlaps(z):
        return tuple(sorted((size(a & b) for a, b in combinations(z, 2))))

    def sizes(z):
        return tuple(sorted(map(size, z)))

    def singles(z):
        return tuple(sorted((sum((bool(a & b) for b in z)) - 1 for a in z)))

    return dict(
        rows=sizes(x),
        cols=sizes(col),
        rp=overlaps(x),
        deg=singles(x),
        robust=min((size(a | b) for a, b in combinations(col, 2))),
        private=sum((all((a & b != a for b in x if b != a)) for a in x)),
    )


domain, measure = (redundant, design)
keys = ["rows", "cols", "rp", "deg", "private"]
target = "robust"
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
        all(((v >> i) & 1) == ((v >> j) & 1) for v in x)
        for i, j in itertools.combinations(range(4), 2)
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
    rows, best = search(2, 4)
    assert rows == [(2, 0, 0, 0, 0), (3, 35, 6, 0, 0), (4, 434, 34, 3, 1)]
    assert best == (
        1,
        (1, 3, 12, 15),
        (5, 6, 8, 15),
        2,
        3,
        ((1, 2, 2, 4), (2, 2, 2, 3), (0, 0, 1, 1, 2, 2), (1, 2, 2, 3), 1),
    )
    print("Size, configurations, summary classes, ambiguous classes, largest gap")
    for row in rows:
        print(*row)
    print("Gap, A, B, outcomes A and B, common summary:", best)

    extra = (test_extra(rows[-1][0]), diagnostic(best[1]), diagnostic(best[2]))
    assert extra == ((3, 0), 1, 0)
    print("Original and remaining ambiguous groups, diagnostic for A and B:", extra)
