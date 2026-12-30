# RahSwe | Apache-2.0
# Exhaustive finite search. Run without -O so both regression checks execute.
from itertools import permutations, combinations


def orders(n):
    return permutations(range(n))


def ranks(x):
    n = len(x)
    desc = tuple((i for i in range(n - 1) if x[i] > x[i + 1]))
    triples = tuple(
        sorted((tuple(sorted(range(3), key=t.__getitem__)) for t in combinations(x, 3)))
    )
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
    return dict(desc=desc, tri=triples, lis=max(dp))


domain, measure = (orders, ranks)
keys = ["tri", "desc"]
target = "lis"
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
    return max(
        j - i
        for i in range(n)
        for j in range(i + 1, n + 1)
        if list(x[i:j]) == sorted(x[i:j])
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
    rows, best = search(4, 7)
    assert rows == [
        (4, 24, 24, 0, 0),
        (5, 120, 120, 0, 0),
        (6, 720, 720, 0, 0),
        (7, 5040, 5016, 4, 1),
    ]
    assert best == (
        1,
        (2, 5, 0, 4, 3, 6, 1),
        (1, 5, 3, 4, 0, 6, 2),
        3,
        4,
        (
            (
                (0, 1, 2),
                (0, 1, 2),
                (0, 1, 2),
                (0, 1, 2),
                (0, 1, 2),
                (0, 2, 1),
                (0, 2, 1),
                (0, 2, 1),
                (0, 2, 1),
                (0, 2, 1),
                (0, 2, 1),
                (0, 2, 1),
                (1, 0, 2),
                (1, 0, 2),
                (1, 0, 2),
                (1, 0, 2),
                (1, 0, 2),
                (1, 0, 2),
                (1, 0, 2),
                (1, 2, 0),
                (1, 2, 0),
                (1, 2, 0),
                (1, 2, 0),
                (2, 0, 1),
                (2, 0, 1),
                (2, 0, 1),
                (2, 0, 1),
                (2, 0, 1),
                (2, 0, 1),
                (2, 0, 1),
                (2, 0, 1),
                (2, 1, 0),
                (2, 1, 0),
                (2, 1, 0),
                (2, 1, 0),
            ),
            (1, 3, 5),
        ),
    )
    print("Size, configurations, summary classes, ambiguous classes, largest gap")
    for row in rows:
        print(*row)
    print("Gap, A, B, outcomes A and B, common summary:", best)

    extra = (test_extra(rows[-1][0]), diagnostic(best[1]), diagnostic(best[2]))
    assert extra == ((4, 4), 2, 2)
    print("Original and remaining ambiguous groups, diagnostic for A and B:", extra)
