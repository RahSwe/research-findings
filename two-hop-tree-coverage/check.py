# RahSwe | Apache-2.0
# Exhaustive finite search. Run without -O so both regression checks execute.
from itertools import combinations
from functools import lru_cache


@lru_cache(None)
def rooted(n):
    if n == 1:
        return ("()",)

    def rec(k, low):
        if k == 0:
            yield ""
        for j in range(1, k + 1):
            for a in rooted(j):
                if a >= low:
                    for b in rec(k - j, a):
                        yield (a + b)

    return tuple(("(" + a + ")" for a in rec(n - 1, "")))


def trees(n):
    for code in rooted(n):
        stack = []
        p = []
        for ch in code:
            if ch == "(":
                p.append(stack[-1] if stack else 0)
                stack.append(len(p) - 1)
            else:
                stack.pop()
        nbr = [[] for i in p]
        for j, i in enumerate(p[1:], 1):
            nbr[i].append(j)
            nbr[j].append(i)

        def enc(i, j):
            return "(" + "".join(sorted((enc(k, i) for k in nbr[i] if k != j))) + ")"

        if code == min((enc(i, -1) for i in range(n))):
            yield tuple(p)


def tree(x):
    v = range(len(x))
    path = []
    for j, i in enumerate(x):
        path.append({j} | (path[i] if j else set()))
    d = [[len(a ^ b) for b in path] for a in path]
    deg = [r.count(1) for r in d]
    return dict(
        deg=tuple(sorted(deg)),
        dist=tuple(sorted((d[i][j] for i, j in combinations(v, 2)))),
        ecc=tuple(sorted(map(max, d))),
        zones=max((sum((t <= 2 for t in r)) for r in d)),
    )


domain, measure = (trees, tree)
keys = ["deg", "dist", "ecc"]
target = "zones"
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
    path = []
    for j, i in enumerate(x):
        path.append({j} | (path[i] if j else set()))
    d = [[len(a ^ b) for b in path] for a in path]
    deg = [r.count(1) for r in d]
    return sum(deg[i] >= 3 and deg[x[i]] >= 3 for i in range(1, n))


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
    rows, best = search(2, 11)
    assert rows == [
        (2, 1, 1, 0, 0),
        (3, 1, 1, 0, 0),
        (4, 2, 2, 0, 0),
        (5, 3, 3, 0, 0),
        (6, 6, 6, 0, 0),
        (7, 11, 11, 0, 0),
        (8, 23, 23, 0, 0),
        (9, 47, 47, 0, 0),
        (10, 106, 106, 0, 0),
        (11, 235, 232, 1, 1),
    ]
    assert best == (
        1,
        (0, 0, 1, 2, 3, 4, 5, 6, 5, 3, 9),
        (0, 0, 1, 2, 3, 4, 5, 6, 4, 8, 8),
        7,
        8,
        (
            (1, 1, 1, 1, 2, 2, 2, 2, 2, 3, 3),
            (
                1,
                1,
                1,
                1,
                1,
                1,
                1,
                1,
                1,
                1,
                2,
                2,
                2,
                2,
                2,
                2,
                2,
                2,
                2,
                2,
                2,
                3,
                3,
                3,
                3,
                3,
                3,
                3,
                3,
                3,
                3,
                3,
                4,
                4,
                4,
                4,
                4,
                4,
                4,
                4,
                4,
                4,
                5,
                5,
                5,
                5,
                5,
                5,
                5,
                5,
                6,
                6,
                6,
                6,
                7,
            ),
            (4, 4, 5, 5, 5, 6, 6, 6, 6, 7, 7),
        ),
    )
    print("Size, configurations, summary classes, ambiguous classes, largest gap")
    for row in rows:
        print(*row)
    print("Gap, A, B, outcomes A and B, common summary:", best)

    extra = (test_extra(rows[-1][0]), diagnostic(best[1]), diagnostic(best[2]))
    assert extra == ((1, 0), 0, 1)
    print("Original and remaining ambiguous groups, diagnostic for A and B:", extra)
