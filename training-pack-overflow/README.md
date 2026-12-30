# Controlling overflow in training packs

RahSwe · Training and parallelism · AI-assisted, unrefereed research note

Plan (3, 5) limits the worst extra cost to 55 units. No average of the two workloads selects it. On repeated decisions, a lottery between two other plans lowers the worst expected extra cost to 896/29 units.

## Practical example in plain language

When training on documents of different lengths, an overfilled group can force another trip through the hardware. Group adjacent examples for training. Check how often spillover forces an extra microbatch.

[All candidate plans and costs](menu.csv)

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Python check](check.py) · [Results](results.txt)

![The fixed plan has extra costs 49 and 55. Choosing the left plan with probability 16/29 makes both expected costs above the respective minima equal to 896/29.](Figure.png)

This is an exact result for two selected synthetic workloads. The cost is a proxy. A single randomized choice can do worse than the fixed plan.

## Decision and cost

Split the seven entries just before two distinct indices from 1 to 6. Use zero-based indices. Each pack holds ten units. Sum the squared excess lengths over three packs, ignoring unused room.

## The selected inputs

A = (8, 4, 5, 1, 1, 1, 8). B = (2, 1, 1, 6, 4, 9, 9). Ignore entries unused by the rule. Subtract the best costs 0 and 9 respectively. The resulting excess is called regret. Among 15 plans, only (3, 5) attains worst regret 55. Left (2, 5) has regrets [4, 56]. Right (4, 6) has [64, 0].

## Why the lottery is optimal

For every listed regret pair (r, s), Lean checks 56r + 60s >= 3584. Averaging preserves that bound, so the larger expected coordinate must be at least 3584/116. The stated lottery attains equality. Both coordinates fall strictly below the fixed plan. For any forecast, at least one endpoint therefore beats the fixed plan on forecast cost. Lean checks the finite bound, integer weight exclusion and mixture arithmetic. Linearity gives the real-weight argument.

## When switching pays

An equal overhead below 699/29 units per decision preserves the improvement over the best fixed worst case. The workload must be independent of the current draw. For persistent decisions, include migration and warm-up costs before using this rule.

## How we searched

Python Random(501) generated 256 pairs of seven independent uniform integers per vector from 1 to 9. In 8 pairs a unique fixed optimum passed the supporting-line screen. Pair 49 was selected by strict coordinate improvement, relative gain and then line slack. Models were tuned during exploration. Counts are descriptive.

## Background and verification

[Randomized minmax regret   /   arXiv 1401.7043](https://arxiv.org/abs/1401.7043) · [Application background   /   arXiv 2107.02027](https://arxiv.org/abs/2107.02027)

Run `python3 check.py` and `lean Proof.lean` in this directory using Python 3.12 and Lean 4.34.0. Priority is open. [Research index and licenses](../README.md)
