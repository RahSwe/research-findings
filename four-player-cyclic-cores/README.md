# How many four-player groups remain mutually reachable?

RahSwe · Unrefereed research note · Pairwise competition

## Practical example in plain language

A league analyst can count four-team groups in which every team can reach every other through wins. This reveals local cycles that season totals hide.

## Study materials

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Exhaustive search](check.py) · [Search results](results.txt)

A competition designer looking for small groups without an isolated top or bottom participant can find more choices in B. The full-field score counts and the number of two-step leaders are identical.

![Strong quartets — A 2, B 3. A filled cell means the row player beats the column player. Gray diagonal cells denote no match.](Figure.png)

A filled cell means the row player beats the column player. Gray diagonal cells denote no match.

## Result

With 5 players, the two examples agree on every listed measurement. The outcome is 2 for A and 3 for B. The gap of 1 is the largest found at this size. The 61 configurations at this size form 11 groups with identical summaries. Only one group contains conflicting outcomes. The 12 smaller configurations in the stated range produced no qualifying pair.

The following measurements agree in both cases.

- Sorted win totals
- Number of players reaching everyone within two directed steps

## Strong quartets

Count four-player subsets in which each participant can reach every other by following victories inside the subset.

A qualifying quartet has internal scores 1, 1, 2, 2. A source or sink prevents mutual reach. Conversely a nonstrong four-vertex tournament must have a singleton extreme strong component because a nonsingleton component needs at least three vertices. A has two qualifying quartets and B has three.

## Inputs and search

    A   2, 4, 9, 19, 7
    B   16, 1, 3, 7, 14

Orient each pair of distinct players in every possible way starting with three players. Keep the encodings in nondecreasing win order. Any field admits such a relabeling, and none of these outcomes depends on labels. Tied players can give multiple encodings.

Bit j in row i means player i beats player j. In a directed triangle each of the three players wins one match. A path follows the arrows from winner to loser.

| Size | Cases | Summary groups | Groups with different outcomes | Largest gap |
|---:|---:|---:|---:|---:|
| 3 | 3 | 2 | 0 | 0 |
| 4 | 9 | 4 | 0 | 0 |
| 5 | 61 | 11 | 1 | 1 |

The script groups configurations by the complete listed summary. It compares eligible pairs within each group, stops at the first size with a difference and returns a pair attaining the largest absolute gap at that size.

## Would one more measurement help?

We also tested the number of wins by minimum-score players against maximum-score players. Its values are 0 for A and 1 for B. This separates the only conflicting group at this size. This is an exploratory check on the same data.

A group is resolved if no eligible pair within it still has different outcomes at equal values of the extra measurement. This test uses Python and applies only at the reported size.

## Scope and reproduction

Run `lean -DwarningAsError=true Proof.lean` with Lean 4.34.0 and `python3 check.py` with Python 3.12 and assertions enabled. Both use only standard libraries.

Lean checks the example inputs for matching measurements and the stated outcomes. The exhaustive size and gap results come from Python. The practical interpretation describes a mathematical model without experimental validation.

[The Power of the Score Sequence of a Tournament](https://drops.dagstuhl.de/storage/00lipics/lipics-vol388-esa2026/html/LIPIcs.ESA.2026.156/LIPIcs.ESA.2026.156.html) provides background. Score sequences are established tournament statistics. This study fixes additional information alongside the scores before testing what can still vary. The precise combination of constraints, example and bounded search is offered for review. Priority remains open.

RahSwe requested the research. OpenAI Codex developed the examples, checks and draft. Text and figures use [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) and code uses [Apache 2.0](../LICENSE).
