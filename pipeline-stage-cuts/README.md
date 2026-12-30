# Finding pipeline bottlenecks

RahSwe · Training and parallelism · AI-assisted, unrefereed research note

Plan (1, 4) limits the worst extra cost to 5 units. No average of the two workloads selects it. On repeated decisions, a lottery between two other plans lowers the worst expected extra cost to 42/13 units.

## Practical example in plain language

On a production line of computers the slowest station sets the pace. Moving one layer across a boundary can reduce idle time. Partition seven consecutive layer groups over three devices. Recheck bottleneck time at two sequence lengths.

[All candidate plans and costs](menu.csv)

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Python check](check.py) · [Results](results.txt)

![The fixed plan has extra costs 5 and 4. Choosing the left plan with probability 7/13 makes both expected costs above the respective minima equal to 42/13.](Figure.png)

This is an exact result for two selected synthetic workloads. The cost is a proxy. A single randomized choice can do worse than the fixed plan.

## Decision and cost

Split the seven entries just before two distinct indices from 1 to 6. Use zero-based indices. The cost is the largest group sum, representing the slowest stage of a balanced steady pipeline.

## The selected inputs

A = (5, 6, 3, 2, 5, 6, 6). B = (9, 8, 3, 4, 4, 1, 2). Ignore entries unused by the rule. Subtract the best costs 12 and 11 respectively. The resulting excess is called regret. Among 15 plans, only (1, 4) attains worst regret 5. Left (2, 5) has regrets [0, 6]. Right (1, 3) has [7, 0].

## Why the lottery is optimal

For every listed regret pair (r, s), Lean checks 6r + 7s >= 42. Averaging preserves that bound, so the larger expected coordinate must be at least 42/13. The stated lottery attains equality. Both coordinates fall strictly below the fixed plan. For any forecast, at least one endpoint therefore beats the fixed plan on forecast cost. Lean checks the finite bound, integer weight exclusion and mixture arithmetic. Linearity gives the real-weight argument.

## When switching pays

An equal overhead below 23/13 units per decision preserves the improvement over the best fixed worst case. The workload must be independent of the current draw. For persistent decisions, include migration and warm-up costs before using this rule.

## How we searched

Python Random(501) generated 256 pairs of seven independent uniform integers per vector from 1 to 9. In 2 pairs a unique fixed optimum passed the supporting-line screen. Pair 33 was selected by strict coordinate improvement, relative gain and then line slack. Models were tuned during exploration. Counts are descriptive.

## Background and verification

[Randomized minmax regret   /   arXiv 1401.7043](https://arxiv.org/abs/1401.7043) · [Application background   /   arXiv 2201.12023](https://arxiv.org/abs/2201.12023)

Run `python3 check.py` and `lean Proof.lean` in this directory using Python 3.12 and Lean 4.34.0. Priority is open. [Research index and licenses](../README.md)
