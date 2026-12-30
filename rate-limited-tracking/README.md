# When a one-step controller falls behind

RahSwe · Unrefereed research note · Systems with memory

## Practical example in plain language

A motor engineer can replay commands through the maximum movement per tick before choosing an actuator. A feasible endpoint alone can hide a missed intermediate target.

## Study materials

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Exhaustive search](check.py) · [Search results](results.txt)

Actuators often have a maximum change per update. A test set based only on short request patterns can understate the error of this simple tracking rule.

![Absolute error — A 2, B 3. Each column is a reading of zero, one or two. Read left to right with no wraparound.](Figure.png)

Each column is a reading of zero, one or two. Read left to right with no wraparound.

## Result

With 9 slots, the two examples agree on every listed measurement. The outcome is 2 for A and 3 for B. The gap of 1 is the largest found at this size. The 19,683 configurations at this size form 19,339 groups with identical summaries. Only one group contains conflicting outcomes. The 9,801 smaller configurations in the stated range produced no qualifying pair.

The following measurements agree in both cases.

- First and last values
- Counts of all consecutive triples
- Sum of each reading times its zero-based position

## Absolute error

Start the output at zero. At each slot move it by at most one unit toward the requested value. Add the absolute differences between the new output and the request.

A produces 1, 0, 1, 2, 1, 2, 1, 0, 1. B produces 1, 0, 1, 1, 0, 1, 2, 1, 1. In B a second large rise near the start adds an error that the shared triple histogram does not locate.

## Inputs and search

    A   2, 0, 1, 2, 0, 2, 1, 0, 1
    B   2, 0, 2, 1, 0, 1, 2, 0, 1

Enumerate every length-n string over zero, one and two, starting at four slots. Each observed pair or triple is counted with multiplicity, including overlapping occurrences. A lag product at distance d sums x[i] times x[i+d] over valid indices.

The initial state is reset before each run. Counts of pairs and triples classify each type of ordered block separately. These measurements do not identify which occurrence of a block came first.

| Size | Cases | Summary groups | Groups with different outcomes | Largest gap |
|---:|---:|---:|---:|---:|
| 4 | 81 | 81 | 0 | 0 |
| 5 | 243 | 243 | 0 | 0 |
| 6 | 729 | 729 | 0 | 0 |
| 7 | 2187 | 2181 | 0 | 0 |
| 8 | 6561 | 6509 | 0 | 0 |
| 9 | 19683 | 19339 | 1 | 1 |

The script groups configurations by the complete listed summary. It compares eligible pairs within each group, stops at the first size with a difference and returns a pair attaining the largest absolute gap at that size.

## Would one more measurement help?

We also tested the time-weighted count of upward jumps of size two. Its values are 5 for A and 2 for B. This separates the only conflicting group at this size. This is an exploratory check on the same data.

A group is resolved if no eligible pair within it still has different outcomes at equal values of the extra measurement. This test uses Python and applies only at the reported size.

## Scope and reproduction

Run `lean -DwarningAsError=true Proof.lean` with Lean 4.34.0 and `python3 check.py` with Python 3.12 and assertions enabled. Both use only standard libraries.

Lean checks the example inputs for matching measurements and the stated outcomes. The exhaustive size and gap results come from Python. The practical interpretation describes a mathematical model without experimental validation.

[Surrogate data tests for nonlinearity](https://arxiv.org/abs/nlin/0110025) provides background. The related question is what a time series can retain under constraints on selected statistics. Here both sequences and their responses are deterministic. The precise combination of constraints, example and bounded search is offered for review. Priority remains open.

RahSwe requested the research. OpenAI Codex developed the examples, checks and draft. Text and figures use [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) and code uses [Apache 2.0](../LICENSE).
