# Reserving two large prefill slices

RahSwe · Serving and prefill · AI-assisted, unrefereed research note

Plan (1, 2) limits the worst extra cost to 9 units. No average of the two workloads selects it. On repeated decisions, a lottery between two other plans lowers the worst expected extra cost to 35/6 units.

## Practical example in plain language

A server can occasionally spend more time reading new documents. Choosing when to do that helps keep existing answers moving. Allow two large prompt chunks during chat traffic. Compare queue reduction with delays observed by active streams.

[All candidate plans and costs](menu.csv)

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Python check](check.py) · [Results](results.txt)

![The fixed plan has extra costs 8 and 9. Choosing the left plan with probability 5/12 makes both expected costs above the respective minima equal to 35/6.](Figure.png)

This is an exact result for two selected synthetic workloads. The cost is a proxy. A single randomized choice can do worse than the fixed plan.

## Decision and cost

Select two distinct indices from 0 through 6. Use zero-based indices. Add arrivals to an empty queue. Serve up to three each tick or eight at two chosen ticks. Charge remaining backlog plus twice the service above five each tick.

## The selected inputs

A = (7, 8, 3, 2, 2, 7, 2). B = (2, 6, 4, 7, 5, 1, 5). Ignore entries unused by the rule. Subtract the best costs 17 and 13 respectively. The resulting excess is called regret. Among 21 plans, only (1, 2) attains worst regret 9. Left (0, 1) has regrets [0, 14]. Right (1, 3) has [10, 0].

## Why the lottery is optimal

For every listed regret pair (r, s), Lean checks 14r + 10s >= 140. Averaging preserves that bound, so the larger expected coordinate must be at least 140/24. The stated lottery attains equality. Both coordinates fall strictly below the fixed plan. For any forecast, at least one endpoint therefore beats the fixed plan on forecast cost. Lean checks the finite bound, integer weight exclusion and mixture arithmetic. Linearity gives the real-weight argument.

## When switching pays

An equal overhead below 19/6 units per decision preserves the improvement over the best fixed worst case. The workload must be independent of the current draw. For persistent decisions, include migration and warm-up costs before using this rule.

## How we searched

Python Random(501) generated 256 pairs of seven independent uniform integers per vector from 1 to 9. In 14 pairs a unique fixed optimum passed the supporting-line screen. Pair 69 was selected by strict coordinate improvement, relative gain and then line slack. Models were tuned during exploration. Counts are descriptive.

## Background and verification

[Randomized minmax regret   /   arXiv 1401.7043](https://arxiv.org/abs/1401.7043) · [Application background   /   arXiv 2403.02310](https://arxiv.org/abs/2403.02310)

Run `python3 check.py` and `lean Proof.lean` in this directory using Python 3.12 and Lean 4.34.0. Priority is open. [Research index and licenses](../README.md)
