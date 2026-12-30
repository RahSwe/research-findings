# Choosing two resident adapters

RahSwe · Drafting and adapters · AI-assisted, unrefereed research note

Plan (0, 6) limits the worst extra cost to 11 units. No average of the two workloads selects it. On repeated decisions, a lottery between two other plans lowers the worst expected extra cost to 6 units.

## Practical example in plain language

A translation service can keep only two language add-ons ready. A rarely requested language may still be worth keeping if it takes a long time to load. A translation service can preload two language adapters. Compare measured reload delays for weekday and weekend demand.

[All candidate plans and costs](menu.csv)

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Python check](check.py) · [Results](results.txt)

![The fixed plan has extra costs 10 and 11. Choosing the left plan with probability 1/2 makes both expected costs above the respective minima equal to 6.](Figure.png)

This is an exact result for two selected synthetic workloads. The cost is a proxy. A single randomized choice can do worse than the fixed plan.

## Decision and cost

Select two distinct indices from 0 through 6. Use zero-based indices. Every uncached request pays one plus the distance of its adapter index from three. Keep two adapters loaded.

## The selected inputs

A = (2, 2, 6, 1, 7, 6, 5). B = (7, 1, 1, 4, 5, 9, 4). Ignore entries unused by the rule. Subtract the best costs 41 and 35 respectively. The resulting excess is called regret. Among 21 plans, only (0, 6) attains worst regret 11. Left (5, 6) has regrets [0, 12]. Right (0, 5) has [12, 0].

## Why the lottery is optimal

For every listed regret pair (r, s), Lean checks 12r + 12s >= 144. Averaging preserves that bound, so the larger expected coordinate must be at least 144/24. The stated lottery attains equality. Both coordinates fall strictly below the fixed plan. For any forecast, at least one endpoint therefore beats the fixed plan on forecast cost. Lean checks the finite bound, integer weight exclusion and mixture arithmetic. Linearity gives the real-weight argument.

## When switching pays

An equal overhead below 5 units per decision preserves the improvement over the best fixed worst case. The workload must be independent of the current draw. For persistent decisions, include migration and warm-up costs before using this rule.

## How we searched

Python Random(501) generated 256 pairs of seven independent uniform integers per vector from 1 to 9. In 31 pairs a unique fixed optimum passed the supporting-line screen. Pair 198 was selected by strict coordinate improvement, relative gain and then line slack. Models were tuned during exploration. Counts are descriptive.

## Background and verification

[Randomized minmax regret   /   arXiv 1401.7043](https://arxiv.org/abs/1401.7043) · [Application background   /   arXiv 2311.03285](https://arxiv.org/abs/2311.03285)

Run `python3 check.py` and `lean Proof.lean` in this directory using Python 3.12 and Lean 4.34.0. Priority is open. [Research index and licenses](../README.md)
