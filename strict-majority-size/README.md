# Equal concentration can hide a two-member majority

RahSwe · Unrefereed research note · Allocation and inequality

## Practical example in plain language

A voting platform can add the largest holdings in order until they exceed half before reporting how many voters could control a decision. A concentration score can miss this count.

## Study materials

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Exhaustive search](check.py) · [Search results](results.txt)

A board deciding whether two members can form a majority needs more information than the Gini coefficient and squared shares. This model assumes freely combinable votes and a strict majority rule.

![Smallest majority — A 2, B 3. Bars show amounts in descending order. Both panels use the same scale. Labels below are positions.](Figure.png)

Bars show amounts in descending order. Both panels use the same scale. Labels below are positions.

## Result

At total 15, the two examples agree on every listed measurement. The outcome is 2 for A and 3 for B. The gap of 1 is the largest found at this size. The 176 configurations at this size form 174 groups with identical summaries. Only one group contains conflicting outcomes. The 506 smaller configurations in the stated range produced no qualifying pair.

The following measurements agree in both cases.

- Number of entries
- Minimum and maximum
- Sum of squares
- Sum of absolute differences over unordered pairs

## Smallest majority

Sort holdings from largest to smallest. Count the fewest holders whose combined stake strictly exceeds half the total.

The top two holdings in A sum to eight out of fifteen. In B no pair can exceed seven. Three holders suffice because the largest three sum to ten. Taking the largest holdings maximizes the total at each fixed coalition size.

## Inputs and search

    A   4, 4, 2, 2, 2, 1
    B   4, 3, 3, 3, 1, 1

At each total from two upward, enumerate all positive integer partitions. Choose the next part between one and the smaller of the remaining total and the previous part. This gives one representative of every unordered allocation.

The total is fixed within each comparison. Matching the number of entries and sum of squares then fixes the mean and variance. Dividing the common pair-difference sum by the product of the count and total gives the same Gini coefficient.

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
| 15 | 176 | 174 | 1 | 1 |

The script groups configurations by the complete listed summary. It compares eligible pairs within each group, stops at the first size with a difference and returns a pair attaining the largest absolute gap at that size.

## Would one more measurement help?

We also tested the number of holders tied for the largest stake. Its values are 2 for A and 1 for B. This separates the only conflicting group at this size. This is an exploratory check on the same data.

A group is resolved if no eligible pair within it still has different outcomes at equal values of the extra measurement. This test uses Python and applies only at the reported size.

## Scope and reproduction

Run `lean -DwarningAsError=true Proof.lean` with Lean 4.34.0 and `python3 check.py` with Python 3.12 and assertions enabled. Both use only standard libraries.

Lean checks the example inputs for matching measurements and the stated outcomes. The exhaustive size and gap results come from Python. The practical interpretation describes a mathematical model without experimental validation.

[Lorenz curve asymmetry and inequality measures](https://arxiv.org/abs/2108.03623) provides background. Distributional summaries can suppress tail information. These discrete examples concern a specified decision rule at fixed total. The precise combination of constraints, example and bounded search is offered for review. Priority remains open.

RahSwe requested the research. OpenAI Codex developed the examples, checks and draft. Text and figures use [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) and code uses [Apache 2.0](../LICENSE).
