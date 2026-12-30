# How many direct wins have indirect support?

RahSwe · Unrefereed research note · Pairwise competition

## Practical example in plain language

A sports analyst can check which direct wins also have a two-match chain supporting them before describing a result as well supported.

## Study materials

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Exhaustive search](check.py) · [Search results](results.txt)

In a pairwise comparison report, a direct result may also have an independent route through a third option. The number of such routes present at least once can change while every participant has the same cycle count.

![Supported wins — A 9, B 12. A filled cell means the row player beats the column player. Gray diagonal cells denote no match.](Figure.png)

A filled cell means the row player beats the column player. Gray diagonal cells denote no match.

## Result

With 6 players, the two examples agree on every listed measurement. The outcome is 9 for A and 12 for B. The gap of 3 is the largest found at this size. The 529 configurations at this size form 41 groups with identical summaries. Exactly 4 groups contain conflicting outcomes. The 73 smaller configurations in the stated range produced no qualifying pair.

The following measurements agree in both cases.

- Sorted win totals
- Sorted counts of directed triangles containing each player

## Supported wins

Count victories i over j for which i also beats some k that beats j. Each direct victory contributes at most one regardless of the number of intermediaries.

The counts by winner are 1, 1, 1, 2, 2, 2 in A and 1, 1, 1, 3, 3, 3 in B. Every competitor belongs to exactly four directed triangles in either table. The cycle count does not locate the redundant paths.

## Inputs and search

    A   10, 20, 33, 22, 37, 11
    B   36, 17, 10, 35, 13, 22

Orient each pair of distinct players in every possible way starting with three players. Keep the encodings in nondecreasing win order. Any field admits such a relabeling, and none of these outcomes depends on labels. Tied players can give multiple encodings.

Bit j in row i means player i beats player j. In a directed triangle each of the three players wins one match. A path follows the arrows from winner to loser.

| Size | Cases | Summary groups | Groups with different outcomes | Largest gap |
|---:|---:|---:|---:|---:|
| 3 | 3 | 2 | 0 | 0 |
| 4 | 9 | 4 | 0 | 0 |
| 5 | 61 | 11 | 0 | 0 |
| 6 | 529 | 41 | 4 | 3 |

The script groups configurations by the complete listed summary. It compares eligible pairs within each group, stops at the first size with a difference and returns a pair attaining the largest absolute gap at that size.

## Would one more measurement help?

We also tested the number of cycles among triples tied on wins. Its values are 2 for A and 2 for B. At size 6, adding this measurement resolves 0 of the 4 originally ambiguous groups. This is an exploratory check on the same data.

A group is resolved if no eligible pair within it still has different outcomes at equal values of the extra measurement. This test uses Python and applies only at the reported size.

## Scope and reproduction

Run `lean -DwarningAsError=true Proof.lean` with Lean 4.34.0 and `python3 check.py` with Python 3.12 and assertions enabled. Both use only standard libraries.

Lean checks the example inputs for matching measurements and the stated outcomes. The exhaustive size and gap results come from Python. The practical interpretation describes a mathematical model without experimental validation.

[The Power of the Score Sequence of a Tournament](https://drops.dagstuhl.de/storage/00lipics/lipics-vol388-esa2026/html/LIPIcs.ESA.2026.156/LIPIcs.ESA.2026.156.html) provides background. Score sequences are established tournament statistics. This study fixes additional information alongside the scores before testing what can still vary. The precise combination of constraints, example and bounded search is offered for review. Priority remains open.

RahSwe requested the research. OpenAI Codex developed the examples, checks and draft. Text and figures use [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) and code uses [Apache 2.0](../LICENSE).
