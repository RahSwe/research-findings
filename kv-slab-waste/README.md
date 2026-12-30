# Where to split a KV allocation

RahSwe · KV memory and prefix reuse · AI-assisted, unrefereed research note

Plan (3, 6) limits the worst extra cost to 48 units. No average of the two workloads selects it. On repeated decisions, a lottery between two other plans lowers the worst expected extra cost to 25 units.

## Practical example in plain language

A memory block is like a box that holds eight items. Packing related requests together can leave fewer nearly empty boxes. An allocator can change group boundaries before reserving pages. Check fragmentation under both chat and document loads.

[All candidate plans and costs](menu.csv)

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Python check](check.py) · [Results](results.txt)

![The fixed plan has extra costs 32 and 48. Choosing the left plan with probability 1/2 makes both expected costs above the respective minima equal to 25.](Figure.png)

This is an exact result for two selected synthetic workloads. The cost is a proxy. A single randomized choice can do worse than the fixed plan.

## Decision and cost

Split the seven entries just before two distinct indices from 1 to 6. Use zero-based indices. Pack three groups separately into slabs of eight units. Sum the squares of unused tail slots, counting a full slab as zero waste.

## The selected inputs

A = (4, 1, 7, 3, 9, 8, 8). B = (9, 2, 1, 3, 6, 3, 3). Ignore entries unused by the rule. Subtract the best costs 0 and 9 respectively. The resulting excess is called regret. Among 15 plans, only (3, 6) attains worst regret 48. Left (5, 6) has regrets [0, 50]. Right (4, 5) has [50, 0].

## Why the lottery is optimal

For every listed regret pair (r, s), Lean checks 50r + 50s >= 2500. Averaging preserves that bound, so the larger expected coordinate must be at least 2500/100. The stated lottery attains equality. Both coordinates fall strictly below the fixed plan. For any forecast, at least one endpoint therefore beats the fixed plan on forecast cost. Lean checks the finite bound, integer weight exclusion and mixture arithmetic. Linearity gives the real-weight argument.

## When switching pays

An equal overhead below 23 units per decision preserves the improvement over the best fixed worst case. The workload must be independent of the current draw. For persistent decisions, include migration and warm-up costs before using this rule.

## How we searched

Python Random(501) generated 256 pairs of seven independent uniform integers per vector from 1 to 9. In 12 pairs a unique fixed optimum passed the supporting-line screen. Pair 207 was selected by strict coordinate improvement, relative gain and then line slack. Models were tuned during exploration. Counts are descriptive.

## Background and verification

[Randomized minmax regret   /   arXiv 1401.7043](https://arxiv.org/abs/1401.7043) · [Application background   /   arXiv 2309.06180](https://arxiv.org/abs/2309.06180)

Run `python3 check.py` and `lean Proof.lean` in this directory using Python 3.12 and Lean 4.34.0. Priority is open. [Research index and licenses](../README.md)
