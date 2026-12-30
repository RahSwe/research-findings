# RahSwe | Apache-2.0
# Exhaustive finite search. Run without -O so both regression checks execute.
from itertools import combinations


def panels(n):
    for ids in combinations(
        [m for m in range(1, 32) if bin(m).count("1") in (2, 3)], n
    ):
        if all((any((v >> j & 1 for v in ids)) for j in range(5))):
            yield ids


def design(x):
    col = tuple((sum(((v >> j & 1) << i for i, v in enumerate(x))) for j in range(5)))

    def size(z):
        return bin(z).count("1")

    def overlaps(z):
        return tuple(sorted((size(a & b) for a, b in combinations(z, 2))))

    def sizes(z):
        return tuple(sorted(map(size, z)))

    def singles(z):
        return tuple(sorted((sum((bool(a & b) for b in z)) - 1 for a in z)))

    return dict(
        rp=overlaps(x),
        rows=sizes(x),
        cols=sizes(col),
        cp=overlaps(col),
        deg=singles(x),
        private=sum((all((a & b != a for b in x if b != a)) for a in x)),
    )


domain, measure = (panels, design)
keys = ["rows", "cols", "cp", "deg", "rp"]
target = "private"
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


import functools


def diagnostic(x):
    n = len(x)
    return sum(
        v.bit_count() == 2 and bool(v & functools.reduce(int.__and__, x)) for v in x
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
    rows, best = search(2, 3)
    assert rows == [(2, 25, 2, 0, 0), (3, 580, 10, 2, 1)]
    assert best == (
        1,
        (3, 7, 25),
        (21, 22, 24),
        2,
        3,
        (
            (2, 3, 3),
            (1, 1, 1, 2, 3),
            (0, 0, 0, 0, 1, 1, 1, 1, 1, 2),
            (2, 2, 2),
            (1, 1, 2),
        ),
    )
    print("Size, configurations, summary classes, ambiguous classes, largest gap")
    for row in rows:
        print(*row)
    print("Gap, A, B, outcomes A and B, common summary:", best)

    extra = (test_extra(rows[-1][0]), diagnostic(best[1]), diagnostic(best[2]))
    assert extra == ((2, 2), 1, 1)
    print("Original and remaining ambiguous groups, diagnostic for A and B:", extra)
