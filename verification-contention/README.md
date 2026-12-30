# Selecting verification candidates

RahSwe · Drafting and adapters · AI-assisted, unrefereed research note

Plan (2, 3, 5) limits the worst extra cost to 48 units. No average of the two workloads selects it. On repeated decisions, a lottery between two other plans lowers the worst expected extra cost to 4081/130 units.

## Practical example in plain language

A writing tool may check several possible endings at once. Checking two that compete for the same memory can cost more than choosing a different pair. Choose three speculative branches when adjacent branches compete for scratch space. Check whether the assumed conflict penalty matches timing.

[All candidate plans and costs](menu.csv)

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Python check](check.py) · [Results](results.txt)

![The fixed plan has extra costs 48 and 32. Choosing the left plan with probability 53/130 makes both expected costs above the respective minima equal to 4081/130.](Figure.png)

This is an exact result for two selected synthetic workloads. The cost is a proxy. A single randomized choice can do worse than the fixed plan.

## Decision and cost

Select three distinct indices from 0 through 6. Use zero-based indices. Leave the squared scores of unchosen candidates as loss. Add twelve for each consecutive pair among three selected indices to represent contention.

## The selected inputs

A = (5, 8, 9, 4, 3, 9, 5). B = (3, 6, 4, 9, 5, 8, 6). Ignore entries unused by the rule. Subtract the best costs 87 and 86 respectively. The resulting excess is called regret. Among 35 plans, only (2, 3, 5) attains worst regret 48. Left (1, 2, 5) has regrets [0, 77]. Right (1, 3, 5) has [53, 0].

## Why the lottery is optimal

For every listed regret pair (r, s), Lean checks 77r + 53s >= 4081. Averaging preserves that bound, so the larger expected coordinate must be at least 4081/130. The stated lottery attains equality. Both coordinates fall strictly below the fixed plan. For any forecast, at least one endpoint therefore beats the fixed plan on forecast cost. Lean checks the finite bound, integer weight exclusion and mixture arithmetic. Linearity gives the real-weight argument.

## When switching pays

An equal overhead below 2159/130 units per decision preserves the improvement over the best fixed worst case. The workload must be independent of the current draw. For persistent decisions, include migration and warm-up costs before using this rule.

## How we searched

Python Random(501) generated 256 pairs of seven independent uniform integers per vector from 1 to 9. In 35 pairs a unique fixed optimum passed the supporting-line screen. Pair 35 was selected by strict coordinate improvement, relative gain and then line slack. Models were tuned during exploration. Counts are descriptive.

## Background and verification

[Randomized minmax regret   /   arXiv 1401.7043](https://arxiv.org/abs/1401.7043) · [Application background   /   arXiv 2305.09781](https://arxiv.org/abs/2305.09781)

Run `python3 check.py` and `lean Proof.lean` in this directory using Python 3.12 and Lean 4.34.0. Priority is open. [Research index and licenses](../README.md)
