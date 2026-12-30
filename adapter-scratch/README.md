# Grouping adapter ranks for scratch space

RahSwe · Drafting and adapters · AI-assisted, unrefereed research note

Plan (2, 4) limits the worst extra cost to 58 units. No average of the two workloads selects it. On repeated decisions, a lottery between two other plans lowers the worst expected extra cost to 1260/41 units.

## Practical example in plain language

A large add-on can force extra memory to be set aside for every small add-on beside it. Grouping by size could free room for more users. Group seven adapter calls into three launches. Check reserved workspace against observed allocations before inferring any compute saving.

[All candidate plans and costs](menu.csv)

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Python check](check.py) · [Results](results.txt)

![The fixed plan has extra costs 58 and 42. Choosing the left plan with probability 20/41 makes both expected costs above the respective minima equal to 1260/41.](Figure.png)

This is an exact result for two selected synthetic workloads. The cost is a proxy. A single randomized choice can do worse than the fixed plan.

## Decision and cost

Split the seven entries just before two distinct indices from 1 to 6. Use zero-based indices. Each group reserves its largest rank squared per member. Add those reservations as a quadratic scratch proxy.

## The selected inputs

A = (2, 8, 6, 7, 8, 8, 6). B = (2, 5, 1, 2, 2, 1, 5). Ignore entries unused by the rule. Subtract the best costs 360 and 91 respectively. The resulting excess is called regret. Among 15 plans, only (2, 4) attains worst regret 58. Left (1, 6) has regrets [0, 63]. Right (2, 6) has [60, 0].

## Why the lottery is optimal

For every listed regret pair (r, s), Lean checks 63r + 60s >= 3780. Averaging preserves that bound, so the larger expected coordinate must be at least 3780/123. The stated lottery attains equality. Both coordinates fall strictly below the fixed plan. For any forecast, at least one endpoint therefore beats the fixed plan on forecast cost. Lean checks the finite bound, integer weight exclusion and mixture arithmetic. Linearity gives the real-weight argument.

## When switching pays

An equal overhead below 1118/41 units per decision preserves the improvement over the best fixed worst case. The workload must be independent of the current draw. For persistent decisions, include migration and warm-up costs before using this rule.

## How we searched

Python Random(501) generated 256 pairs of seven independent uniform integers per vector from 1 to 9. In 31 pairs a unique fixed optimum passed the supporting-line screen. Pair 231 was selected by strict coordinate improvement, relative gain and then line slack. Models were tuned during exploration. Counts are descriptive.

## Background and verification

[Randomized minmax regret   /   arXiv 1401.7043](https://arxiv.org/abs/1401.7043) · [Application background   /   arXiv 2311.03285](https://arxiv.org/abs/2311.03285)

Run `python3 check.py` and `lean Proof.lean` in this directory using Python 3.12 and Lean 4.34.0. Priority is open. [Research index and licenses](../README.md)
