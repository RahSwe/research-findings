# When three teams depend on the same pair of tools

RahSwe · Unrefereed research note · Teams and resources

## Practical example in plain language

A laboratory can check whether three groups need the same two instruments before reserving time. Pairwise sharing reports can understate simultaneous contention.

## Study materials

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Exhaustive search](check.py) · [Search results](results.txt)

The same number of large pair overlaps can conceal a cluster of teams that share two specific dependencies. Procurement planning needs the identities behind the overlap counts.

![Shared pairs in triples — A 0, B 1. A filled cell means membership. Rows and columns start at zero. Each row is a distinct, nonempty set.](Figure.png)

A filled cell means membership. Rows and columns start at zero. Each row is a distinct, nonempty set.

## Result

With 4 rows, the two examples agree on every listed measurement. The outcome is 0 for A and 1 for B. The gap of 1 is the largest found at this size. The 1,225 configurations at this size form 72 groups with identical summaries. Only one group contains conflicting outcomes. The 360 smaller configurations in the stated range produced no qualifying pair.

The following measurements agree in both cases.

- Sorted row sizes
- Sorted column sizes
- Sorted intersection sizes for all row pairs

## Shared pairs in triples

Count triples of teams that share at least two tools across all three inventories. A qualifying triple contributes one regardless of the number of common tools.

In B the last three rows all contain tools 0 and 3. In A the three pairwise overlaps of size two occur on different pairs of tools. No single tool pair belongs to three teams.

## Inputs and search

    A   3, 7, 12, 13
    B   6, 9, 11, 13

Use four labeled columns and require every column to occur. Enumerate increasing combinations of nonzero row masks starting with two rows. Row order is irrelevant to all reported summaries and outcomes. Column relabelings may appear more than once.

Bit j of a row mask indicates membership in column j, with bit zero worth one. Intersection sizes count shared positions, including zero for disjoint pairs.

| Size | Cases | Summary groups | Groups with different outcomes | Largest gap |
|---:|---:|---:|---:|---:|
| 2 | 39 | 7 | 0 | 0 |
| 3 | 321 | 27 | 0 | 0 |
| 4 | 1225 | 72 | 1 | 1 |

The script groups configurations by the complete listed summary. It compares eligible pairs within each group, stops at the first size with a difference and returns a pair attaining the largest absolute gap at that size.

## Would one more measurement help?

We also tested the largest number of teams using a single tool. Its values are 3 for A and 3 for B. The only conflicting group at this size remains unresolved. This is an exploratory check on the same data.

A group is resolved if no eligible pair within it still has different outcomes at equal values of the extra measurement. This test uses Python and applies only at the reported size.

## Scope and reproduction

Run `lean -DwarningAsError=true Proof.lean` with Lean 4.34.0 and `python3 check.py` with Python 3.12 and assertions enabled. Both use only standard libraries.

Lean checks the example inputs for matching measurements and the stated outcomes. The exhaustive size and gap results come from Python. The practical interpretation describes a mathematical model without experimental validation.

[Exact Enumeration and Sampling of Matrices with Specified Margins](https://arxiv.org/abs/1104.0323) provides background. Row and column sums are classical constraints. The comparison also fixes intersection data and asks about a specific decision. The precise combination of constraints, example and bounded search is offered for review. Priority remains open.

RahSwe requested the research. OpenAI Codex developed the examples, checks and draft. Text and figures use [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) and code uses [Apache 2.0](../LICENSE).
