# Identical jumps can double the busiest crossing

RahSwe · Unrefereed research note · Ordering and routing

## Practical example in plain language

A chip designer can count wires crossing each channel before routing a board. Equal wire-length statistics can hide twice the demand at one crossing.

## Study materials

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Exhaustive search](check.py) · [Search results](results.txt)

A line of workstations can need twice the simultaneous rightward capacity across one link under otherwise similar routing statistics. This measures a static demand across cuts and ignores transmission times.

![Peak crossings — A 1, B 2. The line follows successive values. Both axes start at zero. Each value occurs exactly once.](Figure.png)

The line follows successive values. Both axes start at zero. Each value occurs exactly once.

## Result

At length 6, the two examples agree on every listed measurement. The outcome is 1 for A and 2 for B. The gap of 1 is the largest found at this size. The 720 configurations at this size form 626 groups with identical summaries. Exactly 14 groups contain conflicting outcomes. The 144 smaller configurations in the stated range produced no qualifying pair.

The following measurements agree in both cases.

- Total number of inverted pairs
- Sorted absolute changes between consecutive values
- First and last values

## Peak crossings

Position i sends one item to destination x[i]. For each cut after j count origins at or left of j with destination greater than j. Take the largest count over all cuts.

In A one item crosses each interior cut to the right. In B two items cross after index two, from origins one and two. Because every destination appears once, the same count crosses back at each cut.

## Inputs and search

    A   1, 4, 2, 3, 5, 0
    B   1, 3, 4, 2, 5, 0

Enumerate all permutations of the integers from zero through n−1 for each n starting at four. Triples, when used, need not be consecutive. Encode their relative order by ranking the three values within the triple.

An inversion is a larger entry before a smaller one. Summary counts over unordered position sets always use the original order of positions when evaluating a pattern.

| Size | Cases | Summary groups | Groups with different outcomes | Largest gap |
|---:|---:|---:|---:|---:|
| 4 | 24 | 24 | 0 | 0 |
| 5 | 120 | 108 | 0 | 0 |
| 6 | 720 | 626 | 14 | 1 |

The script groups configurations by the complete listed summary. It compares eligible pairs within each group, stops at the first size with a difference and returns a pair attaining the largest absolute gap at that size.

## Would one more measurement help?

We also tested the sum of absolute displacements. Its values are 10 for A and 12 for B. At size 6, adding this measurement resolves 14 of the 14 originally ambiguous groups. This is an exploratory check on the same data.

A group is resolved if no eligible pair within it still has different outcomes at equal values of the extra measurement. This test uses Python and applies only at the reported size.

## Scope and reproduction

Run `lean -DwarningAsError=true Proof.lean` with Lean 4.34.0 and `python3 check.py` with Python 3.12 and assertions enabled. Both use only standard libraries.

Lean checks the example inputs for matching measurements and the stated outcomes. The exhaustive size and gap results come from Python. The practical interpretation describes a mathematical model without experimental validation.

[Patterns in Random Permutations](https://arxiv.org/abs/1811.07883) provides background. Relative-order statistics are standard. This finite search asks which operational cost can still vary after the listed statistics are fixed. The precise combination of constraints, example and bounded search is offered for review. Priority remains open.

RahSwe requested the research. OpenAI Codex developed the examples, checks and draft. Text and figures use [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) and code uses [Apache 2.0](../LICENSE).
