# One sorting pass leaves different disorder

RahSwe · Unrefereed research note · Ordering and routing

## Practical example in plain language

A conveyor operator can simulate one pass through a stack buffer before assigning a second sorting pass. Similar input disorder can leave different cleanup work.

## Study materials

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Exhaustive search](check.py) · [Search results](results.txt)

A last-in-first-out holding lane can reduce disorder without finishing a sort. Each remaining inversion costs one adjacent swap in a final cleanup pass.

![Residual inversions — A 1, B 2. The line follows successive values. Both axes start at zero. Each value occurs exactly once.](Figure.png)

The line follows successive values. Both axes start at zero. Each value occurs exactly once.

## Result

At length 5, the two examples agree on every listed measurement. The outcome is 1 for A and 2 for B. The gap of 1 is the largest found at this size. The 120 configurations at this size form 119 groups with identical summaries. Only one group contains conflicting outcomes. The 24 smaller configurations in the stated range produced no qualifying pair.

The following measurements agree in both cases.

- Counts of the six relative orders of all index triples
- Sorted absolute changes between consecutive values

## Residual inversions

Read the input left to right. Before pushing each entry, pop all smaller top entries into the output. Empty the stack at the end. Count out-of-order pairs in the output.

A produces 1, 0, 2, 3, 4. Only the leading pair is reversed. B produces 0, 2, 3, 1, 4, placing both 2 and 3 before 1. Thus the same local jump sizes leave different repair work after one pass.

## Inputs and search

    A   1, 4, 2, 0, 3
    B   3, 0, 2, 4, 1

Enumerate all permutations of the integers from zero through n−1 for each n starting at four. Triples, when used, need not be consecutive. Encode their relative order by ranking the three values within the triple.

An inversion is a larger entry before a smaller one. Summary counts over unordered position sets always use the original order of positions when evaluating a pattern.

| Size | Cases | Summary groups | Groups with different outcomes | Largest gap |
|---:|---:|---:|---:|---:|
| 4 | 24 | 23 | 0 | 0 |
| 5 | 120 | 119 | 1 | 1 |

The script groups configurations by the complete listed summary. It compares eligible pairs within each group, stops at the first size with a difference and returns a pair attaining the largest absolute gap at that size.

## Would one more measurement help?

We also tested the position of the largest entry. Its values are 1 for A and 3 for B. This separates the only conflicting group at this size. This is an exploratory check on the same data.

A group is resolved if no eligible pair within it still has different outcomes at equal values of the extra measurement. This test uses Python and applies only at the reported size.

## Scope and reproduction

Run `lean -DwarningAsError=true Proof.lean` with Lean 4.34.0 and `python3 check.py` with Python 3.12 and assertions enabled. Both use only standard libraries.

Lean checks the example inputs for matching measurements and the stated outcomes. The exhaustive size and gap results come from Python. The practical interpretation describes a mathematical model without experimental validation.

[Stack Sorting with Increasing and Decreasing Stacks](https://arxiv.org/abs/1910.03578) provides background. Stack sorting has several conventions. This note uses only the single deterministic pass defined on page one. The precise combination of constraints, example and bounded search is offered for review. Priority remains open.

RahSwe requested the research. OpenAI Codex developed the examples, checks and draft. Text and figures use [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) and code uses [Apache 2.0](../LICENSE).
