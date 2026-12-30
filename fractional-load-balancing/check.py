# RahSwe | Apache-2.0
# Exhaustive finite search. Run without -O so both regression checks execute.
from itertools import combinations


def partitions(n):

    def go(t, m):
        if t == 0:
            yield ()
        for v in range(1, min(t, m) + 1):
            for xs in go(t - v, v):
                yield ((v,) + xs)

    yield from go(n, n)


def shares(x):
    n = len(x)
    t = sum(x)

    def sq(k):
        return sum((i**k for i in x))

    return dict(
        num=n,
        ext=(x[0], x[-1]),
        sq=sq(2),
        kinds=len(set(x)),
        waste=sum((max(0, n * i - t) for i in x)),
    )


domain, measure = (partitions, shares)
keys = ["num", "ext", "sq", "kinds"]
target = "waste"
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
    return sum(v * n > sum(x) for v in x)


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
    rows, best = search(2, 16)
    assert rows == [
        (2, 2, 2, 0, 0),
        (3, 3, 3, 0, 0),
        (4, 5, 5, 0, 0),
        (5, 7, 7, 0, 0),
        (6, 11, 11, 0, 0),
        (7, 15, 15, 0, 0),
        (8, 22, 22, 0, 0),
        (9, 30, 30, 0, 0),
        (10, 42, 42, 0, 0),
        (11, 56, 56, 0, 0),
        (12, 77, 77, 0, 0),
        (13, 101, 101, 0, 0),
        (14, 135, 135, 0, 0),
        (15, 176, 174, 0, 0),
        (16, 231, 229, 2, 3),
    ]
    assert best == (
        3,
        (4, 4, 2, 2, 2, 1, 1),
        (4, 3, 3, 3, 1, 1, 1),
        24,
        27,
        (7, (4, 1), 46, 3),
    )
    print("Size, configurations, summary classes, ambiguous classes, largest gap")
    for row in rows:
        print(*row)
    print("Gap, A, B, outcomes A and B, common summary:", best)

    extra = (test_extra(rows[-1][0]), diagnostic(best[1]), diagnostic(best[2]))
    assert extra == ((2, 0), 2, 4)
    print("Original and remaining ambiguous groups, diagnostic for A and B:", extra)
