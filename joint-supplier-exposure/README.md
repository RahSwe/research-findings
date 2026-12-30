# Two backed-up parts can share a single weak point

RahSwe · Unrefereed research note · Teams and resources

## Practical example in plain language

A factory can check whether two critical parts rely on the same backup vendor before accepting a supply plan. Individual backup counts may hide a common outage.

## Study materials

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Exhaustive search](check.py) · [Search results](results.txt)

A two-source procurement rule protects each part separately. It can still permit simultaneous loss of two parts after only two supplier failures. This is a worst-case calculation with no independence assumption.

![Minimum joint pool — A 2, B 3. A filled cell means membership. Rows and columns start at zero. Each row is a distinct, nonempty set.](Figure.png)

A filled cell means membership. Rows and columns start at zero. Each row is a distinct, nonempty set.

## Result

With 4 rows, the two examples agree on every listed measurement. The outcome is 2 for A and 3 for B. The gap of 1 is the largest found at this size. The 434 configurations at this size form 34 groups with identical summaries. Exactly 3 groups contain conflicting outcomes. The 35 smaller configurations in the stated range produced no qualifying pair.

The following measurements agree in both cases.

- Sorted row sizes
- Sorted column sizes
- Sorted intersection sizes for all row pairs
- Sorted counts of other rows intersecting each row
- Number of inclusion-maximal rows

## Minimum joint pool

For each pair of parts count suppliers that can make at least one of them. Take the smallest count over all six pairs. Each part must have at least two suppliers.

Parts 2 and 3 of A rely on exactly the same two suppliers. Removing both suppliers erases both parts. In B the two-supplier sets are distinct, so at least three losses are needed to erase any pair.

## Inputs and search

    A   1, 3, 12, 15
    B   5, 6, 8, 15

Use four labeled columns and require every column to occur. Enumerate increasing combinations of nonzero row masks starting with two rows. Row order is irrelevant to all reported summaries and outcomes. Column relabelings may appear more than once. Require at least two rows per column.

Bit j of a row mask indicates membership in column j, with bit zero worth one. Intersection sizes count shared positions, including zero for disjoint pairs.

| Size | Cases | Summary groups | Groups with different outcomes | Largest gap |
|---:|---:|---:|---:|---:|
| 2 | 0 | 0 | 0 | 0 |
| 3 | 35 | 6 | 0 | 0 |
| 4 | 434 | 34 | 3 | 1 |

The script groups configurations by the complete listed summary. It compares eligible pairs within each group, stops at the first size with a difference and returns a pair attaining the largest absolute gap at that size.

## Would one more measurement help?

We also tested the number of identical pairs of part columns. Its values are 1 for A and 0 for B. At size 4, adding this measurement resolves 3 of the 3 originally ambiguous groups. This is an exploratory check on the same data.

A group is resolved if no eligible pair within it still has different outcomes at equal values of the extra measurement. This test uses Python and applies only at the reported size.

## Scope and reproduction

Run `lean -DwarningAsError=true Proof.lean` with Lean 4.34.0 and `python3 check.py` with Python 3.12 and assertions enabled. Both use only standard libraries.

Lean checks the example inputs for matching measurements and the stated outcomes. The exhaustive size and gap results come from Python. The practical interpretation describes a mathematical model without experimental validation.

[Exact Enumeration and Sampling of Matrices with Specified Margins](https://arxiv.org/abs/1104.0323) provides background. Row and column sums are classical constraints. The comparison also fixes intersection data and asks about a specific decision. The precise combination of constraints, example and bounded search is offered for review. Priority remains open.

RahSwe requested the research. OpenAI Codex developed the examples, checks and draft. Text and figures use [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) and code uses [Apache 2.0](../LICENSE).
