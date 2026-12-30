# Setting draft quotas under uncertain acceptance

RahSwe · Drafting and adapters · AI-assisted, unrefereed research note

Plan (2, 2, 2) limits the worst extra cost to 26 units. No average of the two workloads selects it. On repeated decisions, a lottery between two other plans lowers the worst expected extra cost to 252/11 units.

## Practical example in plain language

A coding assistant can guess ahead for three users. Spending every guess on one user wastes work when that person edits the suggestion. Divide six proposed tokens among three completions. Compare verification waste against opportunities lost by proposing too few tokens.

[All candidate plans and costs](menu.csv)

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Python check](check.py) · [Results](results.txt)

![The fixed plan has extra costs 26 and 26. Choosing the left plan with probability 3/11 makes both expected costs above the respective minima equal to 252/11.](Figure.png)

This is an exact result for two selected synthetic workloads. The cost is a proxy. A single randomized choice can do worse than the fixed plan.

## Decision and cost

Assign six units across three labeled bins, allowing zero. Use zero-based indices. Entries zero through two give useful lengths. The next three give weights w. Charge w times squared excess and 10 minus w times shortfall for each stream.

## The selected inputs

A = (4, 7, 1, 8, 1, 2, 7). B = (3, 9, 7, 7, 8, 1, 5). Ignore entries unused by the rule. Subtract the best costs 25 and 36 respectively. The resulting excess is called regret. Among 28 plans, only (2, 2, 2) attains worst regret 26. Left (0, 4, 2) has regrets [12, 28]. Right (0, 3, 3) has [27, 21].

## Why the lottery is optimal

For every listed regret pair (r, s), Lean checks 7r + 15s >= 504. Averaging preserves that bound, so the larger expected coordinate must be at least 504/22. The stated lottery attains equality. Both coordinates fall strictly below the fixed plan. For any forecast, at least one endpoint therefore beats the fixed plan on forecast cost. Lean checks the finite bound, integer weight exclusion and mixture arithmetic. Linearity gives the real-weight argument.

## When switching pays

An equal overhead below 34/11 units per decision preserves the improvement over the best fixed worst case. The workload must be independent of the current draw. For persistent decisions, include migration and warm-up costs before using this rule.

## How we searched

Python Random(501) generated 256 pairs of seven independent uniform integers per vector from 1 to 9. In 12 pairs a unique fixed optimum passed the supporting-line screen. Pair 192 was selected by strict coordinate improvement, relative gain and then line slack. Models were tuned during exploration. Counts are descriptive.

## Background and verification

[Randomized minmax regret   /   arXiv 1401.7043](https://arxiv.org/abs/1401.7043) · [Application background   /   arXiv 2211.17192](https://arxiv.org/abs/2211.17192)

Run `python3 check.py` and `lean Proof.lean` in this directory using Python 3.12 and Lean 4.34.0. Priority is open. [Research index and licenses](../README.md)
