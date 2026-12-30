# Dividing speculative tree width

RahSwe · Drafting and adapters · AI-assisted, unrefereed research note

Plan (1, 2, 3) limits the worst extra cost to 8 units. No average of the two workloads selects it. On repeated decisions, a lottery between two other plans lowers the worst expected extra cost to 81/16 units.

## Practical example in plain language

A writing assistant can explore a few words along several possible endings. A branch that quickly becomes unlikely can waste those guesses. Allocate six tree positions among likely continuations. Compare accepted depth on prose and code prompts.

[All candidate plans and costs](menu.csv)

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Python check](check.py) · [Results](results.txt)

![The fixed plan has extra costs 8 and 7. Choosing the left plan with probability 9/16 makes both expected costs above the respective minima equal to 81/16.](Figure.png)

This is an exact result for two selected synthetic workloads. The cost is a proxy. A single randomized choice can do worse than the fixed plan.

## Decision and cost

Assign six units across three labeled bins, allowing zero. Use zero-based indices. The first three entries weight branches and the next three cap useful width. Charge each weight times nine minus usable width, with usable width limited by both cap and assignment.

## The selected inputs

A = (3, 2, 9, 2, 9, 4, 6). B = (2, 9, 9, 1, 5, 3, 5). Ignore entries unused by the rule. Subtract the best costs 84 and 126 respectively. The resulting excess is called regret. Among 28 plans, only (1, 2, 3) attains worst regret 8. Left (0, 2, 4) has regrets [2, 9]. Right (0, 3, 3) has [9, 0].

## Why the lottery is optimal

For every listed regret pair (r, s), Lean checks 9r + 7s >= 81. Averaging preserves that bound, so the larger expected coordinate must be at least 81/16. The stated lottery attains equality. Both coordinates fall strictly below the fixed plan. For any forecast, at least one endpoint therefore beats the fixed plan on forecast cost. Lean checks the finite bound, integer weight exclusion and mixture arithmetic. Linearity gives the real-weight argument.

## When switching pays

An equal overhead below 47/16 units per decision preserves the improvement over the best fixed worst case. The workload must be independent of the current draw. For persistent decisions, include migration and warm-up costs before using this rule.

## How we searched

Python Random(501) generated 256 pairs of seven independent uniform integers per vector from 1 to 9. In 10 pairs a unique fixed optimum passed the supporting-line screen. Pair 75 was selected by strict coordinate improvement, relative gain and then line slack. Models were tuned during exploration. Counts are descriptive.

## Background and verification

[Randomized minmax regret   /   arXiv 1401.7043](https://arxiv.org/abs/1401.7043) · [Application background   /   arXiv 2305.09781](https://arxiv.org/abs/2305.09781)

Run `python3 check.py` and `lean Proof.lean` in this directory using Python 3.12 and Lean 4.34.0. Priority is open. [Research index and licenses](../README.md)
