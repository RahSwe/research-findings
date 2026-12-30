# Identical win totals can hide a missing two-step route

RahSwe · Unrefereed research note · Pairwise competition

## Practical example in plain language

A ranking service can calculate which opponents each team can reach through at most two wins. Identical win counts can give different indirect coverage.

## Study materials

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Exhaustive search](check.py) · [Search results](results.txt)

A selection rule that accepts indirect comparisons of length two can exclude one participant or accept everyone. How wins connect matters even with a record of each level of cycle participation.

![Two-step leaders — A 4, B 5. A filled cell means the row player beats the column player. Gray diagonal cells denote no match.](Figure.png)

A filled cell means the row player beats the column player. Gray diagonal cells denote no match.

## Result

With 5 players, the two examples agree on every listed measurement. The outcome is 4 for A and 5 for B. The gap of 1 is the largest found at this size. The 61 configurations at this size form 11 groups with identical summaries. Only one group contains conflicting outcomes. The 12 smaller configurations in the stated range produced no qualifying pair.

The following measurements agree in both cases.

- Sorted win totals
- Sorted counts of directed triangles containing each player

## Two-step leaders

Count vertices from which every other vertex can be reached by one or two directed edges. Such a vertex is called a king of the tournament.

In A vertex zero beats only vertex one. Vertex one does not beat four, leaving four unreachable from zero within two steps. The other four vertices qualify. In B even the single-win vertex reaches everyone through its one victory.

## Inputs and search

    A   2, 12, 9, 17, 7
    B   16, 9, 3, 5, 14

Orient each pair of distinct players in every possible way starting with three players. Keep the encodings in nondecreasing win order. Any field admits such a relabeling, and none of these outcomes depends on labels. Tied players can give multiple encodings.

Bit j in row i means player i beats player j. In a directed triangle each of the three players wins one match. A path follows the arrows from winner to loser.

| Size | Cases | Summary groups | Groups with different outcomes | Largest gap |
|---:|---:|---:|---:|---:|
| 3 | 3 | 2 | 0 | 0 |
| 4 | 9 | 4 | 0 | 0 |
| 5 | 61 | 11 | 1 | 1 |

The script groups configurations by the complete listed summary. It compares eligible pairs within each group, stops at the first size with a difference and returns a pair attaining the largest absolute gap at that size.

## Would one more measurement help?

We also tested the total win count of opponents beaten by single-win players. Its values are 2 for A and 3 for B. This separates the only conflicting group at this size. This is an exploratory check on the same data.

A group is resolved if no eligible pair within it still has different outcomes at equal values of the extra measurement. This test uses Python and applies only at the reported size.

## Scope and reproduction

Run `lean -DwarningAsError=true Proof.lean` with Lean 4.34.0 and `python3 check.py` with Python 3.12 and assertions enabled. Both use only standard libraries.

Lean checks the example inputs for matching measurements and the stated outcomes. The exhaustive size and gap results come from Python. The practical interpretation describes a mathematical model without experimental validation.

[The Power of the Score Sequence of a Tournament](https://drops.dagstuhl.de/storage/00lipics/lipics-vol388-esa2026/html/LIPIcs.ESA.2026.156/LIPIcs.ESA.2026.156.html) provides background. Score sequences are established tournament statistics. This study fixes additional information alongside the scores before testing what can still vary. The precise combination of constraints, example and bounded search is offered for review. Priority remains open.

RahSwe requested the research. OpenAI Codex developed the examples, checks and draft. Text and figures use [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) and code uses [Apache 2.0](../LICENSE).
