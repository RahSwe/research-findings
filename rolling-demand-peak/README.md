# A six-slot surge hidden in four-slot data

RahSwe · Unrefereed research note · Periodic signals

## Practical example in plain language

A facilities team can check six-slot electricity demand before setting a peak limit. Four-slot reports alone may miss the longer surge.

## Study materials

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Exhaustive search](check.py) · [Search results](results.txt)

A device rated for four bursts per six slots accepts A and rejects B. A short-window log and a complete pair-correlation record would give the same input to the rating decision.

![Peak demand — A 4, B 5. Read clockwise from index zero at the top. Filled sites are ones. Windows wrap around.](Figure.png)

Read clockwise from index zero at the top. Filled sites are ones. Windows wrap around.

## Result

At period 14, the two examples agree on every listed measurement. The outcome is 4 for A and 5 for B. The gap of 1 is the largest found at this size. The 1,182 configurations at this size form 912 groups with identical summaries. Exactly 4 groups contain conflicting outcomes. The 1,410 smaller configurations in the stated range produced no qualifying pair.

The following measurements agree in both cases.

- Occupied pairs at every circular lag
- Counts of every four-slot word

## Peak demand

Take the largest number of active slots in any six consecutive positions, including windows across the join.

Both schedules contain seven active slots. In A five windows attain four and none exceeds it. In B the window starting at index eight contains five. The total load across all windows is 42 in each schedule because each pulse enters six windows.

## Inputs and search

    A   0, 0, 0, 0, 1, 0, 1, 1, 0, 0, 1, 1, 1, 1
    B   0, 0, 0, 0, 1, 1, 0, 0, 1, 0, 1, 1, 1, 1

Enumerate binary words starting at length six. Keep the least rotation of each word. Rotations preserve the measurements and outcome. Exclude pairs related by reversing the ring and rotating it. A summary class counts as ambiguous only if two eligible members give different outcomes.

Repeating each displayed period the same number of times preserves the matching data. Every circular lag reduces modulo the original period, each local word occurs proportionally often and the gap list repeats. The outcome is unchanged because each copy has the same local evolution or window extrema.

| Size | Cases | Summary groups | Groups with different outcomes | Largest gap |
|---:|---:|---:|---:|---:|
| 6 | 14 | 14 | 0 | 0 |
| 7 | 20 | 20 | 0 | 0 |
| 8 | 36 | 34 | 0 | 0 |
| 9 | 60 | 54 | 0 | 0 |
| 10 | 108 | 94 | 0 | 0 |
| 11 | 188 | 158 | 0 | 0 |
| 12 | 352 | 283 | 0 | 0 |
| 13 | 632 | 502 | 0 | 0 |
| 14 | 1182 | 912 | 4 | 1 |

The script groups configurations by the complete listed summary. It compares eligible pairs within each group, stops at the first size with a difference and returns a pair attaining the largest absolute gap at that size.

## Would one more measurement help?

We also tested the largest count in five consecutive slots. Its values are 4 for A and 4 for B. At size 14, adding this measurement resolves 0 of the 4 originally ambiguous groups. This is an exploratory check on the same data.

A group is resolved if no eligible pair within it still has different outcomes at equal values of the extra measurement. This test uses Python and applies only at the reported size.

## Scope and reproduction

Run `lean -DwarningAsError=true Proof.lean` with Lean 4.34.0 and `python3 check.py` with Python 3.12 and assertions enabled. Both use only standard libraries.

Lean checks the example inputs for matching measurements and the stated outcomes. The exhaustive size and gap results come from Python. The practical interpretation describes a mathematical model without experimental validation.

[Crystallography and the structure of Z-related sets](https://myweb.fsu.edu/ccallender/z-relationhandout.pdf) provides background. The background is ambiguity in cyclic interval data. Here the additional constraints and the response of the displayed detector define the comparison. The precise combination of constraints, example and bounded search is offered for review. Priority remains open.

RahSwe requested the research. OpenAI Codex developed the examples, checks and draft. Text and figures use [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) and code uses [Apache 2.0](../LICENSE).
