# Partitioning a routed expert chain

RahSwe · Mixture of experts · AI-assisted, unrefereed research note

Plan (3, 6) limits the worst extra cost to 92 units. No average of the two workloads selects it. On repeated decisions, a lottery between two other plans lowers the worst expected extra cost to 3024/55 units.

## Practical example in plain language

If a whole group of popular specialists shares a machine, that machine can slow everyone down. Moving the group boundary may spread the work better. Change expert range boundaries before a batch run. Compare load concentration across devices using actual routing logs.

[All candidate plans and costs](menu.csv)

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Python check](check.py) · [Results](results.txt)

![The fixed plan has extra costs 80 and 92. Choosing the left plan with probability 28/55 makes both expected costs above the respective minima equal to 3024/55.](Figure.png)

This is an exact result for two selected synthetic workloads. The cost is a proxy. A single randomized choice can do worse than the fixed plan.

## Decision and cost

Split the seven entries just before two distinct indices from 1 to 6. Use zero-based indices. Sum squared total loads of three groups. Contiguous groups represent adjacent expert IDs sharing a device.

## The selected inputs

A = (2, 1, 7, 8, 3, 8, 6). B = (9, 8, 6, 1, 7, 8, 9). Ignore entries unused by the rule. Subtract the best costs 417 and 774 respectively. The resulting excess is called regret. Among 15 plans, only (3, 6) attains worst regret 92. Left (3, 5) has regrets [0, 108]. Right (2, 5) has [112, 0].

## Why the lottery is optimal

For every listed regret pair (r, s), Lean checks 108r + 112s >= 12096. Averaging preserves that bound, so the larger expected coordinate must be at least 12096/220. The stated lottery attains equality. Both coordinates fall strictly below the fixed plan. For any forecast, at least one endpoint therefore beats the fixed plan on forecast cost. Lean checks the finite bound, integer weight exclusion and mixture arithmetic. Linearity gives the real-weight argument.

## When switching pays

An equal overhead below 2036/55 units per decision preserves the improvement over the best fixed worst case. The workload must be independent of the current draw. For persistent decisions, include migration and warm-up costs before using this rule.

## How we searched

Python Random(501) generated 256 pairs of seven independent uniform integers per vector from 1 to 9. In 7 pairs a unique fixed optimum passed the supporting-line screen. Pair 95 was selected by strict coordinate improvement, relative gain and then line slack. Models were tuned during exploration. Counts are descriptive.

## Background and verification

[Randomized minmax regret   /   arXiv 1401.7043](https://arxiv.org/abs/1401.7043) · [Application background   /   arXiv 2608.07964](https://arxiv.org/abs/2608.07964)

Run `python3 check.py` and `lean Proof.lean` in this directory using Python 3.12 and Lean 4.34.0. Priority is open. [Research index and licenses](../README.md)
