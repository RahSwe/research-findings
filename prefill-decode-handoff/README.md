# Ordering a two-stage handoff

RahSwe · Serving and prefill · AI-assisted, unrefereed research note

Plan (1, 0, 2, 3) limits the worst extra cost to 3 units. No average of the two workloads selects it. On repeated decisions, a lottery between two other plans lowers the worst expected extra cost to 5/2 units.

## Practical example in plain language

One machine reads a question and another writes the reply. A better order can keep the second machine from sitting idle. Schedule prompt preparation and generation on separate devices. Compare the time until the last of four answers finishes.

[All candidate plans and costs](menu.csv)

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Python check](check.py) · [Results](results.txt)

![The fixed plan has extra costs 3 and 3. Choosing the left plan with probability 1/2 makes both expected costs above the respective minima equal to 5/2.](Figure.png)

This is an exact result for two selected synthetic workloads. The cost is a proxy. A single randomized choice can do worse than the fixed plan.

## Decision and cost

Permute the four job IDs 0 through 3. Use zero-based indices. Job j needs entry j on stage one and entry 6 minus j on stage two. Both stages follow one order. Stage two waits for the job and its own availability. Minimize final completion time. Job three uses the same value twice.

## The selected inputs

A = (8, 3, 5, 7, 7, 7, 3). B = (1, 4, 9, 8, 9, 7, 9). Ignore entries unused by the rule. Subtract the best costs 27 and 34 respectively. The resulting excess is called regret. Among 24 plans, only (1, 0, 2, 3) attains worst regret 3. Left (1, 2, 3, 0) has regrets [0, 5]. Right (0, 1, 2, 3) has [5, 0].

## Why the lottery is optimal

For every listed regret pair (r, s), Lean checks 5r + 5s >= 25. Averaging preserves that bound, so the larger expected coordinate must be at least 25/10. The stated lottery attains equality. Both coordinates fall strictly below the fixed plan. For any forecast, at least one endpoint therefore beats the fixed plan on forecast cost. Lean checks the finite bound, integer weight exclusion and mixture arithmetic. Linearity gives the real-weight argument.

## When switching pays

An equal overhead below 1/2 units per decision preserves the improvement over the best fixed worst case. The workload must be independent of the current draw. For persistent decisions, include migration and warm-up costs before using this rule.

## How we searched

Python Random(501) generated 256 pairs of seven independent uniform integers per vector from 1 to 9. In 2 pairs a unique fixed optimum passed the supporting-line screen. Pair 124 was selected by strict coordinate improvement, relative gain and then line slack. Models were tuned during exploration. Counts are descriptive.

## Background and verification

[Randomized minmax regret   /   arXiv 1401.7043](https://arxiv.org/abs/1401.7043) · [Application background   /   arXiv 2401.09670](https://arxiv.org/abs/2401.09670)

Run `python3 check.py` and `lean Proof.lean` in this directory using Python 3.12 and Lean 4.34.0. Priority is open. [Research index and licenses](../README.md)
