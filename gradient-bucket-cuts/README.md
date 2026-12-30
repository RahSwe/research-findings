# When to release gradient buckets

RahSwe · Training and parallelism · AI-assisted, unrefereed research note

Plan (2, 4) limits the worst extra cost to 2 units. No average of the two workloads selects it. On repeated decisions, a lottery between two other plans lowers the worst expected extra cost to 12/7 units.

## Practical example in plain language

Several machines training together have to share updates. Sending a completed group early can let the network work while the machines keep calculating. Choose gradient synchronization boundaries. Measure whether earlier transfers hide communication behind backpropagation.

[All candidate plans and costs](menu.csv)

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Python check](check.py) · [Results](results.txt)

![The fixed plan has extra costs 2 and 2. Choosing the left plan with probability 4/7 makes both expected costs above the respective minima equal to 12/7.](Figure.png)

This is an exact result for two selected synthetic workloads. The cost is a proxy. A single randomized choice can do worse than the fixed plan.

## Decision and cost

Split the seven entries just before two distinct indices from 1 to 6. Use zero-based indices. Compute entries serially. Each group transfers after its computation and the previous transfer finish. A transfer costs three plus twice group size. Minimize last completion.

## The selected inputs

A = (8, 3, 7, 2, 3, 9, 1). B = (1, 9, 2, 5, 1, 1, 1). Ignore entries unused by the rule. Subtract the best costs 40 and 31 respectively. The resulting excess is called regret. Among 15 plans, only (2, 4) attains worst regret 2. Left (2, 5) has regrets [0, 3]. Right (1, 3) has [4, 0].

## Why the lottery is optimal

For every listed regret pair (r, s), Lean checks 3r + 4s >= 12. Averaging preserves that bound, so the larger expected coordinate must be at least 12/7. The stated lottery attains equality. Both coordinates fall strictly below the fixed plan. For any forecast, at least one endpoint therefore beats the fixed plan on forecast cost. Lean checks the finite bound, integer weight exclusion and mixture arithmetic. Linearity gives the real-weight argument.

## When switching pays

An equal overhead below 2/7 units per decision preserves the improvement over the best fixed worst case. The workload must be independent of the current draw. For persistent decisions, include migration and warm-up costs before using this rule.

## How we searched

Python Random(501) generated 256 pairs of seven independent uniform integers per vector from 1 to 9. In 3 pairs a unique fixed optimum passed the supporting-line screen. Pair 12 was selected by strict coordinate improvement, relative gain and then line slack. Models were tuned during exploration. Counts are descriptive.

## Background and verification

[Randomized minmax regret   /   arXiv 1401.7043](https://arxiv.org/abs/1401.7043) · [Application background   /   arXiv 2201.12023](https://arxiv.org/abs/2201.12023)

Run `python3 check.py` and `lean Proof.lean` in this directory using Python 3.12 and Lean 4.34.0. Priority is open. [Research index and licenses](../README.md)
