# Where to save two activations

RahSwe · Training and parallelism · AI-assisted, unrefereed research note

Plan (2, 4) limits the worst extra cost to 12 units. No average of the two workloads selects it. On repeated decisions, a lottery between two other plans lowers the worst expected extra cost to 255/32 units.

## Practical example in plain language

During training the computer can save two intermediate answers. A good choice lets it skip expensive calculations it would otherwise repeat. Save two intermediate results in a training run. Compare repeated forward work during backpropagation under two input mixes.

[All candidate plans and costs](menu.csv)

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Python check](check.py) · [Results](results.txt)

![The fixed plan has extra costs 12 and 8. Choosing the left plan with probability 17/32 makes both expected costs above the respective minima equal to 255/32.](Figure.png)

This is an exact result for two selected synthetic workloads. The cost is a proxy. A single randomized choice can do worse than the fixed plan.

## Decision and cost

Select two distinct indices from 0 through 6. Use zero-based indices. Accumulate layer work since the last saved activation. At a saved position reset work to zero before charging it. Add all replay charges.

## The selected inputs

A = (1, 4, 5, 8, 2, 8, 2). B = (5, 5, 1, 7, 7, 2, 6). Ignore entries unused by the rule. Subtract the best costs 20 and 24 respectively. The resulting excess is called regret. Among 21 plans, only (2, 4) attains worst regret 12. Left (3, 5) has regrets [0, 15]. Right (1, 4) has [17, 0].

## Why the lottery is optimal

For every listed regret pair (r, s), Lean checks 15r + 17s >= 255. Averaging preserves that bound, so the larger expected coordinate must be at least 255/32. The stated lottery attains equality. Both coordinates fall strictly below the fixed plan. For any forecast, at least one endpoint therefore beats the fixed plan on forecast cost. Lean checks the finite bound, integer weight exclusion and mixture arithmetic. Linearity gives the real-weight argument.

## When switching pays

An equal overhead below 129/32 units per decision preserves the improvement over the best fixed worst case. The workload must be independent of the current draw. For persistent decisions, include migration and warm-up costs before using this rule.

## How we searched

Python Random(501) generated 256 pairs of seven independent uniform integers per vector from 1 to 9. In 14 pairs a unique fixed optimum passed the supporting-line screen. Pair 111 was selected by strict coordinate improvement, relative gain and then line slack. Models were tuned during exploration. Counts are descriptive.

## Background and verification

[Randomized minmax regret   /   arXiv 1401.7043](https://arxiv.org/abs/1401.7043) · [Application background   /   arXiv 1604.06174](https://arxiv.org/abs/1604.06174)

Run `python3 check.py` and `lean Proof.lean` in this directory using Python 3.12 and Lean 4.34.0. Priority is open. [Research index and licenses](../README.md)
