# A random playoff order changes the favorite’s odds

RahSwe · Unrefereed research note · Pairwise competition

## Practical example in plain language

A tournament organizer can enumerate possible playing orders before choosing a sequential playoff. The draw changes the favorite’s chance even when match outcomes are fixed.

## Study materials

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Exhaustive search](check.py) · [Search results](results.txt)

A uniformly shuffled challenge ladder gives different advantages to the most successful contestant even after matching win scores, cycle participation and two-step reach. All match outcomes are fixed.

![Winning orders — A 262, B 310. A filled cell means the row player beats the column player. Gray diagonal cells denote no match.](Figure.png)

A filled cell means the row player beats the column player. Gray diagonal cells denote no match.

## Result

With 6 players, the two examples agree on every listed measurement. The outcome is 262 for A and 310 for B. The gap of 48 is the largest found at this size. The 529 configurations at this size form 48 groups with identical summaries. Exactly 6 groups contain conflicting outcomes. The 73 smaller configurations in the stated range produced no qualifying pair.

The following measurements agree in both cases.

- Sorted win totals
- Sorted counts of directed triangles containing each player
- Number of players reaching everyone within two directed steps

## Winning orders

For each ordering of the field the first contestant faces the second, the winner plays the third and the process continues. Count victories per contestant across all orders and report the largest count.

In row order the championship counts are 14, 68, 42, 196, 138, 262 for A and 26, 150, 44, 76, 114, 310 for B. Both sum to 720. The largest winning fraction changes by 48/720, exactly one fifteenth.

## Inputs and search

    A   2, 12, 17, 37, 11, 23
    B   16, 33, 3, 7, 14, 29

Orient each pair of distinct players in every possible way starting with three players. Keep the encodings in nondecreasing win order. Any field admits such a relabeling, and none of these outcomes depends on labels. Tied players can give multiple encodings.

Bit j in row i means player i beats player j. In a directed triangle each of the three players wins one match. A path follows the arrows from winner to loser.

| Size | Cases | Summary groups | Groups with different outcomes | Largest gap |
|---:|---:|---:|---:|---:|
| 3 | 3 | 2 | 0 | 0 |
| 4 | 9 | 4 | 0 | 0 |
| 5 | 61 | 12 | 0 | 0 |
| 6 | 529 | 48 | 6 | 48 |

The script groups configurations by the complete listed summary. It compares eligible pairs within each group, stops at the first size with a difference and returns a pair attaining the largest absolute gap at that size.

## Would one more measurement help?

We also tested the total win count of opponents beaten by the highest-scoring players. Its values are 8 for A and 9 for B. At size 6, adding this measurement resolves 4 of the 6 originally ambiguous groups. This is an exploratory check on the same data.

A group is resolved if no eligible pair within it still has different outcomes at equal values of the extra measurement. This test uses Python and applies only at the reported size.

## Scope and reproduction

Run `lean -DwarningAsError=true Proof.lean` with Lean 4.34.0 and `python3 check.py` with Python 3.12 and assertions enabled. Both use only standard libraries.

Lean checks the example inputs for matching measurements and the stated outcomes. The exhaustive size and gap results come from Python. The practical interpretation describes a mathematical model without experimental validation.

[The Power of the Score Sequence of a Tournament](https://drops.dagstuhl.de/storage/00lipics/lipics-vol388-esa2026/html/LIPIcs.ESA.2026.156/LIPIcs.ESA.2026.156.html) provides background. Score sequences are established tournament statistics. This study fixes additional information alongside the scores before testing what can still vary. The precise combination of constraints, example and bounded search is offered for review. Priority remains open.

RahSwe requested the research. OpenAI Codex developed the examples, checks and draft. Text and figures use [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) and code uses [Apache 2.0](../LICENSE).
