# The first and last readings miss a record update

RahSwe · Unrefereed research note · Ordering and routing

## Practical example in plain language

A telemetry service can count every new peak in a trace before sizing a database that writes on record highs. First and last readings miss intermediate writes.

## Study materials

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Exhaustive search](check.py) · [Search results](results.txt)

A logger that writes only new records performs two writes on A and three on B. Triple counts summarize relative order without revealing when the running record becomes final.

![New maxima — A 2, B 3. The line follows successive values. Both axes start at zero. Each value occurs exactly once.](Figure.png)

The line follows successive values. Both axes start at zero. Each value occurs exactly once.

## Result

At length 7, the two examples agree on every listed measurement. The outcome is 2 for A and 3 for B. The gap of 1 is the largest found at this size. The 5,040 configurations at this size form 4,936 groups with identical summaries. Exactly 3 groups contain conflicting outcomes. The 864 smaller configurations in the stated range produced no qualifying pair.

The following measurements agree in both cases.

- Counts of the six relative orders of all index triples
- First and last values

## New maxima

Scan left to right and count the first entry and each later entry exceeding all its predecessors.

A updates the stored maximum at values 0 and 6. B first visits 0 and 5 before reaching 6. The same ordered triples occur equally often in both records, but they begin at different positions relative to the running maximum.

## Inputs and search

    A   0, 6, 3, 5, 4, 1, 2
    B   0, 5, 6, 4, 1, 3, 2

Enumerate all permutations of the integers from zero through n−1 for each n starting at four. Triples, when used, need not be consecutive. Encode their relative order by ranking the three values within the triple.

An inversion is a larger entry before a smaller one. Summary counts over unordered position sets always use the original order of positions when evaluating a pattern.

| Size | Cases | Summary groups | Groups with different outcomes | Largest gap |
|---:|---:|---:|---:|---:|
| 4 | 24 | 24 | 0 | 0 |
| 5 | 120 | 120 | 0 | 0 |
| 6 | 720 | 714 | 0 | 0 |
| 7 | 5040 | 4936 | 3 | 1 |

The script groups configurations by the complete listed summary. It compares eligible pairs within each group, stops at the first size with a difference and returns a pair attaining the largest absolute gap at that size.

## Would one more measurement help?

We also tested the position of the largest entry. Its values are 1 for A and 2 for B. At size 7, adding this measurement resolves 2 of the 3 originally ambiguous groups. This is an exploratory check on the same data.

A group is resolved if no eligible pair within it still has different outcomes at equal values of the extra measurement. This test uses Python and applies only at the reported size.

## Scope and reproduction

Run `lean -DwarningAsError=true Proof.lean` with Lean 4.34.0 and `python3 check.py` with Python 3.12 and assertions enabled. Both use only standard libraries.

Lean checks the example inputs for matching measurements and the stated outcomes. The exhaustive size and gap results come from Python. The practical interpretation describes a mathematical model without experimental validation.

[Patterns in Random Permutations](https://arxiv.org/abs/1811.07883) provides background. Relative-order statistics are standard. This finite search asks which operational cost can still vary after the listed statistics are fixed. The precise combination of constraints, example and bounded search is offered for review. Priority remains open.

RahSwe requested the research. OpenAI Codex developed the examples, checks and draft. Text and figures use [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) and code uses [Apache 2.0](../LICENSE).
