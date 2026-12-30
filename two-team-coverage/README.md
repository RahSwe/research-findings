# When two teams can cover four tasks

RahSwe · Unrefereed research note · Teams and resources

## Practical example in plain language

A response coordinator can combine each pair of teams’ skill lists before booking two crews. Individual coverage counts need not guarantee that all four tasks are covered.

## Study materials

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Exhaustive search](check.py) · [Search results](results.txt)

A dispatcher allowed two callouts needs a complete pair. Even counting how many other teams each team overlaps can miss whether the right capabilities coincide.

![Covering pairs — A 0, B 1. A filled cell means membership. Rows and columns start at zero. Each row is a distinct, nonempty set.](Figure.png)

A filled cell means membership. Rows and columns start at zero. Each row is a distinct, nonempty set.

## Result

With 3 rows, the two examples agree on every listed measurement. The outcome is 0 for A and 1 for B. The gap of 1 is the largest found at this size. The 321 configurations at this size form 27 groups with identical summaries. Exactly 2 groups contain conflicting outcomes. The 39 smaller configurations in the stated range produced no qualifying pair.

The following measurements agree in both cases.

- Sorted row sizes
- Sorted column sizes
- Sorted intersection sizes for all column pairs
- Sorted counts of other rows intersecting each row

## Covering pairs

Count unordered pairs of rows whose union contains all four columns. A team can handle several tasks, with no restriction on how many it performs.

In A only the first team covers task 0, and neither remaining team can supply all three missing tasks. In B the first and third teams have complementary portfolios. Their union includes all tasks.

## Inputs and search

    A   1, 6, 10
    B   6, 8, 9

Use four labeled columns and require every column to occur. Enumerate increasing combinations of nonzero row masks starting with two rows. Row order is irrelevant to all reported summaries and outcomes. Column relabelings may appear more than once.

Bit j of a row mask indicates membership in column j, with bit zero worth one. Intersection sizes count shared positions, including zero for disjoint pairs.

| Size | Cases | Summary groups | Groups with different outcomes | Largest gap |
|---:|---:|---:|---:|---:|
| 2 | 39 | 7 | 0 | 0 |
| 3 | 321 | 27 | 2 | 1 |

The script groups configurations by the complete listed summary. It compares eligible pairs within each group, stops at the first size with a difference and returns a pair attaining the largest absolute gap at that size.

## Would one more measurement help?

We also tested the number of disjoint two-task team pairs. Its values are 0 for A and 1 for B. At size 3, adding this measurement resolves 1 of the 2 originally ambiguous groups. This is an exploratory check on the same data.

A group is resolved if no eligible pair within it still has different outcomes at equal values of the extra measurement. This test uses Python and applies only at the reported size.

## Scope and reproduction

Run `lean -DwarningAsError=true Proof.lean` with Lean 4.34.0 and `python3 check.py` with Python 3.12 and assertions enabled. Both use only standard libraries.

Lean checks the example inputs for matching measurements and the stated outcomes. The exhaustive size and gap results come from Python. The practical interpretation describes a mathematical model without experimental validation.

[Exact Enumeration and Sampling of Matrices with Specified Margins](https://arxiv.org/abs/1104.0323) provides background. Row and column sums are classical constraints. The comparison also fixes intersection data and asks about a specific decision. The precise combination of constraints, example and bounded search is offered for review. Priority remains open.

RahSwe requested the research. OpenAI Codex developed the examples, checks and draft. Text and figures use [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) and code uses [Apache 2.0](../LICENSE).
