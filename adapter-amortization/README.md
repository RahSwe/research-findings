# When to keep an adapter resident

RahSwe · Serving economics · AI-assisted, unrefereed research note

The largest value that fits is 30 (idle seconds). Adding 10% to the modeled charge lowers the ceiling to 27.

## Practical example in plain language

A translation tool can keep a language add-on ready between requests. During a long pause, another customer could make better use of that memory. For a translation tenant, estimate missed work from reserving memory and compare it with measured reload stalls. Use that comparison to set an idle timeout.

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Python check](check.py) · [Results](results.txt)

![The bars show the largest admissible value as the left side of the inequality increases. The fifth row tests a 10% surcharge. The minimum tested input is 1.](Figure.png)

A hypothetical design or cost model for planning experiments. This calculation does not measure throughput or guarantee safe runtime admission.

## Model

Holding an adapter costs 64 units per idle second and 180 units for management. Evicting it causes five reloads costing 420 each. Assume no overlapping loads and a common cost scale.

## Inputs and units

Treat the stated rates as illustrative inputs. Measure both sides over the same time interval and use the same workload, hardware and output policy. The integer threshold applies after common costs cancel.

## Decision rule

Let x denote idle seconds, starting at 1. Compare the following quantities in cost units. The double slash means integer division rounded down.

`64*x+180 <= 5*420`

## Boundary certificate

At 30, the charge is 2,100 against 2,100, leaving 0. At 31 it exceeds the limit by 64. Lean proves the cutoff for every natural x and checks the 10% test by multiplying the charge by 11 and the limit by 10. The other bars come from Python binary search. The stress test is a sensitivity calculation, not an observed error rate.

## Background and verification

[Serving background   /   arXiv 2311.03285](https://arxiv.org/abs/2311.03285)

Run `python3 check.py` and `lean Proof.lean` in this directory using Python 3.12 and Lean 4.34.0. Priority is open. [Research index and licenses](../README.md)
