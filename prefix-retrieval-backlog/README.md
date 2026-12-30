# A hidden cost of retrieving items in order

RahSwe · Unrefereed research note · Ordering and routing

## Practical example in plain language

A picking team can simulate the retrieval order before choosing the size of its temporary holding area. Items arriving early may wait behind a missing item.

## Study materials

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Exhaustive search](check.py) · [Search results](results.txt)

An ordered retrieval system can have the same total disorder by standard rank statistics but need four extra units of cumulative holding at delivery milestones. This cost samples milestones rather than elapsed clock time.

![Cumulative extras — A 7, B 11. The line follows successive values. Both axes start at zero. Each value occurs exactly once.](Figure.png)

The line follows successive values. Both axes start at zero. Each value occurs exactly once.

## Result

At length 6, the two examples agree on every listed measurement. The outcome is 7 for A and 11 for B. The gap of 4 is the largest found at this size. The 720 configurations at this size form 710 groups with identical summaries. Exactly 8 groups contain conflicting outcomes. The 144 smaller configurations in the stated range produced no qualifying pair.

The following measurements agree in both cases.

- Total number of inverted pairs
- Sorted absolute differences between positions and values
- Positions of adjacent decreases
- First and last values

## Cumulative extras

Let x[i] be the arrival position of item i. Read until all items from zero through i have arrived. Count extra items already read at each milestone and sum over i.

For a milestone i the extra count is the largest position seen through i minus i. A gives 1, 2, 1, 2, 1, 0. B gives 1, 4, 3, 2, 1, 0. A late position for item one affects several successive milestones.

## Inputs and search

    A   1, 3, 2, 5, 0, 4
    B   1, 5, 0, 3, 2, 4

Enumerate all permutations of the integers from zero through n−1 for each n starting at four. Triples, when used, need not be consecutive. Encode their relative order by ranking the three values within the triple.

An inversion is a larger entry before a smaller one. Summary counts over unordered position sets always use the original order of positions when evaluating a pattern.

| Size | Cases | Summary groups | Groups with different outcomes | Largest gap |
|---:|---:|---:|---:|---:|
| 4 | 24 | 24 | 0 | 0 |
| 5 | 120 | 120 | 0 | 0 |
| 6 | 720 | 710 | 8 | 4 |

The script groups configurations by the complete listed summary. It compares eligible pairs within each group, stops at the first size with a difference and returns a pair attaining the largest absolute gap at that size.

## Would one more measurement help?

We also tested the largest excess of a position value over its index. Its values are 2 for A and 4 for B. At size 6, adding this measurement resolves 6 of the 8 originally ambiguous groups. This is an exploratory check on the same data.

A group is resolved if no eligible pair within it still has different outcomes at equal values of the extra measurement. This test uses Python and applies only at the reported size.

## Scope and reproduction

Run `lean -DwarningAsError=true Proof.lean` with Lean 4.34.0 and `python3 check.py` with Python 3.12 and assertions enabled. Both use only standard libraries.

Lean checks the example inputs for matching measurements and the stated outcomes. The exhaustive size and gap results come from Python. The practical interpretation describes a mathematical model without experimental validation.

[Patterns in Random Permutations](https://arxiv.org/abs/1811.07883) provides background. Relative-order statistics are standard. This finite search asks which operational cost can still vary after the listed statistics are fixed. The precise combination of constraints, example and bounded search is offered for review. Priority remains open.

RahSwe requested the research. OpenAI Codex developed the examples, checks and draft. Text and figures use [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) and code uses [Apache 2.0](../LICENSE).
