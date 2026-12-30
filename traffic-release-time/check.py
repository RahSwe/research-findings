# RahSwe | Apache-2.0
# Exhaustive finite search. Run without -O so both regression checks execute.
from itertools import product, combinations


def cyclic(n):
    for x in product(range(2), repeat=n):
        if x == min((x[i:] + x[:i] for i in range(n))):
            yield x


def pulse(x):
    n = len(x)
    w = x * 2
    ac = tuple((sum((x[i] * w[i + d] for i in range(n))) for d in range(n)))
    runs = tuple(
        sorted(
            (next((j for j in range(1, n + 1) if w[i + j])) for i in range(n) if x[i])
        )
    )

    def words(k):
        return tuple(sorted((w[i : i + k] for i in range(n))))

    def traffic():
        z = x
        for t in range(n + 1):
            pairs = sum((z[i - 1] * z[i] for i in range(n)))
            if pairs == max(0, 2 * sum(x) - n):
                return t
            z = tuple((z[i - 1] * (1 - z[i]) + z[i] * z[(i + 1) % n] for i in range(n)))
        raise AssertionError

    return dict(ac=ac, gaps=runs, w5=words(5), jam=traffic())


domain, measure = (cyclic, pulse)
keys = ["ac", "w5", "gaps"]
target = "jam"
oriented = True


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
    return max(sum(1 for _ in itertools.takewhile(bool, (x + x)[i:])) for i in range(n))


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
    rows, best = search(6, 14)
    assert rows == [
        (6, 14, 14, 0, 0),
        (7, 20, 20, 0, 0),
        (8, 36, 36, 0, 0),
        (9, 60, 58, 0, 0),
        (10, 108, 102, 0, 0),
        (11, 188, 174, 0, 0),
        (12, 352, 316, 0, 0),
        (13, 632, 564, 0, 0),
        (14, 1182, 1045, 1, 1),
    ]
    assert best == (
        1,
        (0, 0, 1, 0, 1, 1, 0, 0, 1, 1, 0, 1, 0, 1),
        (0, 0, 1, 0, 1, 0, 1, 1, 0, 1, 0, 0, 1, 1),
        2,
        3,
        (
            (7, 2, 3, 4, 3, 4, 3, 4, 3, 4, 3, 4, 3, 2),
            (
                (0, 0, 1, 0, 1),
                (0, 0, 1, 1, 0),
                (0, 1, 0, 0, 1),
                (0, 1, 0, 1, 0),
                (0, 1, 0, 1, 1),
                (0, 1, 1, 0, 0),
                (0, 1, 1, 0, 1),
                (1, 0, 0, 1, 0),
                (1, 0, 0, 1, 1),
                (1, 0, 1, 0, 0),
                (1, 0, 1, 0, 1),
                (1, 0, 1, 1, 0),
                (1, 1, 0, 0, 1),
                (1, 1, 0, 1, 0),
            ),
            (1, 1, 2, 2, 2, 3, 3),
        ),
    )
    print("Size, configurations, summary classes, ambiguous classes, largest gap")
    for row in rows:
        print(*row)
    print("Gap, A, B, outcomes A and B, common summary:", best)

    extra = (test_extra(rows[-1][0]), diagnostic(best[1]), diagnostic(best[2]))
    assert extra == ((1, 1), 2, 2)
    print("Original and remaining ambiguous groups, diagnostic for A and B:", extra)
