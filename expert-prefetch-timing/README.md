# Which load spikes deserve prefetch?

RahSwe · Mixture of experts · AI-assisted, unrefereed research note

Plan (0, 1) limits the worst extra cost to 6 units. No average of the two workloads selects it. On repeated decisions, a lottery between two other plans lowers the worst expected extra cost to 56/15 units.

## Practical example in plain language

A server can start loading the next specialist before a question reaches it. Two well-timed early loads may prevent a pause. Choose two layers to load ahead of use. Check whether transfer stalls fall when the location of demand spikes changes.

[All candidate plans and costs](menu.csv)

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Python check](check.py) · [Results](results.txt)

![The fixed plan has extra costs 6 and 4. Choosing the left plan with probability 8/15 makes both expected costs above the respective minima equal to 56/15.](Figure.png)

This is an exact result for two selected synthetic workloads. The cost is a proxy. A single randomized choice can do worse than the fixed plan.

## Decision and cost

Select two distinct indices from 0 through 6. Use zero-based indices. Start with zero demand. Charge every positive increase over the preceding tick unless the new tick has one of two prefetch grants.

## The selected inputs

A = (8, 1, 2, 8, 1, 3, 2). B = (1, 9, 3, 8, 3, 4, 1). Ignore entries unused by the rule. Subtract the best costs 3 and 2 respectively. The resulting excess is called regret. Among 21 plans, only (0, 1) attains worst regret 6. Left (0, 3) has regrets [0, 7]. Right (1, 3) has [8, 0].

## Why the lottery is optimal

For every listed regret pair (r, s), Lean checks 7r + 8s >= 56. Averaging preserves that bound, so the larger expected coordinate must be at least 56/15. The stated lottery attains equality. Both coordinates fall strictly below the fixed plan. For any forecast, at least one endpoint therefore beats the fixed plan on forecast cost. Lean checks the finite bound, integer weight exclusion and mixture arithmetic. Linearity gives the real-weight argument.

## When switching pays

An equal overhead below 34/15 units per decision preserves the improvement over the best fixed worst case. The workload must be independent of the current draw. For persistent decisions, include migration and warm-up costs before using this rule.

## How we searched

Python Random(501) generated 256 pairs of seven independent uniform integers per vector from 1 to 9. In 13 pairs a unique fixed optimum passed the supporting-line screen. Pair 233 was selected by strict coordinate improvement, relative gain and then line slack. Models were tuned during exploration. Counts are descriptive.

## Background and verification

[Randomized minmax regret   /   arXiv 1401.7043](https://arxiv.org/abs/1401.7043) · [Application background   /   arXiv 2607.24787](https://arxiv.org/abs/2607.24787)

Run `python3 check.py` and `lean Proof.lean` in this directory using Python 3.12 and Lean 4.34.0. Priority is open. [Research index and licenses](../README.md)
