# A hidden extra contradiction in a league table

RahSwe · Unrefereed research note · Pairwise competition

## Practical example in plain language

A competition organizer can count the results contradicted by the best possible ranking before using it for seeding. An extra contradiction can justify checking tied teams.

## Study materials

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Exhaustive search](check.py) · [Search results](results.txt)

A league can publish identical standings and common-opponent statistics while the best possible linear ranking contradicts an extra result. Pairwise data determine the unavoidable disagreement count.

![Minimum disagreements — A 3, B 4. A filled cell means the row player beats the column player. Gray diagonal cells denote no match.](Figure.png)

A filled cell means the row player beats the column player. Gray diagonal cells denote no match.

## Result

With 6 players, the two examples agree on every listed measurement. The outcome is 3 for A and 4 for B. The gap of 1 is the largest found at this size. The 529 configurations at this size form 40 groups with identical summaries. Exactly 2 groups contain conflicting outcomes. The 73 smaller configurations in the stated range produced no qualifying pair.

The following measurements agree in both cases.

- Sorted win totals
- Sorted counts of common defeated opponents for every player pair

## Minimum disagreements

List the competitors in a linear order. Count matches won by the later competitor against the earlier one. Minimize this count over all possible orders.

Order 3, 4, 5, 0, 1, 2 gives three disagreements in A. Order 3, 1, 4, 0, 5, 2 gives four in B. The exhaustive test of 720 orders per table rules out any improvement.

## Inputs and search

    A   6, 12, 24, 49, 35, 7
    B   36, 17, 10, 19, 37, 14

Orient each pair of distinct players in every possible way starting with three players. Keep the encodings in nondecreasing win order. Any field admits such a relabeling, and none of these outcomes depends on labels. Tied players can give multiple encodings.

Bit j in row i means player i beats player j. In a directed triangle each of the three players wins one match. A path follows the arrows from winner to loser.

| Size | Cases | Summary groups | Groups with different outcomes | Largest gap |
|---:|---:|---:|---:|---:|
| 3 | 3 | 2 | 0 | 0 |
| 4 | 9 | 4 | 0 | 0 |
| 5 | 61 | 11 | 0 | 0 |
| 6 | 529 | 40 | 2 | 1 |

The script groups configurations by the complete listed summary. It compares eligible pairs within each group, stops at the first size with a difference and returns a pair attaining the largest absolute gap at that size.

## Would one more measurement help?

We also tested the number of victories by minimum-score players over maximum-score players. Its values are 3 for A and 3 for B. At size 6, adding this measurement resolves 0 of the 2 originally ambiguous groups. This is an exploratory check on the same data.

A group is resolved if no eligible pair within it still has different outcomes at equal values of the extra measurement. This test uses Python and applies only at the reported size.

## Scope and reproduction

Run `lean -DwarningAsError=true Proof.lean` with Lean 4.34.0 and `python3 check.py` with Python 3.12 and assertions enabled. Both use only standard libraries.

Lean checks the example inputs for matching measurements and the stated outcomes. The exhaustive size and gap results come from Python. The practical interpretation describes a mathematical model without experimental validation.

[The Power of the Score Sequence of a Tournament](https://drops.dagstuhl.de/storage/00lipics/lipics-vol388-esa2026/html/LIPIcs.ESA.2026.156/LIPIcs.ESA.2026.156.html) provides background. Score sequences are established tournament statistics. This study fixes additional information alongside the scores before testing what can still vary. The precise combination of constraints, example and bounded search is offered for review. Priority remains open.

RahSwe requested the research. OpenAI Codex developed the examples, checks and draft. Text and figures use [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) and code uses [Apache 2.0](../LICENSE).
