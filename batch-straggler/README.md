# How much delay can batching tolerate?

RahSwe · Serving economics · AI-assisted, unrefereed research note

The largest value that fits is 2,600 (extra wait in microseconds). Adding 10% to the modeled charge lowers the ceiling to 1,981.

## Practical example in plain language

Waiting briefly to serve several users together can help the group finish earlier. Waiting too long erases that gain. For a four-user chat queue, bound the wait for a full batch. Also check first-user delay because the last completion can improve while the earliest answer slows.

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Python check](check.py) · [Results](results.txt)

![The bars show the largest admissible value as the left side of the inequality increases. The fifth row tests a 10% surcharge. The minimum tested input is 1.](Figure.png)

A hypothetical design or cost model for planning experiments. This calculation does not measure throughput or guarantee safe runtime admission.

## Model

Four ready requests take 1700 microseconds each when served serially. A batch costs 4200 plus a common formation delay. Compare the time to finish all four from the same start.

## Inputs and units

Treat the stated rates as illustrative inputs. Measure both sides over the same time interval and use the same workload, hardware and output policy. The integer threshold applies after common costs cancel.

## Decision rule

Let x denote extra wait in microseconds, starting at 1. Compare the following quantities in microseconds. The double slash means integer division rounded down.

`4200+x <= 4*1700`

## Boundary certificate

At 2,600, the charge is 6,800 against 6,800, leaving 0. At 2,601 it exceeds the limit by 1. Lean proves the cutoff for every natural x and checks the 10% test by multiplying the charge by 11 and the limit by 10. The other bars come from Python binary search. The stress test is a sensitivity calculation, not an observed error rate.

## Background and verification

[Serving background   /   arXiv 2403.02310](https://arxiv.org/abs/2403.02310)

Run `python3 check.py` and `lean Proof.lean` in this directory using Python 3.12 and Lean 4.34.0. Priority is open. [Research index and licenses](../README.md)
