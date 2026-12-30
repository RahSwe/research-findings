# A shift with no feasible assignment

RahSwe · Unrefereed research note · Teams and resources

## Practical example in plain language

A clinic can match each on-call worker to a specific role before publishing the rota. Enough qualified people in each column can still leave two roles fighting for the same person.

## Study materials

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Exhaustive search](check.py) · [Search results](results.txt)

An employer can see the same training totals and pairwise overlap histogram while only one team can fill the shift. A matching check exposes a bottleneck that totals miss.

![Full assignments — A 0, B 1. A filled cell means membership. Rows and columns start at zero. Each row is a distinct, nonempty set.](Figure.png)

A filled cell means membership. Rows and columns start at zero. Each row is a distinct, nonempty set.

## Result

With 4 rows, the two examples agree on every listed measurement. The outcome is 0 for A and 1 for B. The gap of 1 is the largest found at this size. The 1,225 configurations at this size form 72 groups with identical summaries. Exactly 8 groups contain conflicting outcomes. The 360 smaller configurations in the stated range produced no qualifying pair.

The following measurements agree in both cases.

- Sorted row sizes
- Sorted column sizes
- Sorted intersection sizes for all row pairs

## Full assignments

Assign each of four roles to a different person who is qualified for it. Count all valid assignments, with people and roles distinguishable.

In A the first three people together qualify for only roles 0 and 1. They cannot all work different roles. In B assigning roles 2, 1, 3 and 0 in row order is forced by the two single-role people.

## Inputs and search

    A   1, 2, 3, 12
    B   4, 6, 8, 9

Use four labeled columns and require every column to occur. Enumerate increasing combinations of nonzero row masks starting with two rows. Row order is irrelevant to all reported summaries and outcomes. Column relabelings may appear more than once.

Bit j of a row mask indicates membership in column j, with bit zero worth one. Intersection sizes count shared positions, including zero for disjoint pairs.

| Size | Cases | Summary groups | Groups with different outcomes | Largest gap |
|---:|---:|---:|---:|---:|
| 2 | 39 | 7 | 0 | 0 |
| 3 | 321 | 27 | 0 | 0 |
| 4 | 1225 | 72 | 8 | 1 |

The script groups configurations by the complete listed summary. It compares eligible pairs within each group, stops at the first size with a difference and returns a pair attaining the largest absolute gap at that size.

## Would one more measurement help?

We also tested the number of single-role rows sharing their role with exactly one other row. Its values are 2 for A and 2 for B. At size 4, adding this measurement resolves 2 of the 8 originally ambiguous groups. This is an exploratory check on the same data.

A group is resolved if no eligible pair within it still has different outcomes at equal values of the extra measurement. This test uses Python and applies only at the reported size.

## Scope and reproduction

Run `lean -DwarningAsError=true Proof.lean` with Lean 4.34.0 and `python3 check.py` with Python 3.12 and assertions enabled. Both use only standard libraries.

Lean checks the example inputs for matching measurements and the stated outcomes. The exhaustive size and gap results come from Python. The practical interpretation describes a mathematical model without experimental validation.

[Perfect matchings with a given degree sequence](https://arxiv.org/abs/0803.2578) provides background. Counting assignments is a matching problem. The displayed pair adds row overlap information to the degree constraints. The precise combination of constraints, example and bounded search is offered for review. Priority remains open.

RahSwe requested the research. OpenAI Codex developed the examples, checks and draft. Text and figures use [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) and code uses [Apache 2.0](../LICENSE).
