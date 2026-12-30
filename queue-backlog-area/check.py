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

    def queue():
        q = cost = 0
        for v in x:
            q = max(0, q + v - 1)
            cost += q
        return cost

    return dict(head=x[:2], steps=steps, ac=ac, ends=ends, queue=queue())


domain, measure = (series, trace)
keys = ["ends", "steps", "ac", "head"]
target = "queue"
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
    return max(sum(x[i:j]) - (j - i) for i in range(n) for j in range(i, n + 1))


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
    rows, best = search(4, 5)
    assert rows == [(4, 81, 81, 0, 0), (5, 243, 237, 3, 2)]
    assert best == (
        2,
        (0, 2, 0, 2, 2),
        (0, 2, 2, 0, 2),
        4,
        6,
        ((0, 2), ((0, 2), (0, 2), (2, 0), (2, 2)), (12, 4, 4, 4, 0), (0, 2)),
    )
    print("Size, configurations, summary classes, ambiguous classes, largest gap")
    for row in rows:
        print(*row)
    print("Gap, A, B, outcomes A and B, common summary:", best)

    extra = (test_extra(rows[-1][0]), diagnostic(best[1]), diagnostic(best[2]))
    assert extra == ((3, 3), 2, 2)
    print("Original and remaining ambiguous groups, diagnostic for A and B:", extra)
