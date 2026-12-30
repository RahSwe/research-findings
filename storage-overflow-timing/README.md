# The same input statistics can hide a spill

RahSwe · Unrefereed research note · Systems with memory

## Practical example in plain language

A storage manager can replay inflow against available capacity before deciding when to release water. Identical input summaries can hide a spill.

## Study materials

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Exhaustive search](check.py) · [Search results](results.txt)

A small buffer can absorb every arrival in one schedule and overflow in the other. The order of withdrawal and clipping matters to this result.

![Discarded units — A 0, B 1. Each column is a reading of zero, one or two. Read left to right with no wraparound.](Figure.png)

Each column is a reading of zero, one or two. Read left to right with no wraparound.

## Result

With 8 slots, the two examples agree on every listed measurement. The outcome is 0 for A and 1 for B. The gap of 1 is the largest found at this size. The 6,561 configurations at this size form 5,336 groups with identical summaries. Exactly 14 groups contain conflicting outcomes. The 3,240 smaller configurations in the stated range produced no qualifying pair.

The following measurements agree in both cases.

- First and last values
- Counts of all ordered adjacent pairs
- Sum of each reading times its zero-based position

## Discarded units

Begin with empty storage. Add the input, withdraw up to one unit, then keep at most two. Add the discarded excess across slots.

A stores 0, 1, 2, 1, 0, 0, 1, 2 and loses nothing. B stores 0, 0, 1, 2, 2, 1, 0, 1. Its third consecutive two-unit input arrives when storage is full and one unit is discarded.

## Inputs and search

    A   0, 2, 2, 0, 0, 0, 2, 2
    B   0, 0, 2, 2, 2, 0, 0, 2

Enumerate every length-n string over zero, one and two, starting at four slots. Each observed pair or triple is counted with multiplicity, including overlapping occurrences. A lag product at distance d sums x[i] times x[i+d] over valid indices.

The initial state is reset before each run. Counts of pairs and triples classify each type of ordered block separately. These measurements do not identify which occurrence of a block came first.

| Size | Cases | Summary groups | Groups with different outcomes | Largest gap |
|---:|---:|---:|---:|---:|
| 4 | 81 | 81 | 0 | 0 |
| 5 | 243 | 239 | 0 | 0 |
| 6 | 729 | 693 | 0 | 0 |
| 7 | 2187 | 1958 | 0 | 0 |
| 8 | 6561 | 5336 | 14 | 1 |

The script groups configurations by the complete listed summary. It compares eligible pairs within each group, stops at the first size with a difference and returns a pair attaining the largest absolute gap at that size.

## Would one more measurement help?

We also tested the longest run of level two. Its values are 2 for A and 3 for B. At size 8, adding this measurement resolves 4 of the 14 originally ambiguous groups. This is an exploratory check on the same data.

A group is resolved if no eligible pair within it still has different outcomes at equal values of the extra measurement. This test uses Python and applies only at the reported size.

## Scope and reproduction

Run `lean -DwarningAsError=true Proof.lean` with Lean 4.34.0 and `python3 check.py` with Python 3.12 and assertions enabled. Both use only standard libraries.

Lean checks the example inputs for matching measurements and the stated outcomes. The exhaustive size and gap results come from Python. The practical interpretation describes a mathematical model without experimental validation.

[Surrogate data tests for nonlinearity](https://arxiv.org/abs/nlin/0110025) provides background. The related question is what a time series can retain under constraints on selected statistics. Here both sequences and their responses are deterministic. The precise combination of constraints, example and bounded search is offered for review. Priority remains open.

RahSwe requested the research. OpenAI Codex developed the examples, checks and draft. Text and figures use [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) and code uses [Apache 2.0](../LICENSE).
