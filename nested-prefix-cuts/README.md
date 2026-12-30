# Two checkpoints for nested prompts

RahSwe · KV memory and prefix reuse · AI-assisted, unrefereed research note

Plan (2, 4) limits the worst extra cost to 10 units. No average of the two workloads selects it. On repeated decisions, a lottery between two other plans lowers the worst expected extra cost to 84/13 units.

## Practical example in plain language

A form assistant can remember the work it did up to two points. A customer returning to a saved step then skips part of the wait. Save two stages of a form-filling prompt. Count tokens replayed when customers stop at different fields.

[All candidate plans and costs](menu.csv)

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Python check](check.py) · [Results](results.txt)

![The fixed plan has extra costs 10 and 8. Choosing the left plan with probability 6/13 makes both expected costs above the respective minima equal to 84/13.](Figure.png)

This is an exact result for two selected synthetic workloads. The cost is a proxy. A single randomized choice can do worse than the fixed plan.

## Decision and cost

Select two distinct indices from 0 through 6. Use zero-based indices. Store two equal-cost checkpoints after positions i+1. Each demand pays for the distance from the longest stored prefix it can use, or from zero.

## The selected inputs

A = (8, 8, 3, 3, 7, 5, 7). B = (5, 4, 6, 8, 5, 9, 9). Ignore entries unused by the rule. Subtract the best costs 36 and 40 respectively. The resulting excess is called regret. Among 21 plans, only (2, 4) attains worst regret 10. Left (1, 4) has regrets [0, 14]. Right (2, 5) has [12, 0].

## Why the lottery is optimal

For every listed regret pair (r, s), Lean checks 14r + 12s >= 168. Averaging preserves that bound, so the larger expected coordinate must be at least 168/26. The stated lottery attains equality. Both coordinates fall strictly below the fixed plan. For any forecast, at least one endpoint therefore beats the fixed plan on forecast cost. Lean checks the finite bound, integer weight exclusion and mixture arithmetic. Linearity gives the real-weight argument.

## When switching pays

An equal overhead below 46/13 units per decision preserves the improvement over the best fixed worst case. The workload must be independent of the current draw. For persistent decisions, include migration and warm-up costs before using this rule.

## How we searched

Python Random(501) generated 256 pairs of seven independent uniform integers per vector from 1 to 9. In 14 pairs a unique fixed optimum passed the supporting-line screen. Pair 61 was selected by strict coordinate improvement, relative gain and then line slack. Models were tuned during exploration. Counts are descriptive.

## Background and verification

[Randomized minmax regret   /   arXiv 1401.7043](https://arxiv.org/abs/1401.7043) · [Application background   /   arXiv 2312.07104](https://arxiv.org/abs/2312.07104)

Run `python3 check.py` and `lean Proof.lean` in this directory using Python 3.12 and Lean 4.34.0. Priority is open. [Research index and licenses](../README.md)
