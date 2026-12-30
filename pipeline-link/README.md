# A transfer budget for split inference

RahSwe · Serving economics · AI-assisted, unrefereed research note

The largest value that fits is 3,072 (link setup microseconds). Adding 10% to the modeled charge lowers the ceiling to 1,582.

## Practical example in plain language

Two devices can share work only if the handoff is fast enough. Even an idle connection takes time to get ready. When separating model stages across two devices, time connection setup and payload independently. Reuse connections if startup alone consumes the available overlap.

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Python check](check.py) · [Results](results.txt)

![The bars show the largest admissible value as the left side of the inequality increases. The fifth row tests a 10% surcharge. The minimum tested input is 1.](Figure.png)

A hypothetical design or cost model for planning experiments. This calculation does not measure throughput or guarantee safe runtime admission.

## Model

Send 2048 BF16 hidden rows of width 6656 at an illustrative 2048 bytes per microsecond. A second device creates eight microseconds of overlap per row. Only transfer time within that interval is hidden.

## Inputs and units

Treat the stated rates as illustrative inputs. Measure both sides over the same time interval and use the same workload, hardware and output policy. The integer threshold applies after common costs cancel.

## Decision rule

Let x denote link setup microseconds, starting at 1. Compare the following quantities in microseconds. The double slash means integer division rounded down.

`x+13312 <= 8*2048`

## Boundary certificate

At 3,072, the charge is 16,384 against 16,384, leaving 0. At 3,073 it exceeds the limit by 1. Lean proves the cutoff for every natural x and checks the 10% test by multiplying the charge by 11 and the limit by 10. The other bars come from Python binary search. The stress test is a sensitivity calculation, not an observed error rate.

## Background and verification

[Serving background   /   arXiv 2401.09670](https://arxiv.org/abs/2401.09670)

Run `python3 check.py` and `lean Proof.lean` in this directory using Python 3.12 and Lean 4.34.0. Priority is open. [Research index and licenses](../README.md)
