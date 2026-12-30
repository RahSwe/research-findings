# Choosing three compiled shapes

RahSwe · Serving and prefill · AI-assisted, unrefereed research note

Plan (2, 3, 6) limits the worst extra cost to 26 units. No average of the two workloads selects it. On repeated decisions, a lottery between two other plans lowers the worst expected extra cost to 1148/69 units.

## Practical example in plain language

Preparing a few standard input sizes can avoid setting up a new calculation for every prompt. Sizes that are too large waste work on empty space. Choose graph shapes for a device that recompiles on new sizes. Measure padded attention work and compilation stalls separately.

[All candidate plans and costs](menu.csv)

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Python check](check.py) · [Results](results.txt)

![The fixed plan has extra costs 26 and 21. Choosing the left plan with probability 41/69 makes both expected costs above the respective minima equal to 1148/69.](Figure.png)

This is an exact result for two selected synthetic workloads. The cost is a proxy. A single randomized choice can do worse than the fixed plan.

## Decision and cost

Select three distinct indices from 0 through 6. Use zero-based indices. Compile lengths i+1 for three indices and always allow nine. Round each length up to its nearest supported shape. Add squared rounded lengths minus squared true lengths.

## The selected inputs

A = (7, 9, 6, 3, 2, 6, 3). B = (1, 6, 8, 4, 2, 1, 3). Ignore entries unused by the rule. Subtract the best costs 5 and 30 respectively. The resulting excess is called regret. Among 35 plans, only (2, 3, 6) attains worst regret 26. Left (2, 5, 6) has regrets [0, 28]. Right (1, 3, 5) has [41, 0].

## Why the lottery is optimal

For every listed regret pair (r, s), Lean checks 28r + 41s >= 1148. Averaging preserves that bound, so the larger expected coordinate must be at least 1148/69. The stated lottery attains equality. Both coordinates fall strictly below the fixed plan. For any forecast, at least one endpoint therefore beats the fixed plan on forecast cost. Lean checks the finite bound, integer weight exclusion and mixture arithmetic. Linearity gives the real-weight argument.

## When switching pays

An equal overhead below 646/69 units per decision preserves the improvement over the best fixed worst case. The workload must be independent of the current draw. For persistent decisions, include migration and warm-up costs before using this rule.

## How we searched

Python Random(501) generated 256 pairs of seven independent uniform integers per vector from 1 to 9. In 39 pairs a unique fixed optimum passed the supporting-line screen. Pair 102 was selected by strict coordinate improvement, relative gain and then line slack. Models were tuned during exploration. Counts are descriptive.

## Background and verification

[Randomized minmax regret   /   arXiv 1401.7043](https://arxiv.org/abs/1401.7043) · [Application background   /   arXiv 2403.02310](https://arxiv.org/abs/2403.02310)

Run `python3 check.py` and `lean Proof.lean` in this directory using Python 3.12 and Lean 4.34.0. Priority is open. [Research index and licenses](../README.md)
