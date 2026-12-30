# Equal first three moments can miss a low holding

RahSwe · Unrefereed research note · Allocation and inequality

## Practical example in plain language

A grant administrator can count recipients below half the average payment directly before choosing an outreach budget. Three aggregate statistics can miss a recipient.

## Study materials

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Exhaustive search](check.py) · [Search results](results.txt)

A summary dashboard can report the same mean, spread and skewness while counting a different number below a relative threshold. This constructed cutoff is illustrative and does not define an official poverty measure.

![Below half mean — A 2, B 3. Bars show amounts in descending order. Both panels use the same scale. Labels below are positions.](Figure.png)

Bars show amounts in descending order. Both panels use the same scale. Labels below are positions.

## Result

At total 27, the two examples agree on every listed measurement. The outcome is 2 for A and 3 for B. The gap of 1 is the largest found at this size. The 3,010 configurations at this size form 3,009 groups with identical summaries. Only one group contains conflicting outcomes. The 11,730 smaller configurations in the stated range produced no qualifying pair.

The following measurements agree in both cases.

- Number of entries
- Minimum and maximum
- Sum of squares
- Sum of cubes

## Below half mean

Count holdings strictly smaller than half the arithmetic mean. Use an integer comparison by multiplying each holding by twice the number of holders.

There are six holdings and 27 units, so the threshold is 2.25. A has two holdings of one. B has two holdings of two and one of one. The headcount rises even though the sum of squares is 171 and the sum of cubes is 1215 in both cases.

## Inputs and search

    A   8, 8, 5, 4, 1, 1
    B   8, 7, 7, 2, 2, 1

At each total from two upward, enumerate all positive integer partitions. Choose the next part between one and the smaller of the remaining total and the previous part. This gives one representative of every unordered allocation.

The total is fixed within each comparison. Matching the number of entries and sum of squares then fixes the mean and variance.

| Size | Cases | Summary groups | Groups with different outcomes | Largest gap |
|---:|---:|---:|---:|---:|
| 2 | 2 | 2 | 0 | 0 |
| 3 | 3 | 3 | 0 | 0 |
| 4 | 5 | 5 | 0 | 0 |
| 5 | 7 | 7 | 0 | 0 |
| 6 | 11 | 11 | 0 | 0 |
| 7 | 15 | 15 | 0 | 0 |
| 8 | 22 | 22 | 0 | 0 |
| 9 | 30 | 30 | 0 | 0 |
| 10 | 42 | 42 | 0 | 0 |
| 11 | 56 | 56 | 0 | 0 |
| 12 | 77 | 77 | 0 | 0 |
| 13 | 101 | 101 | 0 | 0 |
| 14 | 135 | 135 | 0 | 0 |
| 15 | 176 | 176 | 0 | 0 |
| 16 | 231 | 231 | 0 | 0 |
| 17 | 297 | 297 | 0 | 0 |
| 18 | 385 | 385 | 0 | 0 |
| 19 | 490 | 490 | 0 | 0 |
| 20 | 627 | 627 | 0 | 0 |
| 21 | 792 | 792 | 0 | 0 |
| 22 | 1002 | 1002 | 0 | 0 |
| 23 | 1255 | 1255 | 0 | 0 |
| 24 | 1575 | 1575 | 0 | 0 |
| 25 | 1958 | 1958 | 0 | 0 |
| 26 | 2436 | 2436 | 0 | 0 |
| 27 | 3010 | 3009 | 1 | 1 |

The script groups configurations by the complete listed summary. It compares eligible pairs within each group, stops at the first size with a difference and returns a pair attaining the largest absolute gap at that size.

## Would one more measurement help?

We also tested the number of entries at the minimum. Its values are 2 for A and 1 for B. This separates the only conflicting group at this size. This is an exploratory check on the same data.

A group is resolved if no eligible pair within it still has different outcomes at equal values of the extra measurement. This test uses Python and applies only at the reported size.

## Scope and reproduction

Run `lean -DwarningAsError=true Proof.lean` with Lean 4.34.0 and `python3 check.py` with Python 3.12 and assertions enabled. Both use only standard libraries.

Lean checks the example inputs for matching measurements and the stated outcomes. The exhaustive size and gap results come from Python. The practical interpretation describes a mathematical model without experimental validation.

[Lorenz curve asymmetry and inequality measures](https://arxiv.org/abs/2108.03623) provides background. Distributional summaries can suppress tail information. These discrete examples concern a specified decision rule at fixed total. The precise combination of constraints, example and bounded search is offered for review. Priority remains open.

RahSwe requested the research. OpenAI Codex developed the examples, checks and draft. Text and figures use [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) and code uses [Apache 2.0](../LICENSE).
