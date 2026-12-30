# Ordering activation releases

RahSwe · Training and parallelism · AI-assisted, unrefereed research note

Plan (1, 3, 2, 0) limits the worst extra cost to 16 units. No average of the two workloads selects it. On repeated decisions, a lottery between two other plans lowers the worst expected extra cost to 374/31 units.

## Practical example in plain language

Training jobs leave temporary data in memory until they finish. Completing one large job early can make space sooner for the next job. Schedule four independent backward tasks to free large activations early. Compare accumulated memory use with largest-first ordering.

[All candidate plans and costs](menu.csv)

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Python check](check.py) · [Results](results.txt)

![The fixed plan has extra costs 16 and 15. Choosing the left plan with probability 9/31 makes both expected costs above the respective minima equal to 374/31.](Figure.png)

This is an exact result for two selected synthetic workloads. The cost is a proxy. A single randomized choice can do worse than the fixed plan.

## Decision and cost

Permute the four job IDs 0 through 3. Use zero-based indices. Four tasks have durations from entries zero through three. Sum their completion times weighted by task ID plus one, representing retained memory.

## The selected inputs

A = (8, 4, 5, 1, 1, 1, 8). B = (2, 1, 1, 6, 4, 9, 9). Ignore entries unused by the rule. Subtract the best costs 60 and 49 respectively. The resulting excess is called regret. Among 24 plans, only (1, 3, 2, 0) attains worst regret 16. Left (3, 2, 1, 0) has regrets [0, 22]. Right (2, 3, 1, 0) has [17, 8].

## Why the lottery is optimal

For every listed regret pair (r, s), Lean checks 14r + 17s >= 374. Averaging preserves that bound, so the larger expected coordinate must be at least 374/31. The stated lottery attains equality. Both coordinates fall strictly below the fixed plan. For any forecast, at least one endpoint therefore beats the fixed plan on forecast cost. Lean checks the finite bound, integer weight exclusion and mixture arithmetic. Linearity gives the real-weight argument.

## When switching pays

An equal overhead below 122/31 units per decision preserves the improvement over the best fixed worst case. The workload must be independent of the current draw. For persistent decisions, include migration and warm-up costs before using this rule.

## How we searched

Python Random(501) generated 256 pairs of seven independent uniform integers per vector from 1 to 9. In 5 pairs a unique fixed optimum passed the supporting-line screen. Pair 49 was selected by strict coordinate improvement, relative gain and then line slack. Models were tuned during exploration. Counts are descriptive.

## Background and verification

[Randomized minmax regret   /   arXiv 1401.7043](https://arxiv.org/abs/1401.7043) · [Application background   /   arXiv 1604.06174](https://arxiv.org/abs/1604.06174)

Run `python3 check.py` and `lean Proof.lean` in this directory using Python 3.12 and Lean 4.34.0. Priority is open. [Research index and licenses](../README.md)
