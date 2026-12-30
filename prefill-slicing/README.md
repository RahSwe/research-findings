# How small can prefill slices get?

RahSwe · Inference kernels and scheduling · AI-assisted, unrefereed research note

The largest value that fits is 256 (launch overhead per slice in microseconds). Adding 10% to the modeled charge lowers the ceiling to 46.

## Practical example in plain language

Reading a large file in smaller pieces lets the server return to waiting chats sooner. Starting each piece also takes time. Measure launch costs before halving chunks to improve interactive latency. If total time grows, check whether shorter stalls still justify the throughput cost.

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Python check](check.py) · [Results](results.txt)

![The bars show the largest admissible value as the left side of the inequality increases. The fifth row tests a 10% surcharge. The minimum tested input is 1.](Figure.png)

A hypothetical design or cost model for planning experiments. This calculation does not measure throughput or guarantee safe runtime admission.

## Model

A 32768-token prefill takes 32 slices of 1024 or 16 slices of 2048. Suppose shorter slices reduce non-launch work from 36864 to 32768 microseconds. Cancel sixteen launches common to both.

## Inputs and units

Treat the stated rates as illustrative inputs. Measure both sides over the same time interval and use the same workload, hardware and output policy. The integer threshold applies after common costs cancel.

## Decision rule

Let x denote launch overhead per slice in microseconds, starting at 1. Compare the following quantities in microseconds. The double slash means integer division rounded down.

`16*x+32768 <= 36864`

## Boundary certificate

At 256, the charge is 36,864 against 36,864, leaving 0. At 257 it exceeds the limit by 16. Lean proves the cutoff for every natural x and checks the 10% test by multiplying the charge by 11 and the limit by 10. The other bars come from Python binary search. The stress test is a sensitivity calculation, not an observed error rate.

## Background and verification

[Serving background   /   arXiv 2403.02310](https://arxiv.org/abs/2403.02310)

Run `python3 check.py` and `lean Proof.lean` in this directory using Python 3.12 and Lean 4.34.0. Priority is open. [Research index and licenses](../README.md)
