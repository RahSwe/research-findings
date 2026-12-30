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

    def pair(i, j):
        return any((beats(i, k) and beats(k, j) for k in v))

    def counts(vs):
        return sorted((sum((beats(i, j) for j in vs)) for i in vs))

    kings = [i for i in v if all((i == j or beats(i, j) or pair(i, j) for j in v))]
    return dict(
        score=tuple(sorted((t.bit_count() for t in x))),
        kings=len(kings),
        strong=sum((counts(s) == [1, 1, 2, 2] for s in combinations(v, 4))),
    )


domain, measure = (contests, tour)
keys = ["score", "kings"]
target = "strong"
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
        i >> j & 1
        for i in x
        for j in range(n)
        if i.bit_count() == min(v.bit_count() for v in x)
        and x[j].bit_count() == max(v.bit_count() for v in x)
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
    rows, best = search(3, 5)
    assert rows == [(3, 3, 2, 0, 0), (4, 9, 4, 0, 0), (5, 61, 11, 1, 1)]
    assert best == (1, (2, 4, 9, 19, 7), (16, 1, 3, 7, 14), 2, 3, ((1, 1, 2, 3, 3), 3))
    print("Size, configurations, summary classes, ambiguous classes, largest gap")
    for row in rows:
        print(*row)
    print("Gap, A, B, outcomes A and B, common summary:", best)

    extra = (test_extra(rows[-1][0]), diagnostic(best[1]), diagnostic(best[2]))
    assert extra == ((1, 0), 0, 1)
    print("Original and remaining ambiguous groups, diagnostic for A and B:", extra)
