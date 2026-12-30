# RahSwe | Apache-2.0
# Exhaustive finite search. Run without -O so both regression checks execute.
from itertools import product, combinations


def series(n):
    return product(range(3), repeat=n)


def trace(x):
    n = len(x)
    steps = tuple(sorted(zip(x, x[1:])))
    ac = tuple((sum((a * b for a, b in zip(x, x[k:]))) for k in range(n)))
    ends = (x[0], x[-1])

    def hysteresis():
        on = total = 0
        for v in x:
            if v != 1:
                on = v // 2
            total += on
        return total

    return dict(
        head=x[:2],
        steps=steps,
        ac=ac,
        ends=ends,
        on=hysteresis(),
        area=sum((i * v for i, v in enumerate(x))),
    )


domain, measure = (series, trace)
keys = ["ends", "steps", "ac", "head", "area"]
target = "on"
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
    return sum(x[i : i + 3] == (2, 1, 1) for i in range(n - 2))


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
    rows, best = search(4, 8)
    assert rows == [
        (4, 81, 81, 0, 0),
        (5, 243, 243, 0, 0),
        (6, 729, 729, 0, 0),
        (7, 2187, 2187, 0, 0),
        (8, 6561, 6551, 2, 1),
    ]
    assert best == (
        1,
        (0, 1, 1, 2, 0, 0, 2, 1),
        (0, 1, 2, 0, 0, 2, 1, 1),
        3,
        4,
        (
            (0, 1),
            ((0, 0), (0, 1), (0, 2), (1, 1), (1, 2), (2, 0), (2, 1)),
            (11, 5, 2, 4, 4, 3, 1, 0),
            (0, 1),
            28,
        ),
    )
    print("Size, configurations, summary classes, ambiguous classes, largest gap")
    for row in rows:
        print(*row)
    print("Gap, A, B, outcomes A and B, common summary:", best)

    extra = (test_extra(rows[-1][0]), diagnostic(best[1]), diagnostic(best[2]))
    assert extra == ((2, 0), 0, 1)
    print("Original and remaining ambiguous groups, diagnostic for A and B:", extra)
