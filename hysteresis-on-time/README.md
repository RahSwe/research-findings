# How long does a switch remember a pulse?

RahSwe · Unrefereed research note · Systems with memory

## Practical example in plain language

A cooling controller can replay a sensor trace through its actual on and off thresholds before estimating fan hours. The order of readings changes how long the switch stays on.

## Study materials

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Exhaustive search](check.py) · [Search results](results.txt)

A device with separate switching thresholds can spend an extra slot drawing power even when two records match in pair statistics and time-weighted input.

![Active slots — A 3, B 4. Each column is a reading of zero, one or two. Read left to right with no wraparound.](Figure.png)

Each column is a reading of zero, one or two. Read left to right with no wraparound.

## Result

With 8 slots, the two examples agree on every listed measurement. The outcome is 3 for A and 4 for B. The gap of 1 is the largest found at this size. The 6,561 configurations at this size form 6,551 groups with identical summaries. Exactly 2 groups contain conflicting outcomes. The 3,240 smaller configurations in the stated range produced no qualifying pair.

The following measurements agree in both cases.

- First and last values
- Counts of all ordered adjacent pairs
- Sums of products at every lag without wraparound
- First two readings
- Sum of each reading times its zero-based position

## Active slots

An initially off relay switches on at level two, switches off at zero and retains its previous state at one. Count slots in which it is on after updating.

The state sequences are 00010011 and 00100111. A middle level has no fixed contribution to the count. Its effect depends on whether the previous decisive reading was high or low.

## Inputs and search

    A   0, 1, 1, 2, 0, 0, 2, 1
    B   0, 1, 2, 0, 0, 2, 1, 1

Enumerate every length-n string over zero, one and two, starting at four slots. Each observed pair or triple is counted with multiplicity, including overlapping occurrences. A lag product at distance d sums x[i] times x[i+d] over valid indices.

The initial state is reset before each run. Counts of pairs and triples classify each type of ordered block separately. These measurements do not identify which occurrence of a block came first.

| Size | Cases | Summary groups | Groups with different outcomes | Largest gap |
|---:|---:|---:|---:|---:|
| 4 | 81 | 81 | 0 | 0 |
| 5 | 243 | 243 | 0 | 0 |
| 6 | 729 | 729 | 0 | 0 |
| 7 | 2187 | 2187 | 0 | 0 |
| 8 | 6561 | 6551 | 2 | 1 |

The script groups configurations by the complete listed summary. It compares eligible pairs within each group, stops at the first size with a difference and returns a pair attaining the largest absolute gap at that size.

## Would one more measurement help?

We also tested the number of times two is followed immediately by two ones. Its values are 0 for A and 1 for B. At size 8, adding this measurement resolves 2 of the 2 originally ambiguous groups. This is an exploratory check on the same data.

A group is resolved if no eligible pair within it still has different outcomes at equal values of the extra measurement. This test uses Python and applies only at the reported size.

## Scope and reproduction

Run `lean -DwarningAsError=true Proof.lean` with Lean 4.34.0 and `python3 check.py` with Python 3.12 and assertions enabled. Both use only standard libraries.

Lean checks the example inputs for matching measurements and the stated outcomes. The exhaustive size and gap results come from Python. The practical interpretation describes a mathematical model without experimental validation.

[Surrogate data tests for nonlinearity](https://arxiv.org/abs/nlin/0110025) provides background. The related question is what a time series can retain under constraints on selected statistics. Here both sequences and their responses are deterministic. The precise combination of constraints, example and bounded search is offered for review. Priority remains open.

RahSwe requested the research. OpenAI Codex developed the examples, checks and draft. Text and figures use [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) and code uses [Apache 2.0](../LICENSE).
