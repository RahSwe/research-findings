# Which KV pages should stay resident?

RahSwe · KV memory and prefix reuse · AI-assisted, unrefereed research note

Plan (0, 2, 5) limits the worst extra cost to 11 units. No average of the two workloads selects it. On repeated decisions, a lottery between two other plans lowers the worst expected extra cost to 84/13 units.

## Practical example in plain language

Imagine a help desk with room to remember three pieces of earlier conversations. Choosing which pieces to keep can save customers from waiting while the system reads them again. A chatbot can pin three frequently reused pages before a traffic shift. Compare replay bytes with pinning by average popularity.

[All candidate plans and costs](menu.csv)

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Python check](check.py) · [Results](results.txt)

![The fixed plan has extra costs 11 and 9. Choosing the left plan with probability 7/13 makes both expected costs above the respective minima equal to 84/13.](Figure.png)

This is an exact result for two selected synthetic workloads. The cost is a proxy. A single randomized choice can do worse than the fixed plan.

## Decision and cost

Select three distinct indices from 0 through 6. Use zero-based indices. Keep three pages. A miss on page i costs its request count times 1 plus the remainder of i divided by three, with the multiplier applied to the count.

## The selected inputs

A = (5, 1, 7, 2, 8, 4, 3). B = (9, 9, 4, 1, 3, 9, 2). Ignore entries unused by the rule. Subtract the best costs 12 and 18 respectively. The resulting excess is called regret. Among 35 plans, only (0, 2, 5) attains worst regret 11. Left (2, 4, 5) has regrets [0, 12]. Right (1, 2, 5) has [14, 0].

## Why the lottery is optimal

For every listed regret pair (r, s), Lean checks 12r + 14s >= 168. Averaging preserves that bound, so the larger expected coordinate must be at least 168/26. The stated lottery attains equality. Both coordinates fall strictly below the fixed plan. For any forecast, at least one endpoint therefore beats the fixed plan on forecast cost. Lean checks the finite bound, integer weight exclusion and mixture arithmetic. Linearity gives the real-weight argument.

## When switching pays

An equal overhead below 59/13 units per decision preserves the improvement over the best fixed worst case. The workload must be independent of the current draw. For persistent decisions, include migration and warm-up costs before using this rule.

## How we searched

Python Random(501) generated 256 pairs of seven independent uniform integers per vector from 1 to 9. In 15 pairs a unique fixed optimum passed the supporting-line screen. Pair 8 was selected by strict coordinate improvement, relative gain and then line slack. Models were tuned during exploration. Counts are descriptive.

## Background and verification

[Randomized minmax regret   /   arXiv 1401.7043](https://arxiv.org/abs/1401.7043) · [Application background   /   arXiv 2309.06180](https://arxiv.org/abs/2309.06180)

Run `python3 check.py` and `lean Proof.lean` in this directory using Python 3.12 and Lean 4.34.0. Priority is open. [Research index and licenses](../README.md)
