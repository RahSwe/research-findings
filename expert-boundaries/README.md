# Balancing expert placement and transfers

RahSwe · Mixture of experts · AI-assisted, unrefereed research note

Plan (0, 4, 6) limits the worst extra cost to 11 units. No average of the two workloads selects it. On repeated decisions, a lottery between two other plans lowers the worst expected extra cost to 39/5 units.

## Practical example in plain language

Spreading specialists evenly can cause frequent trips between machines. Keeping neighbors together can reduce those trips. Map adjacent experts onto two devices when nearby routes share transfers. Measure link traffic before adopting the placement.

[All candidate plans and costs](menu.csv)

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Python check](check.py) · [Results](results.txt)

![The fixed plan has extra costs 11 and 11. Choosing the left plan with probability 3/5 makes both expected costs above the respective minima equal to 39/5.](Figure.png)

This is an exact result for two selected synthetic workloads. The cost is a proxy. A single randomized choice can do worse than the fixed plan.

## Decision and cost

Select three distinct indices from 0 through 6. Use zero-based indices. Place three experts on one device and four on another. Charge five times the heavier load plus three per neighboring pair split across devices.

## The selected inputs

A = (5, 7, 7, 1, 9, 3, 1). B = (2, 2, 1, 4, 2, 8, 9). Ignore entries unused by the rule. Subtract the best costs 91 and 76 respectively. The resulting excess is called regret. Among 35 plans, only (0, 4, 6) attains worst regret 11. Left (0, 4, 5) has regrets [3, 13]. Right (3, 4, 5) has [15, 0].

## Why the lottery is optimal

For every listed regret pair (r, s), Lean checks 13r + 12s >= 195. Averaging preserves that bound, so the larger expected coordinate must be at least 195/25. The stated lottery attains equality. Both coordinates fall strictly below the fixed plan. For any forecast, at least one endpoint therefore beats the fixed plan on forecast cost. Lean checks the finite bound, integer weight exclusion and mixture arithmetic. Linearity gives the real-weight argument.

## When switching pays

An equal overhead below 16/5 units per decision preserves the improvement over the best fixed worst case. The workload must be independent of the current draw. For persistent decisions, include migration and warm-up costs before using this rule.

## How we searched

Python Random(501) generated 256 pairs of seven independent uniform integers per vector from 1 to 9. In 11 pairs a unique fixed optimum passed the supporting-line screen. Pair 169 was selected by strict coordinate improvement, relative gain and then line slack. Models were tuned during exploration. Counts are descriptive.

## Background and verification

[Randomized minmax regret   /   arXiv 1401.7043](https://arxiv.org/abs/1401.7043) · [Application background   /   arXiv 2608.07964](https://arxiv.org/abs/2608.07964)

Run `python3 check.py` and `lean Proof.lean` in this directory using Python 3.12 and Lean 4.34.0. Priority is open. [Research index and licenses](../README.md)
