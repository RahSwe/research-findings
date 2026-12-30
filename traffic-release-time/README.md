# How long until the last blockage clears?

RahSwe · Unrefereed research note · Periodic signals

## Practical example in plain language

A road operator can replay the order of arriving vehicles before scheduling a lane reopening. The last blockage can clear later despite similar traffic summaries.

## Study materials

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Exhaustive search](check.py) · [Search results](results.txt)

A controller that reads only short traffic patterns and vehicle spacings can release a second wave too early. The example uses a deterministic single lane with no braking noise.

![Steps to free flow — A 2, B 3. Read clockwise from index zero at the top. Filled sites are ones. Windows wrap around.](Figure.png)

Read clockwise from index zero at the top. Filled sites are ones. Windows wrap around.

## Result

At period 14, the two examples agree on every listed measurement. The outcome is 2 for A and 3 for B. The gap of 1 is the largest found at this size. The 1,182 configurations at this size form 1,045 groups with identical summaries. Only one group contains conflicting outcomes. The 1,410 smaller configurations in the stated range produced no qualifying pair.

The following measurements agree in both cases.

- Occupied pairs at every circular lag
- Counts of every five-slot word
- Sorted forward distances between successive events

## Steps to free flow

Move every car with an empty next site forward simultaneously. Count steps until adjacent occupied pairs first reach their minimum, the excess of twice the car count over road length, clipped at zero.

Both roads have seven cars and seven spaces. In A the blocked-pair count falls from two to one to zero. In B it follows two, one, one, zero. A third snapshot separates runs that look equally congested in the first two.

## Inputs and search

    A   0, 0, 1, 0, 1, 1, 0, 0, 1, 1, 0, 1, 0, 1
    B   0, 0, 1, 0, 1, 0, 1, 1, 0, 1, 0, 0, 1, 1

Enumerate binary words starting at length six. Keep the least rotation of each word. Rotations preserve the measurements and outcome. Exclude pairs related by reversing the ring and rotating it. A summary class counts as ambiguous only if two eligible members give different outcomes.

Repeating each displayed period the same number of times preserves the matching data. Every circular lag reduces modulo the original period, each local word occurs proportionally often and the gap list repeats. The outcome is unchanged because each copy has the same local evolution or window extrema.

| Size | Cases | Summary groups | Groups with different outcomes | Largest gap |
|---:|---:|---:|---:|---:|
| 6 | 14 | 14 | 0 | 0 |
| 7 | 20 | 20 | 0 | 0 |
| 8 | 36 | 36 | 0 | 0 |
| 9 | 60 | 58 | 0 | 0 |
| 10 | 108 | 102 | 0 | 0 |
| 11 | 188 | 174 | 0 | 0 |
| 12 | 352 | 316 | 0 | 0 |
| 13 | 632 | 564 | 0 | 0 |
| 14 | 1182 | 1045 | 1 | 1 |

The script groups configurations by the complete listed summary. It compares eligible pairs within each group, stops at the first size with a difference and returns a pair attaining the largest absolute gap at that size.

## Would one more measurement help?

We also tested the longest consecutive run of occupied sites. Its values are 2 for A and 2 for B. The only conflicting group at this size remains unresolved. This is an exploratory check on the same data.

A group is resolved if no eligible pair within it still has different outcomes at equal values of the extra measurement. This test uses Python and applies only at the reported size.

## Scope and reproduction

Run `lean -DwarningAsError=true Proof.lean` with Lean 4.34.0 and `python3 check.py` with Python 3.12 and assertions enabled. Both use only standard libraries.

Lean checks the example inputs for matching measurements and the stated outcomes. The exhaustive size and gap results come from Python. The practical interpretation describes a mathematical model without experimental validation.

[Rule 184 and traffic flow](https://arxiv.org/abs/2004.05294) provides background. The traffic rule is established. This question fixes both circular pair counts and local configurations before comparing release time. The precise combination of constraints, example and bounded search is offered for review. Priority remains open.

RahSwe requested the research. OpenAI Codex developed the examples, checks and draft. Text and figures use [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) and code uses [Apache 2.0](../LICENSE).
