# Allocating split attention workers

RahSwe · KV memory and prefix reuse · AI-assisted, unrefereed research note

Plan (1, 2, 3) limits the worst extra cost to 16 units. No average of the two workloads selects it. On repeated decisions, a lottery between two other plans lowers the worst expected extra cost to 102/11 units.

## Practical example in plain language

Three people are waiting for long answers. Giving extra computing help to the longest parts of their requests can keep one person from waiting much longer. Assign six attention workers across three long requests. Measure unfinished tiles before the next decode round.

[All candidate plans and costs](menu.csv)

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Python check](check.py) · [Results](results.txt)

![The fixed plan has extra costs 12 and 16. Choosing the left plan with probability 16/33 makes both expected costs above the respective minima equal to 102/11.](Figure.png)

This is an exact result for two selected synthetic workloads. The cost is a proxy. A single randomized choice can do worse than the fixed plan.

## Decision and cost

Assign six units across three labeled bins, allowing zero. Use zero-based indices. Three queues each take one consecutive pair of entries. A worker covers three units. Sum squared demand left uncovered in each queue.

## The selected inputs

A = (6, 2, 6, 3, 9, 8, 1). B = (1, 6, 1, 3, 1, 2, 4). Ignore entries unused by the rule. Subtract the best costs 86 and 0 respectively. The resulting excess is called regret. Among 28 plans, only (1, 2, 3) attains worst regret 16. Left (1, 1, 4) has regrets [0, 17]. Right (2, 1, 3) has [18, 2].

## Why the lottery is optimal

For every listed regret pair (r, s), Lean checks 15r + 18s >= 306. Averaging preserves that bound, so the larger expected coordinate must be at least 306/33. The stated lottery attains equality. Both coordinates fall strictly below the fixed plan. For any forecast, at least one endpoint therefore beats the fixed plan on forecast cost. Lean checks the finite bound, integer weight exclusion and mixture arithmetic. Linearity gives the real-weight argument.

## When switching pays

An equal overhead below 74/11 units per decision preserves the improvement over the best fixed worst case. The workload must be independent of the current draw. For persistent decisions, include migration and warm-up costs before using this rule.

## How we searched

Python Random(501) generated 256 pairs of seven independent uniform integers per vector from 1 to 9. In 20 pairs a unique fixed optimum passed the supporting-line screen. Pair 17 was selected by strict coordinate improvement, relative gain and then line slack. Models were tuned during exploration. Counts are descriptive.

## Background and verification

[Randomized minmax regret   /   arXiv 1401.7043](https://arxiv.org/abs/1401.7043) · [Application background   /   arXiv 2205.14135](https://arxiv.org/abs/2205.14135)

Run `python3 check.py` and `lean Proof.lean` in this directory using Python 3.12 and Lean 4.34.0. Priority is open. [Research index and licenses](../README.md)
