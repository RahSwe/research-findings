# Where to duplicate two experts

RahSwe · Mixture of experts · AI-assisted, unrefereed research note

Plan (3, 5) limits the worst extra cost to 56 units. No average of the two workloads selects it. On repeated decisions, a lottery between two other plans lowers the worst expected extra cost to 255/8 units.

## Practical example in plain language

A model can send different questions to different specialist components. Copying a busy specialist can reduce the line of questions waiting for it. Replicate two busy experts before switching languages. Check the slowest shard and the memory cost of replicas.

[All candidate plans and costs](menu.csv)

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Python check](check.py) · [Results](results.txt)

![The fixed plan has extra costs 55 and 56. Choosing the left plan with probability 15/32 makes both expected costs above the respective minima equal to 255/8.](Figure.png)

This is an exact result for two selected synthetic workloads. The cost is a proxy. A single randomized choice can do worse than the fixed plan.

## Decision and cost

Select two distinct indices from 0 through 6. Use zero-based indices. Halve demand rounded up for two duplicated experts. Charge three times the maximum resulting load plus the sum of squared loads, one representative per expert.

## The selected inputs

A = (8, 1, 2, 8, 1, 3, 2). B = (1, 9, 3, 8, 3, 4, 1). Ignore entries unused by the rule. Subtract the best costs 63 and 92 respectively. The resulting excess is called regret. Among 21 plans, only (3, 5) attains worst regret 56. Left (0, 3) has regrets [0, 68]. Right (1, 3) has [60, 0].

## Why the lottery is optimal

For every listed regret pair (r, s), Lean checks 68r + 60s >= 4080. Averaging preserves that bound, so the larger expected coordinate must be at least 4080/128. The stated lottery attains equality. Both coordinates fall strictly below the fixed plan. For any forecast, at least one endpoint therefore beats the fixed plan on forecast cost. Lean checks the finite bound, integer weight exclusion and mixture arithmetic. Linearity gives the real-weight argument.

## When switching pays

An equal overhead below 193/8 units per decision preserves the improvement over the best fixed worst case. The workload must be independent of the current draw. For persistent decisions, include migration and warm-up costs before using this rule.

## How we searched

Python Random(501) generated 256 pairs of seven independent uniform integers per vector from 1 to 9. In 25 pairs a unique fixed optimum passed the supporting-line screen. Pair 233 was selected by strict coordinate improvement, relative gain and then line slack. Models were tuned during exploration. Counts are descriptive.

## Background and verification

[Randomized minmax regret   /   arXiv 1401.7043](https://arxiv.org/abs/1401.7043) · [Application background   /   arXiv 2608.07964](https://arxiv.org/abs/2608.07964)

Run `python3 check.py` and `lean Proof.lean` in this directory using Python 3.12 and Lean 4.34.0. Priority is open. [Research index and licenses](../README.md)
