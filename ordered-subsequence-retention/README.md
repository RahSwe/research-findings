# How many items can stay in order?

RahSwe · Unrefereed research note · Ordering and routing

## Practical example in plain language

During a warehouse relayout, find the longest sequence of pallets already in the right relative order. Leave those pallets in place to reduce moves.

## Study materials

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Exhaustive search](check.py) · [Search results](results.txt)

If items outside a sorted subsequence must be moved and reinserted, the minimum number moved drops from four to three. Every triple pattern count and every downward step location stays fixed.

![Retained items — A 3, B 4. The line follows successive values. Both axes start at zero. Each value occurs exactly once.](Figure.png)

The line follows successive values. Both axes start at zero. Each value occurs exactly once.

## Result

At length 7, the two examples agree on every listed measurement. The outcome is 3 for A and 4 for B. The gap of 1 is the largest found at this size. The 5,040 configurations at this size form 5,016 groups with identical summaries. Exactly 4 groups contain conflicting outcomes. The 864 smaller configurations in the stated range produced no qualifying pair.

The following measurements agree in both cases.

- Counts of the six relative orders of all index triples
- Positions of adjacent decreases

## Retained items

Select a longest strictly increasing subsequence, keeping original order and allowing gaps. Compute the maximum length by testing subsequences or by extending a best subsequence ending at a smaller earlier item.

A retains 2, 5, 6. B retains 1, 3, 4, 6. The best lengths ending at each position are 1, 2, 1, 2, 2, 3, 2 and 1, 2, 2, 3, 1, 4, 2. Their maxima certify that neither selection can be enlarged.

## Inputs and search

    A   2, 5, 0, 4, 3, 6, 1
    B   1, 5, 3, 4, 0, 6, 2

Enumerate all permutations of the integers from zero through n−1 for each n starting at four. Triples, when used, need not be consecutive. Encode their relative order by ranking the three values within the triple.

An inversion is a larger entry before a smaller one. Summary counts over unordered position sets always use the original order of positions when evaluating a pattern.

| Size | Cases | Summary groups | Groups with different outcomes | Largest gap |
|---:|---:|---:|---:|---:|
| 4 | 24 | 24 | 0 | 0 |
| 5 | 120 | 120 | 0 | 0 |
| 6 | 720 | 720 | 0 | 0 |
| 7 | 5040 | 5016 | 4 | 1 |

The script groups configurations by the complete listed summary. It compares eligible pairs within each group, stops at the first size with a difference and returns a pair attaining the largest absolute gap at that size.

## Would one more measurement help?

We also tested the length of the longest consecutive increasing run. Its values are 2 for A and 2 for B. At size 7, adding this measurement resolves 0 of the 4 originally ambiguous groups. This is an exploratory check on the same data.

A group is resolved if no eligible pair within it still has different outcomes at equal values of the extra measurement. This test uses Python and applies only at the reported size.

## Scope and reproduction

Run `lean -DwarningAsError=true Proof.lean` with Lean 4.34.0 and `python3 check.py` with Python 3.12 and assertions enabled. Both use only standard libraries.

Lean checks the example inputs for matching measurements and the stated outcomes. The exhaustive size and gap results come from Python. The practical interpretation describes a mathematical model without experimental validation.

[Patterns in Random Permutations](https://arxiv.org/abs/1811.07883) provides background. Relative-order statistics are standard. This finite search asks which operational cost can still vary after the listed statistics are fixed. The precise combination of constraints, example and bounded search is offered for review. Priority remains open.

RahSwe requested the research. OpenAI Codex developed the examples, checks and draft. Text and figures use [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) and code uses [Apache 2.0](../LICENSE).
