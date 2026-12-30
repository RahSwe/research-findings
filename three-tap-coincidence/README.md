# Three timed signals can coincide only in one record

RahSwe · Unrefereed research note · Periodic signals

## Practical example in plain language

An electronics team can check simultaneous activity at three delays before tuning a coincidence trigger. Two-channel correlations can miss a trigger event.

## Study materials

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Exhaustive search](check.py) · [Search results](results.txt)

A trigger that listens at three delays can fire even when each delay pair looks ordinary. Testing a coincidence circuit requires traces that preserve the alignment of all three taps.

![Coincidences — A 0, B 1. Read clockwise from index zero at the top. Filled sites are ones. Windows wrap around.](Figure.png)

Read clockwise from index zero at the top. Filled sites are ones. Windows wrap around.

## Result

At period 12, the two examples agree on every listed measurement. The outcome is 0 for A and 1 for B. The gap of 1 is the largest found at this size. The 352 configurations at this size form 316 groups with identical summaries. Only one group contains conflicting outcomes. The 426 smaller configurations in the stated range produced no qualifying pair.

The following measurements agree in both cases.

- Occupied pairs at every circular lag
- Sorted forward distances between successive events
- Counts of every five-slot word

## Coincidences

Count starting positions i with events at i, i+1 and i+5. Intervening positions can take either value.

In B the events at indices 4, 5 and 9 trigger the detector. No start in A meets all three conditions. A five-slot word can contain the first two required events but cannot contain the last one at the same time.

## Inputs and search

    A   0, 0, 1, 0, 1, 1, 0, 1, 0, 0, 1, 1
    B   0, 0, 1, 0, 1, 1, 0, 0, 1, 1, 0, 1

Enumerate binary words starting at length six. Keep the least rotation of each word. Rotations preserve the measurements and outcome. Exclude pairs related by reversing the ring and rotating it. A summary class counts as ambiguous only if two eligible members give different outcomes.

Repeating each displayed period the same number of times preserves the matching data. Every circular lag reduces modulo the original period, each local word occurs proportionally often and the gap list repeats. The outcome scales with the number of repetitions.

| Size | Cases | Summary groups | Groups with different outcomes | Largest gap |
|---:|---:|---:|---:|---:|
| 6 | 14 | 14 | 0 | 0 |
| 7 | 20 | 20 | 0 | 0 |
| 8 | 36 | 36 | 0 | 0 |
| 9 | 60 | 58 | 0 | 0 |
| 10 | 108 | 102 | 0 | 0 |
| 11 | 188 | 174 | 0 | 0 |
| 12 | 352 | 316 | 1 | 1 |

The script groups configurations by the complete listed summary. It compares eligible pairs within each group, stops at the first size with a difference and returns a pair attaining the largest absolute gap at that size.

## Would one more measurement help?

We also tested the count of events at offsets zero, two and five. Its values are 2 for A and 1 for B. This separates the only conflicting group at this size. This is an exploratory check on the same data.

A group is resolved if no eligible pair within it still has different outcomes at equal values of the extra measurement. This test uses Python and applies only at the reported size.

## Scope and reproduction

Run `lean -DwarningAsError=true Proof.lean` with Lean 4.34.0 and `python3 check.py` with Python 3.12 and assertions enabled. Both use only standard libraries.

Lean checks the example inputs for matching measurements and the stated outcomes. The exhaustive size and gap results come from Python. The practical interpretation describes a mathematical model without experimental validation.

[Crystallography and the structure of Z-related sets](https://myweb.fsu.edu/ccallender/z-relationhandout.pdf) provides background. The background is ambiguity in cyclic interval data. Here the additional constraints and the response of the displayed detector define the comparison. The precise combination of constraints, example and bounded search is offered for review. Priority remains open.

RahSwe requested the research. OpenAI Codex developed the examples, checks and draft. Text and figures use [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) and code uses [Apache 2.0](../LICENSE).
