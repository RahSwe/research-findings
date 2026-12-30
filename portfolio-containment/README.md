# A redundant portfolio hidden by overlap data

RahSwe · Unrefereed research note · Teams and resources

## Practical example in plain language

A library reviewing subscriptions can check whether a smaller collection is wholly included in another one. Pairwise overlap sizes alone may miss a redundant purchase.

## Study materials

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Exhaustive search](check.py) · [Search results](results.txt)

A catalog curator who wants to drop strict subsets must retain feature identities. Even the overlap histograms on both sides of the portfolio-by-feature table can miss the only redundant entry.

![Maximal portfolios — A 2, B 3. A filled cell means membership. Rows and columns start at zero. Each row is a distinct, nonempty set.](Figure.png)

A filled cell means membership. Rows and columns start at zero. Each row is a distinct, nonempty set.

## Result

With 3 rows, the two examples agree on every listed measurement. The outcome is 2 for A and 3 for B. The gap of 1 is the largest found at this size. The 580 configurations at this size form 10 groups with identical summaries. Exactly 2 groups contain conflicting outcomes. The 25 smaller configurations in the stated range produced no qualifying pair.

The following measurements agree in both cases.

- Sorted row sizes
- Sorted column sizes
- Sorted intersection sizes for all column pairs
- Sorted counts of other rows intersecting each row
- Sorted intersection sizes for all row pairs

## Maximal portfolios

A portfolio is maximal when no other listed portfolio contains every one of its features. Count maximal portfolios, treating the five features as distinct and allowing two or three per portfolio.

A contains the two-feature set {0, 1} inside {0, 1, 2}. In B the only two-feature set is {3, 4}, and neither three-feature set contains 3. Every pair of portfolios overlaps in both cases.

## Inputs and search

    A   3, 7, 25
    B   21, 22, 24

Use five labeled columns and require every column to occur. Enumerate increasing combinations of row masks with two or three set bits starting with two rows. Row order is irrelevant to all reported summaries and outcomes. Column relabelings may appear more than once.

Bit j of a row mask indicates membership in column j, with bit zero worth one. Intersection sizes count shared positions, including zero for disjoint pairs.

| Size | Cases | Summary groups | Groups with different outcomes | Largest gap |
|---:|---:|---:|---:|---:|
| 2 | 25 | 2 | 0 | 0 |
| 3 | 580 | 10 | 2 | 1 |

The script groups configurations by the complete listed summary. It compares eligible pairs within each group, stops at the first size with a difference and returns a pair attaining the largest absolute gap at that size.

## Would one more measurement help?

We also tested the number of two-feature portfolios touching a feature used by every portfolio. Its values are 1 for A and 1 for B. At size 3, adding this measurement resolves 0 of the 2 originally ambiguous groups. This is an exploratory check on the same data.

A group is resolved if no eligible pair within it still has different outcomes at equal values of the extra measurement. This test uses Python and applies only at the reported size.

## Scope and reproduction

Run `lean -DwarningAsError=true Proof.lean` with Lean 4.34.0 and `python3 check.py` with Python 3.12 and assertions enabled. Both use only standard libraries.

Lean checks the example inputs for matching measurements and the stated outcomes. The exhaustive size and gap results come from Python. The practical interpretation describes a mathematical model without experimental validation.

[Exact Enumeration and Sampling of Matrices with Specified Margins](https://arxiv.org/abs/1104.0323) provides background. Row and column sums are classical constraints. The comparison also fixes intersection data and asks about a specific decision. The precise combination of constraints, example and bounded search is offered for review. Priority remains open.

RahSwe requested the research. OpenAI Codex developed the examples, checks and draft. Text and figures use [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) and code uses [Apache 2.0](../LICENSE).
