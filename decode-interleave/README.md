# Keeping a decode deadline during prefill

RahSwe · Inference kernels and scheduling · AI-assisted, unrefereed research note

The largest value that fits is 942 (prefill rows). Adding 10% to the modeled charge lowers the ceiling to 812.

## Practical example in plain language

A document upload should leave room for an ongoing answer to keep appearing smoothly. Limit how much of the file the server reads between updates. When an upload competes with a live chat, cap its next prefill slice using measured high-percentile costs. Below the bound a smaller multiple of 128 may suit the kernel.

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Python check](check.py) · [Results](results.txt)

![The bars show the largest admissible value as the left side of the inequality increases. The fifth row tests a 10% surcharge. The minimum tested input is 1.](Figure.png)

A hypothetical design or cost model for planning experiments. This calculation does not measure throughput or guarantee safe runtime admission.

## Model

A decode round costs 2800 microseconds and scheduling costs 600. Allow seven microseconds for each interleaved prompt row before a ten millisecond service deadline. Assume no additional queueing.

## Inputs and units

Treat the stated rates as illustrative inputs. Measure both sides over the same time interval and use the same workload, hardware and output policy. The integer threshold applies after common costs cancel.

## Decision rule

Let x denote prefill rows, starting at 1. Compare the following quantities in microseconds. The double slash means integer division rounded down.

`2800+7*x+600 <= 10000`

## Boundary certificate

At 942, the charge is 9,994 against 10,000, leaving 6. At 943 it exceeds the limit by 1. Lean proves the cutoff for every natural x and checks the 10% test by multiplying the charge by 11 and the limit by 10. The other bars come from Python binary search. The stress test is a sensitivity calculation, not an observed error rate.

## Background and verification

[Serving background   /   arXiv 2403.02310](https://arxiv.org/abs/2403.02310)

Run `python3 check.py` and `lean Proof.lean` in this directory using Python 3.12 and Lean 4.34.0. Priority is open. [Research index and licenses](../README.md)
