# RahSwe | Apache-2.0
# Exhaustive finite search. Run without -O so both regression checks execute.
from itertools import permutations, combinations


def orders(n):
    return permutations(range(n))


def ranks(x):
    n = len(x)
    triples = tuple(
        sorted((tuple(sorted(range(3), key=t.__getitem__)) for t in combinations(x, 3)))
    )
    jumps = tuple(sorted((abs(i - j) for i, j in zip(x, x[1:]))))
    dp = []
    for i, v in enumerate(x):
        dp.append(1 + max([0] + [dp[j] for j in range(i) if x[j] < v]))
    cycles = 0
    seen = set()
    for i in range(n):
        if i not in seen:
            cycles += 1
            while i not in seen:
                seen.add(i)
                i = x[i]
    stack = []
    out = []
    for v in x:
        while stack and stack[-1] < v:
            out.append(stack.pop())
        stack.append(v)
    out += stack[::-1]
    return dict(
        tri=triples, jump=jumps, stack=sum((a > b for a, b in combinations(out, 2)))
    )


domain, measure = (orders, ranks)
keys = ["tri", "jump"]
target = "stack"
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
    return x.index(n - 1)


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
    assert rows == [(4, 24, 23, 0, 0), (5, 120, 119, 1, 1)]
    assert best == (
        1,
        (1, 4, 2, 0, 3),
        (3, 0, 2, 4, 1),
        1,
        2,
        (
            (
                (0, 1, 2),
                (0, 2, 1),
                (0, 2, 1),
                (1, 0, 2),
                (1, 0, 2),
                (1, 2, 0),
                (1, 2, 0),
                (2, 0, 1),
                (2, 0, 1),
                (2, 1, 0),
            ),
            (2, 2, 3, 3),
        ),
    )
    print("Size, configurations, summary classes, ambiguous classes, largest gap")
    for row in rows:
        print(*row)
    print("Gap, A, B, outcomes A and B, common summary:", best)

    extra = (test_extra(rows[-1][0]), diagnostic(best[1]), diagnostic(best[2]))
    assert extra == ((1, 0), 1, 3)
    print("Original and remaining ambiguous groups, diagnostic for A and B:", extra)
