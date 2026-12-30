# Equal movement distances can require two extra swaps

RahSwe · Unrefereed research note · Ordering and routing

## Practical example in plain language

A storage operator can decompose a misplaced block order into cycles before reserving maintenance time. Equal travel distances can require different numbers of exchanges.

## Study materials

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Exhaustive search](check.py) · [Search results](results.txt)

When rearranging numbered trays by pair exchanges, a histogram of travel distances misses whether errors form many short loops or a single long one.

![Minimum swaps — A 4, B 6. The line follows successive values. Both axes start at zero. Each value occurs exactly once.](Figure.png)

The line follows successive values. Both axes start at zero. Each value occurs exactly once.

## Result

At length 7, the two examples agree on every listed measurement. The outcome is 4 for A and 6 for B. The gap of 2 is the largest found at this size. The 5,040 configurations at this size form 4,521 groups with identical summaries. Exactly 12 groups contain conflicting outcomes. The 864 smaller configurations in the stated range produced no qualifying pair.

The following measurements agree in both cases.

- Counts of the six relative orders of all index triples
- Sorted absolute differences between positions and values

## Minimum swaps

Allow any two positions to exchange contents. Read the permutation as a map from position to value. The minimum swap count is length minus the number of disjoint cycles, including fixed points.

A splits into cycles of lengths 2, 2 and 3. B forms one cycle of length 7. A swap can increase the cycle count by at most one, and swapping within a nontrivial cycle can split off a fixed point. This proves both optimal costs.

## Inputs and search

    A   2, 5, 0, 4, 6, 1, 3
    B   2, 3, 6, 0, 5, 1, 4

Enumerate all permutations of the integers from zero through n−1 for each n starting at four. Triples, when used, need not be consecutive. Encode their relative order by ranking the three values within the triple.

An inversion is a larger entry before a smaller one. Summary counts over unordered position sets always use the original order of positions when evaluating a pattern.

| Size | Cases | Summary groups | Groups with different outcomes | Largest gap |
|---:|---:|---:|---:|---:|
| 4 | 24 | 23 | 0 | 0 |
| 5 | 120 | 111 | 0 | 0 |
| 6 | 720 | 657 | 0 | 0 |
| 7 | 5040 | 4521 | 12 | 2 |

The script groups configurations by the complete listed summary. It compares eligible pairs within each group, stops at the first size with a difference and returns a pair attaining the largest absolute gap at that size.

## Would one more measurement help?

We also tested the number of disjoint two-cycles. Its values are 2 for A and 0 for B. At size 7, adding this measurement resolves 12 of the 12 originally ambiguous groups. This is an exploratory check on the same data.

A group is resolved if no eligible pair within it still has different outcomes at equal values of the extra measurement. This test uses Python and applies only at the reported size.

## Scope and reproduction

Run `lean -DwarningAsError=true Proof.lean` with Lean 4.34.0 and `python3 check.py` with Python 3.12 and assertions enabled. Both use only standard libraries.

Lean checks the example inputs for matching measurements and the stated outcomes. The exhaustive size and gap results come from Python. The practical interpretation describes a mathematical model without experimental validation.

[Patterns in Random Permutations](https://arxiv.org/abs/1811.07883) provides background. Relative-order statistics are standard. This finite search asks which operational cost can still vary after the listed statistics are fixed. The precise combination of constraints, example and bounded search is offered for review. Priority remains open.

RahSwe requested the research. OpenAI Codex developed the examples, checks and draft. Text and figures use [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) and code uses [Apache 2.0](../LICENSE).
