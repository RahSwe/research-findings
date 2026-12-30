# Ordering four time-sensitive requests

RahSwe · Serving and prefill · AI-assisted, unrefereed research note

Plan (1, 0, 2, 3) limits the worst extra cost to 4 units. No average of the two workloads selects it. On repeated decisions, a lottery between two other plans lowers the worst expected extra cost to 35/12 units.

## Practical example in plain language

A voice assistant has to finish each reply before playback needs it. The shortest reply may have a later deadline than a longer one. Order voice responses with different playback deadlines. Replay late starts before changing queue priority.

[All candidate plans and costs](menu.csv)

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Python check](check.py) · [Results](results.txt)

![The fixed plan has extra costs 3 and 4. Choosing the left plan with probability 7/12 makes both expected costs above the respective minima equal to 35/12.](Figure.png)

This is an exact result for two selected synthetic workloads. The cost is a proxy. A single randomized choice can do worse than the fixed plan.

## Decision and cost

Permute the four job IDs 0 through 3. Use zero-based indices. Run four jobs serially with durations from entries zero through three. Sum positive lateness against deadlines 4, 8, 12 and 16 in job order by ID.

## The selected inputs

A = (5, 3, 9, 9, 5, 8, 5). B = (9, 7, 4, 9, 7, 5, 6). Ignore entries unused by the rule. Subtract the best costs 16 and 29 respectively. The resulting excess is called regret. Among 24 plans, only (1, 0, 2, 3) attains worst regret 4. Left (0, 1, 2, 3) has regrets [0, 5]. Right (1, 2, 0, 3) has [7, 0].

## Why the lottery is optimal

For every listed regret pair (r, s), Lean checks 5r + 7s >= 35. Averaging preserves that bound, so the larger expected coordinate must be at least 35/12. The stated lottery attains equality. Both coordinates fall strictly below the fixed plan. For any forecast, at least one endpoint therefore beats the fixed plan on forecast cost. Lean checks the finite bound, integer weight exclusion and mixture arithmetic. Linearity gives the real-weight argument.

## When switching pays

An equal overhead below 13/12 units per decision preserves the improvement over the best fixed worst case. The workload must be independent of the current draw. For persistent decisions, include migration and warm-up costs before using this rule.

## How we searched

Python Random(501) generated 256 pairs of seven independent uniform integers per vector from 1 to 9. In 9 pairs a unique fixed optimum passed the supporting-line screen. Pair 208 was selected by strict coordinate improvement, relative gain and then line slack. Models were tuned during exploration. Counts are descriptive.

## Background and verification

[Randomized minmax regret   /   arXiv 1401.7043](https://arxiv.org/abs/1401.7043) · [Application background   /   arXiv 2305.05920](https://arxiv.org/abs/2305.05920)

Run `python3 check.py` and `lean Proof.lean` in this directory using Python 3.12 and Lean 4.34.0. Priority is open. [Research index and licenses](../README.md)
