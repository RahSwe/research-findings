# A lower peak can produce more overload

RahSwe · Unrefereed research note · Periodic signals

## Practical example in plain language

A utility can add the amount above a limit across each billing window before buying reserve capacity. A lower peak may still mean more total overload.

## Study materials

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Exhaustive search](check.py) · [Search results](results.txt)

A peak limit and a cumulative overload tariff rank these two schedules in opposite orders. A planner needs to specify which cost matters before comparing burst schedules.

![Total excess — A 6, B 8. Read clockwise from index zero at the top. Filled sites are ones. Windows wrap around.](Figure.png)

Read clockwise from index zero at the top. Filled sites are ones. Windows wrap around.

## Result

At period 12, the two examples agree on every listed measurement. The outcome is 6 for A and 8 for B. The gap of 2 is the largest found at this size. The 352 configurations at this size form 218 groups with identical summaries. Exactly 4 groups contain conflicting outcomes. The 426 smaller configurations in the stated range produced no qualifying pair.

The following measurements agree in both cases.

- Occupied pairs at every circular lag
- Counts of every three-slot word

## Total excess

In each five-slot window charge one unit for every event above two. Add the charges over the full period, counting overlapping windows separately.

A has two windows containing three and two containing four, giving six excess units. B has eight windows containing three and none containing four. The peak falls from four to three while the cumulative charge rises.

## Inputs and search

    A   0, 0, 0, 1, 1, 0, 0, 0, 1, 1, 1, 1
    B   0, 0, 0, 0, 1, 1, 1, 0, 0, 1, 1, 1

Enumerate binary words starting at length six. Keep the least rotation of each word. Rotations preserve the measurements and outcome. Exclude pairs related by reversing the ring and rotating it. A summary class counts as ambiguous only if two eligible members give different outcomes.

Repeating each displayed period the same number of times preserves the matching data. Every circular lag reduces modulo the original period, each local word occurs proportionally often and the gap list repeats. The outcome scales with the number of repetitions.

| Size | Cases | Summary groups | Groups with different outcomes | Largest gap |
|---:|---:|---:|---:|---:|
| 6 | 14 | 13 | 0 | 0 |
| 7 | 20 | 18 | 0 | 0 |
| 8 | 36 | 30 | 0 | 0 |
| 9 | 60 | 46 | 0 | 0 |
| 10 | 108 | 78 | 0 | 0 |
| 11 | 188 | 126 | 0 | 0 |
| 12 | 352 | 218 | 4 | 2 |

The script groups configurations by the complete listed summary. It compares eligible pairs within each group, stops at the first size with a difference and returns a pair attaining the largest absolute gap at that size.

## Would one more measurement help?

We also tested the highest event count in any five-slot window. Its values are 4 for A and 3 for B. At size 12, adding this measurement resolves 3 of the 4 originally ambiguous groups. This is an exploratory check on the same data.

A group is resolved if no eligible pair within it still has different outcomes at equal values of the extra measurement. This test uses Python and applies only at the reported size.

## Scope and reproduction

Run `lean -DwarningAsError=true Proof.lean` with Lean 4.34.0 and `python3 check.py` with Python 3.12 and assertions enabled. Both use only standard libraries.

Lean checks the example inputs for matching measurements and the stated outcomes. The exhaustive size and gap results come from Python. The practical interpretation describes a mathematical model without experimental validation.

[Crystallography and the structure of Z-related sets](https://myweb.fsu.edu/ccallender/z-relationhandout.pdf) provides background. The background is ambiguity in cyclic interval data. Here the additional constraints and the response of the displayed detector define the comparison. The precise combination of constraints, example and bounded search is offered for review. Priority remains open.

RahSwe requested the research. OpenAI Codex developed the examples, checks and draft. Text and figures use [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) and code uses [Apache 2.0](../LICENSE).
