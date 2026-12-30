# Three groups can overlap without a shared member

RahSwe · Unrefereed research note · Teams and resources

## Practical example in plain language

A project manager can check all three rosters together before assigning a liaison. Every project pair can share a worker without one person knowing all three.

## Study materials

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Exhaustive search](check.py) · [Search results](results.txt)

A meeting scheduler must separate three mutually overlapping groups in B. Two alternating time slots suffice on the path in A. Participant load counts alone miss that third slot.

![Overlap triangles — A 0, B 1. A filled cell means membership. Rows and columns start at zero. Each row is a distinct, nonempty set.](Figure.png)

A filled cell means membership. Rows and columns start at zero. Each row is a distinct, nonempty set.

## Result

With 4 rows, the two examples agree on every listed measurement. The outcome is 0 for A and 1 for B. The gap of 1 is the largest found at this size. The 1,225 configurations at this size form 73 groups with identical summaries. Only one group contains conflicting outcomes. The 360 smaller configurations in the stated range produced no qualifying pair.

The following measurements agree in both cases.

- Sorted row sizes
- Sorted column sizes
- Sorted intersection sizes for all column pairs

## Overlap triangles

Join two groups when they share at least one participant. Count triples of groups in which each pair is joined.

In A the intersection graph is a four-vertex path. In B the first three groups meet in three different participants and the fourth is isolated. No participant belongs to all three groups.

## Inputs and search

    A   1, 3, 6, 12
    B   3, 5, 6, 8

Use four labeled columns and require every column to occur. Enumerate increasing combinations of nonzero row masks starting with two rows. Row order is irrelevant to all reported summaries and outcomes. Column relabelings may appear more than once.

Bit j of a row mask indicates membership in column j, with bit zero worth one. Intersection sizes count shared positions, including zero for disjoint pairs.

| Size | Cases | Summary groups | Groups with different outcomes | Largest gap |
|---:|---:|---:|---:|---:|
| 2 | 39 | 7 | 0 | 0 |
| 3 | 321 | 27 | 0 | 0 |
| 4 | 1225 | 73 | 1 | 1 |

The script groups configurations by the complete listed summary. It compares eligible pairs within each group, stops at the first size with a difference and returns a pair attaining the largest absolute gap at that size.

## Would one more measurement help?

We also tested the number of groups that overlap no other group. Its values are 0 for A and 1 for B. This separates the only conflicting group at this size. This is an exploratory check on the same data.

A group is resolved if no eligible pair within it still has different outcomes at equal values of the extra measurement. This test uses Python and applies only at the reported size.

## Scope and reproduction

Run `lean -DwarningAsError=true Proof.lean` with Lean 4.34.0 and `python3 check.py` with Python 3.12 and assertions enabled. Both use only standard libraries.

Lean checks the example inputs for matching measurements and the stated outcomes. The exhaustive size and gap results come from Python. The practical interpretation describes a mathematical model without experimental validation.

[Exact Enumeration and Sampling of Matrices with Specified Margins](https://arxiv.org/abs/1104.0323) provides background. Row and column sums are classical constraints. The comparison also fixes intersection data and asks about a specific decision. The precise combination of constraints, example and bounded search is offered for review. Priority remains open.

RahSwe requested the research. OpenAI Codex developed the examples, checks and draft. Text and figures use [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) and code uses [Apache 2.0](../LICENSE).
